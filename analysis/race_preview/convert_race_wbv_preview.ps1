$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot 'source\M3k3\Race_sound'
$output = Join-Path $PSScriptRoot 'audio_preview'
New-Item -ItemType Directory -Force -Path $output | Out-Null

# WBV uses the 20-byte PCM header layout already confirmed in the project's Casino analysis.
foreach ($name in @('Click_normal.wbv', 'Horse_enter.wbv', 'Crowd0.wbv')) {
  $path = Join-Path $source $name
  $bytes = [IO.File]::ReadAllBytes($path)
  if ($bytes.Length -lt 20) { throw "WBV too short: $name" }
  $sampleRate = [BitConverter]::ToUInt32($bytes, 4)
  $byteRate = [BitConverter]::ToUInt32($bytes, 8)
  $channels = [BitConverter]::ToUInt16($bytes, 2)
  $blockAlign = [BitConverter]::ToUInt16($bytes, 12)
  $bits = [BitConverter]::ToUInt16($bytes, 14)
  $pcm = [byte[]]$bytes[20..($bytes.Length - 1)]
  if (($sampleRate -notin @(11025, 22050, 44100)) -or ($channels -notin @(1, 2)) -or ($bits -notin @(8, 16))) {
    throw "Unexpected PCM header in $name"
  }
  if ($blockAlign -ne ($channels * ($bits / 8))) { throw "WBV block alignment mismatch: $name" }
  if ($byteRate -ne ($sampleRate * $blockAlign)) { throw "WBV byte rate mismatch: $name" }

  $outPath = Join-Path $output ([IO.Path]::GetFileNameWithoutExtension($name) + '.wav')
  $stream = [IO.File]::Create($outPath)
  $writer = [IO.BinaryWriter]::new($stream)
  try {
    $writer.Write([Text.Encoding]::ASCII.GetBytes('RIFF'))
    $writer.Write([uint32](36 + $pcm.Length))
    $writer.Write([Text.Encoding]::ASCII.GetBytes('WAVEfmt '))
    $writer.Write([uint32]16)
    $writer.Write([uint16]1)
    $writer.Write([uint16]$channels)
    $writer.Write([uint32]$sampleRate)
    $writer.Write([uint32]$byteRate)
    $writer.Write([uint16]$blockAlign)
    $writer.Write([uint16]$bits)
    $writer.Write([Text.Encoding]::ASCII.GetBytes('data'))
    $writer.Write([uint32]$pcm.Length)
    $writer.Write($pcm)
  } finally {
    $writer.Dispose()
    $stream.Dispose()
  }
  [pscustomobject]@{
    Source = $name; Preview = $outPath; SampleRate = $sampleRate
    Channels = $channels; Bits = $bits; PCMBytes = $pcm.Length
    DurationSeconds = [Math]::Round($pcm.Length / $byteRate, 2)
  }
}
