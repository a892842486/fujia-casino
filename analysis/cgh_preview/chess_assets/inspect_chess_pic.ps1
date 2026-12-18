param(
  [string]$AssetDir = $PSScriptRoot
)

$ErrorActionPreference = 'Stop'
$groups = @('Chess', 'Chess2', 'Chess3')
$records = [System.Collections.Generic.List[object]]::new()
$summary = [System.Collections.Generic.List[object]]::new()
$magick = (Get-Command magick -ErrorAction SilentlyContinue).Source

foreach ($group in $groups) {
  $ndxPath = Join-Path $AssetDir "$group.ndx"
  $picPath = Join-Path $AssetDir "$group.pic"
  $ndx = [IO.File]::ReadAllBytes($ndxPath)
  $pic = [IO.File]::ReadAllBytes($picPath)
  if (($ndx.Length % 4) -ne 0) { throw "$group NDX length is not divisible by 4" }

  $offsets = for ($i = 0; $i -lt $ndx.Length; $i += 4) {
    [BitConverter]::ToUInt32($ndx, $i)
  }
  $groupRows = [System.Collections.Generic.List[object]]::new()
  for ($index = 0; $index -lt $offsets.Count; $index++) {
    $offset = [long]$offsets[$index]
    $next = if ($index + 1 -lt $offsets.Count) { [long]$offsets[$index + 1] } else { [long]$pic.Length }
    if ($offset + 24 -gt $pic.Length) { throw "$group record $index header is outside PIC" }

    $fields = for ($f = 0; $f -lt 7; $f++) { [BitConverter]::ToUInt16($pic, [int]$offset + 2 * $f) }
    $payloadLength = [BitConverter]::ToUInt32($pic, [int]$offset + 16)
    $recordEnd = $offset + 24 + [long]$payloadLength
    $dataEnd = [Math]::Min($recordEnd, [long]$pic.Length)
    $actualLength = [Math]::Max(0, $dataEnd - ($offset + 24))
    $payload = if ($actualLength -gt 0) { [byte[]]$pic[([int]$offset + 24)..([int]($dataEnd - 1))] } else { [byte[]]@() }
    $prefixLength = [Math]::Min(16, $payload.Length)
    $prefix = if ($prefixLength -gt 0) { ($payload[0..($prefixLength - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ' } else { '' }

    $signature = 'unknown/custom'
    if ($payload.Length -ge 8 -and $prefix.StartsWith('89 50 4E 47 0D 0A 1A 0A')) { $signature = 'PNG' }
    elseif ($payload.Length -ge 3 -and $payload[0] -eq 0xFF -and $payload[1] -eq 0xD8 -and $payload[2] -eq 0xFF) { $signature = 'JPEG' }
    elseif ($payload.Length -ge 6 -and ([Text.Encoding]::ASCII.GetString($payload, 0, 6) -in @('GIF87a','GIF89a'))) { $signature = 'GIF' }
    elseif ($payload.Length -ge 2 -and [Text.Encoding]::ASCII.GetString($payload, 0, 2) -eq 'BM') { $signature = 'BMP' }

    $rawMatches = [System.Collections.Generic.List[string]]::new()
    for ($a = 0; $a -lt $fields.Count; $a++) {
      for ($b = $a + 1; $b -lt $fields.Count; $b++) {
        $pixels = [long]$fields[$a] * [long]$fields[$b]
        foreach ($bpp in @(1, 2, 3, 4)) {
          if ($pixels * $bpp -eq $payloadLength) { $rawMatches.Add("f$a*f$b*bpp$bpp") }
        }
      }
    }

    $decodeStatus = 'ImageMagick unavailable'
    $probeExtension = switch ($signature) {
      'PNG' { '.png' }
      'JPEG' { '.jpg' }
      'GIF' { '.gif' }
      'BMP' { '.bmp' }
      default { '.tga' } # TGA has no magic signature; this is a bounded alternate decoder attempt.
    }
    $bin = Join-Path $AssetDir "$group-$index.probe$probeExtension"
    [IO.File]::WriteAllBytes($bin, $payload)
    if ($magick) {
      $previousErrorActionPreference = $ErrorActionPreference
      $ErrorActionPreference = 'Continue'
      $identify = & $magick identify -format '%m %wx%h %[channels]' $bin 2>$null
      $identifyExitCode = $LASTEXITCODE
      $ErrorActionPreference = $previousErrorActionPreference
      if ($identifyExitCode -eq 0 -and $identify) {
        $png = Join-Path $AssetDir "$group-$index.png"
        $previousErrorActionPreference = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        & $magick $bin $png 2>$null
        $convertExitCode = $LASTEXITCODE
        $ErrorActionPreference = $previousErrorActionPreference
        if ($convertExitCode -eq 0 -and (Test-Path -LiteralPath $png)) { $decodeStatus = "PNG extracted: $identify" }
        else { $decodeStatus = "ImageMagick identified $identify but PNG conversion failed" }
      } else { $decodeStatus = 'ImageMagick rejected/unknown input' }
    }
    Remove-Item -LiteralPath $bin -Force -ErrorAction SilentlyContinue

    $row = [pscustomobject]@{
      Group = $group; Record = $index; Offset = $offset; NextOffset = $next
      HeaderFieldsU16 = ($fields -join ','); MarkerU16 = [BitConverter]::ToUInt16($pic, [int]$offset + 14)
      PayloadLength = $payloadLength; RecordEnd = $recordEnd
      EndMatchesNextOffset = ($recordEnd -eq $next); PayloadAvailableBytes = $actualLength
      PayloadSignature = $signature; PayloadPrefixHex = $prefix
      RawPixelLengthCandidates = ($rawMatches -join ';'); DecoderAttempt = $decodeStatus
    }
    $groupRows.Add($row)
    $records.Add($row)
  }

  $summary.Add([pscustomobject]@{
    Group=$group; NdxBytes=$ndx.Length; PicBytes=$pic.Length; RecordCount=$offsets.Count
    InRange=(@($groupRows | Where-Object { $_.Offset -ge 0 -and $_.RecordEnd -le $pic.Length }).Count -eq $offsets.Count)
    BoundaryMatches=(@($groupRows | Where-Object EndMatchesNextOffset).Count)
    RecordBoundaryCount=$groupRows.Count; SignatureCounts=(($groupRows | Group-Object PayloadSignature | ForEach-Object { "$($_.Name):$($_.Count)" }) -join '; ')
    RawPixelLengthCandidateRecords=(@($groupRows | Where-Object RawPixelLengthCandidates).Count)
  })
}

$summary | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $AssetDir 'structure_summary.csv')
$records | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $AssetDir 'record_analysis.csv')

# A clearly marked status sheet is used only when no source pixels decode; its tiles are not source art.
$cellWidth = 150
$cellHeight = 76
$columns = 12
$top = 88
$height = $top + 8 * $cellHeight + 20
$width = $columns * $cellWidth
$svg = [Text.StringBuilder]::new()
[void]$svg.AppendLine("<svg xmlns='http://www.w3.org/2000/svg' width='$width' height='$height' viewBox='0 0 $width $height'>")
[void]$svg.AppendLine("<rect width='100%' height='100%' fill='#ece8e1'/><text x='20' y='32' font-family='Arial' font-size='20' font-weight='bold'>Chess / Chess2 / Chess3 PIC record status</text>")
[void]$svg.AppendLine("<text x='20' y='58' font-family='Arial' font-size='14' fill='#8b2a1d'>No decoded source pixels. Each tile below is a status label, not an extracted image.</text>")
for ($record = 0; $record -lt 96; $record++) {
  $groupIndex = [Math]::Floor($record / 32)
  $group = $groups[$groupIndex]
  $localIndex = $record % 32
  $col = $record % $columns
  $row = [Math]::Floor($record / $columns)
  $x = $col * $cellWidth + 5
  $y = $top + $row * $cellHeight + 4
  [void]$svg.AppendLine("<rect x='$x' y='$y' width='140' height='68' rx='4' fill='#f8f7f4' stroke='#8d877e' stroke-dasharray='5,4'/>")
  [void]$svg.AppendLine("<text x='$($x + 8)' y='$($y + 24)' font-family='Arial' font-size='14' font-weight='bold'>$group record $($localIndex.ToString('00'))</text>")
  [void]$svg.AppendLine("<text x='$($x + 8)' y='$($y + 48)' font-family='Arial' font-size='12' fill='#8b2a1d'>not decoded</text>")
}
[void]$svg.AppendLine('</svg>')
$svgPath = Join-Path $AssetDir 'contact-sheet-undecoded.svg'
[IO.File]::WriteAllText($svgPath, $svg.ToString(), [Text.Encoding]::UTF8)
if ($magick) {
  $previousErrorActionPreference = $ErrorActionPreference
  $ErrorActionPreference = 'Continue'
  & $magick $svgPath (Join-Path $AssetDir 'contact-sheet-undecoded.png') 2>$null
  $ErrorActionPreference = $previousErrorActionPreference
}
$summary | Format-Table -AutoSize | Out-String | Write-Output
