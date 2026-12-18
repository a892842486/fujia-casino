param(
  [string]$CasinoRoot = (Join-Path (Split-Path $PSScriptRoot -Parent) 'Casino'),
  [string]$OutputCsv = (Join-Path $PSScriptRoot 'pic_records.csv')
)
$rows = [System.Collections.Generic.List[object]]::new()
Get-ChildItem -LiteralPath (Join-Path $CasinoRoot 'Data') -Filter '*.ndx' -File | Sort-Object Name | ForEach-Object {
  $ndxPath = $_.FullName
  $picPath = [IO.Path]::ChangeExtension($ndxPath, '.pic')
  if (-not (Test-Path -LiteralPath $picPath)) { return }
  [byte[]]$ndx = [IO.File]::ReadAllBytes($ndxPath)
  [byte[]]$pic = [IO.File]::ReadAllBytes($picPath)
  if (($ndx.Length % 4) -ne 0) { throw "NDX length not divisible by four: $ndxPath" }
  $offsets = for ($i = 0; $i -lt $ndx.Length; $i += 4) { [BitConverter]::ToUInt32($ndx, $i) }
  for ($i = 0; $i -lt $offsets.Count; $i++) {
    $offset = [int]$offsets[$i]
    $next = if ($i + 1 -lt $offsets.Count) { [int]$offsets[$i + 1] } else { $pic.Length }
    if ($offset + 24 -gt $pic.Length -or $next -gt $pic.Length -or $next -lt $offset) { throw "Invalid record boundary: $picPath @ $offset" }
    $length = [BitConverter]::ToUInt32($pic, $offset + 16)
    $payloadStart = $offset + 24
    $payloadEnd = $payloadStart + [int]$length
    $rows.Add([pscustomobject]@{
      Pic = [IO.Path]::GetFileName($picPath)
      Ndx = [IO.Path]::GetFileName($ndxPath)
      Record = $i
      Offset = $offset
      NextOffset = $next
      HeaderBytes = 24
      Field00 = [BitConverter]::ToUInt16($pic, $offset + 0)
      Field02 = [BitConverter]::ToUInt16($pic, $offset + 2)
      Field04 = [BitConverter]::ToUInt16($pic, $offset + 4)
      Field06 = [BitConverter]::ToUInt16($pic, $offset + 6)
      Field08 = [BitConverter]::ToUInt16($pic, $offset + 8)
      Field10 = [BitConverter]::ToUInt16($pic, $offset + 10)
      Field12 = [BitConverter]::ToUInt16($pic, $offset + 12)
      Marker14 = ('0x{0:X4}' -f [BitConverter]::ToUInt16($pic, $offset + 14))
      PayloadLength = $length
      PayloadFitsBoundary = ($payloadEnd -eq $next)
      TrailingField20 = ('0x{0:X8}' -f [BitConverter]::ToUInt32($pic, $offset + 20))
      FirstPayloadBytes = [BitConverter]::ToString($pic[$payloadStart..([Math]::Min($payloadStart + 15, $pic.Length - 1))])
    })
  }
}
$rows | Export-Csv -LiteralPath $OutputCsv -NoTypeInformation -Encoding utf8
$rows | Group-Object Pic | Select-Object Name,Count,@{Name='AllLengthsMatchNdxBoundary';Expression={($_.Group.PayloadFitsBoundary -contains $false) -eq $false}} | Format-Table -AutoSize
