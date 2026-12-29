# Genera index.html a partir de src. Uso: powershell -File build.ps1
$S = Join-Path $PSScriptRoot 'src'
$u = New-Object Text.UTF8Encoding $false
function B64($f) { [Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path $S $f))) }
$h = [IO.File]::ReadAllText((Join-Path $S 'plantilla.html'), $u)
$e = [IO.File]::ReadAllText((Join-Path $S 'eventos.txt'), $u).Trim()
$h = $h.Replace('{{EVENTOS}}', $e).Replace('{{LOGO}}', 'data:image/png;base64,' + (B64 'logo.png')).Replace('{{CABIN}}', (B64 'cabin.woff2')).Replace('{{ROBOTO}}', (B64 'roboto.woff2'))
[IO.File]::WriteAllText((Join-Path $PSScriptRoot 'index.html'), $h, $u)