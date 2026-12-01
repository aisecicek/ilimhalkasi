# Ilim Halkasi - DB yedegi alir ve ikinci klasore kopyalar.
# 7 gunden eski yedekler temizlenir.

$python = 'C:\Users\LENOVO\AppData\Local\Python\pythoncore-3.14-64\python.exe'
$dbDir = 'C:\ProgramData\IlimHalkasi'
$source = Join-Path $dbDir 'ilimhalkasi.db'
$primary = Join-Path $dbDir 'backups'
$mirror = Join-Path $dbDir 'backups-local'
$stamp = Get-Date -Format 'yyyy-MM-dd-HHmm'
$dest = Join-Path $primary "ilimhalkasi-$stamp.db"

New-Item -ItemType Directory -Force -Path $primary, $mirror | Out-Null

if (-not (Test-Path $python)) {
  Write-Error "Python bulunamadi: $python"
  exit 1
}

if (-not (Test-Path $source)) {
  Write-Error "Veritabani bulunamadi: $source"
  exit 1
}

& $python -c "import sqlite3,sys; s=sqlite3.connect(sys.argv[1]); d=sqlite3.connect(sys.argv[2]); s.backup(d); d.close(); s.close()" $source $dest
if ($LASTEXITCODE -ne 0) {
  Write-Error "SQLite yedegi alinamadi."
  exit 1
}

Copy-Item -LiteralPath $dest -Destination (Join-Path $mirror (Split-Path -Leaf $dest)) -Force

$cutoff = (Get-Date).AddDays(-7)
foreach ($dir in @($primary, $mirror)) {
  Get-ChildItem -LiteralPath $dir -Filter 'ilimhalkasi-*.db' |
    Where-Object { $_.LastWriteTime -lt $cutoff } |
    Remove-Item -Force -ErrorAction SilentlyContinue
}

Write-Host "Yedek hazir: $dest"
