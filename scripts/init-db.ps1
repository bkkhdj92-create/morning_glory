param(
    [string]$PgHost = "localhost",
    [int]$PgPort = 5432,
    [string]$AdminUser = "postgres",
    [string]$PsqlPath = "C:\Program Files\PostgreSQL\19\bin\psql.exe"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $PsqlPath)) {
    $cmd = Get-Command psql -ErrorAction SilentlyContinue
    if ($cmd) {
        $PsqlPath = $cmd.Source
    } else {
        throw "psql introuvable. Spécifiez -PsqlPath."
    }
}

$root = Split-Path -Parent $PSScriptRoot
$createDbSql = Join-Path $root "backend\database\00_create_db.sql"
$migrationDir = Join-Path $root "backend\src\main\resources\db\migration"

Write-Host "1/4 Création du rôle et de la base morning_glory..." -ForegroundColor Cyan
& $PsqlPath -h $PgHost -p $PgPort -U $AdminUser -d postgres -v ON_ERROR_STOP=1 -f $createDbSql

$env:PGPASSWORD = "morning_glory_secret"

Write-Host "2/4 Exécution V1__init_schema.sql..." -ForegroundColor Cyan
& $PsqlPath -h $PgHost -p $PgPort -U morning_glory -d morning_glory -v ON_ERROR_STOP=1 -f (Join-Path $migrationDir "V1__init_schema.sql")

Write-Host "3/4 Exécution V2__iot_and_plants.sql..." -ForegroundColor Cyan
& $PsqlPath -h $PgHost -p $PgPort -U morning_glory -d morning_glory -v ON_ERROR_STOP=1 -f (Join-Path $migrationDir "V2__iot_and_plants.sql")

Write-Host "4/4 Exécution V3__chatbot_and_seed.sql..." -ForegroundColor Cyan
& $PsqlPath -h $PgHost -p $PgPort -U morning_glory -d morning_glory -v ON_ERROR_STOP=1 -f (Join-Path $migrationDir "V3__chatbot_and_seed.sql")

Write-Host "Base de données Morning Glory initialisée avec succès !" -ForegroundColor Green
