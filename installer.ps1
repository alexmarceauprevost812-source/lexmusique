# Installe LexMusique sur Windows : une icone sur le Bureau et dans le menu Demarrer.
& {
  $ErrorActionPreference = 'Stop'
  $url = 'https://alexmarceauprevost812-source.github.io/lexmusique/'
  try { Invoke-WebRequest $url -UseBasicParsing | Out-Null }
  catch { Write-Host "La page n'est pas encore en ligne. Active Settings > Pages sur GitHub, attends 2 minutes et recommence." -ForegroundColor Yellow; return }
  $nav = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Google\Chrome\Application\chrome.exe"
  ) | Where-Object { Test-Path $_ } | Select-Object -First 1
  if (-not $nav) { Write-Host 'Il faut Edge ou Chrome.' -ForegroundColor Yellow; return }
  $dir = Join-Path $env:LOCALAPPDATA 'LexMusique'
  New-Item -ItemType Directory -Force $dir | Out-Null
  $ico = Join-Path $dir 'icon.ico'
  Invoke-WebRequest ($url + 'icon.ico') -OutFile $ico -UseBasicParsing
  $sh = New-Object -ComObject WScript.Shell
  foreach ($place in 'Desktop', 'Programs') {
    $l = $sh.CreateShortcut((Join-Path ([Environment]::GetFolderPath($place)) 'LexMusique.lnk'))
    $l.TargetPath = $nav
    $l.Arguments = "--app=$url"
    $l.IconLocation = $ico
    $l.Save()
  }
  Start-Process $nav "--app=$url"
  Write-Host 'LexMusique est installee.' -ForegroundColor Green
}
