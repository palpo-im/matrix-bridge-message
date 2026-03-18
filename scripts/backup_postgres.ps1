param(
  [string]$Container = "matrix-bridge-messager-db",
  [string]$DbUser = "message_bridge",
  [string]$DbName = "message_bridge",
  [string]$BackupDir = "backups/postgres",
  [int]$RetentionDays = 14
)

New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$out = Join-Path $BackupDir "$DbName`_$stamp.sql"

docker exec $Container pg_dump -U $DbUser $DbName | Out-File -FilePath $out -Encoding utf8
Write-Host "PostgreSQL backup created: $out"

$cutoff = (Get-Date).AddDays(-$RetentionDays)
Get-ChildItem -Path $BackupDir -Filter *.sql -File |
  Where-Object { $_.LastWriteTime -lt $cutoff } |
  Remove-Item -Force
