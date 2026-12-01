# Ilim Halkasi - sunucuyu otomatik baslatir
# Scheduled Task tarafindan kullanilir; zaten calisiyorsa ikinci surec acmaz.

$project = Split-Path -Parent $PSScriptRoot
$python = 'C:\Users\LENOVO\AppData\Local\Python\pythoncore-3.14-64\python.exe'
$server = Join-Path $project 'server.py'
$url = 'http://127.0.0.1:8765/index.html'
$backupScript = Join-Path $PSScriptRoot 'backup-db.ps1'

if (Test-Path $backupScript) {
  try {
    & $backupScript | Out-Null
  } catch {
    Write-Warning "Yedek alinamadi: $($_.Exception.Message)"
  }
}

function Test-Server {
  try {
    $response = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 2 -ErrorAction Stop
    return ($response.StatusCode -eq 200)
  } catch {
    return $false
  }
}

if (Test-Server) {
  Write-Host 'Zaten calisiyor, yeni surec acilmadi.'
  exit 0
}

if (-not (Test-Path $python)) {
  Write-Error "Python bulunamadi: $python"
  exit 1
}

if (-not (Test-Path $server)) {
  Write-Error "server.py bulunamadi: $server"
  exit 1
}

Start-Process -FilePath $python -ArgumentList "`"$server`"" -WorkingDirectory $project -WindowStyle Hidden | Out-Null

for ($i = 0; $i -lt 40; $i++) {
  Start-Sleep -Milliseconds 500
  if (Test-Server) {
    Write-Host "HAZIR: $url"
    exit 0
  }
}

Write-Error 'Sunucu 20 saniye icinde yanit vermedi.'
exit 1
