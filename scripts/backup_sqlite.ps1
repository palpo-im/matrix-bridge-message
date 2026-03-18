param(
  [string]$DbPath = "data/matrix-bridge-messager.db",
  [string]$BackupDir = "backups/sqlite",
  [int]$RetentionDays = 14
)

if (!(Test-Path $DbPath)) {
  throw "SQLite database file not found: $DbPath"
}

New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$base = [System.IO.Path]::GetFileNameWithoutExtension($DbPath)
$out = Join-Path $BackupDir "$base`_$stamp.db"

Copy-Item -Path $DbPath -Destination $out -Force
Write-Host "SQLite backup created: $out"

$cutoff = (Get-Date).AddDays(-$RetentionDays)
Get-ChildItem -Path $BackupDir -Filter *.db -File |
  Where-Object { $_.LastWriteTime -lt $cutoff } |
  Remove-Item -Force
