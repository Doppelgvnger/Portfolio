# Makes web versions of the portfolio videos: 720p H.264, video capped at 2 Mbps, original 192k AAC sound, fast start.
# Source: JobSearch\Portfolio\Videos (originals, never modified). Output: media\
$src = 'H:\Claude Code\Projects\JobSearch\Portfolio\Videos'
$out = 'H:\GIT\Portfolio\media'
$ff = "$env:LOCALAPPDATA\Microsoft\WinGet\Links\ffmpeg.exe"
$map = [ordered]@{
  '05 03 Abramyan.mp4'           = 'hollow-knight'
  '03B Alexander Abramyan.mp4'   = 'naruto'
  'Alexander Abramyan Final.mp4' = 'i-am-legend'
  'titanic.mp4'                  = 'titanic'
}
foreach ($k in $map.Keys) {
  $in = Join-Path $src $k; $name = $map[$k]
  & $ff -y -v error -i $in -vf "scale=-2:720" -c:v libx264 -preset slow -crf 23 -maxrate 2000k -bufsize 4000k -pix_fmt yuv420p -c:a aac -b:a 192k -movflags +faststart (Join-Path $out "$name.mp4")
  & $ff -y -v error -ss 8 -i $in -frames:v 1 -vf "scale=1280:-2" -q:v 3 (Join-Path $out "$name.jpg")
  "$name done"
}
Get-ChildItem $out | Select-Object Name, @{n='MB';e={[math]::Round($_.Length/1MB,1)}}
