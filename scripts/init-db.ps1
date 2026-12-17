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

# Toutes les migrations V<numéro>__*.sql, triées par numéro (V2 avant V10)
$migrations = Get-ChildItem $migrationDir -Filter "V*__*.sql" |
    Sort-Object { [int]($_.Name -replace '^V(\d+)__.*$', '$1') }
$lastVersion = [int]($migrations[-1].Name -replace '^V(\d+)__.*$', '$1')
$total = $migrations.Count + 1

Write-Host "1/$total Création du rôle et de la base morning_glory..." -ForegroundColor Cyan
& $PsqlPath -h $PgHost -p $PgPort -U $AdminUser -d postgres -v ON_ERROR_STOP=1 -f $createDbSql

$env:PGPASSWORD = "morning_glory_secret"

$i = 2
foreach ($m in $migrations) {
    Write-Host "$i/$total Exécution $($m.Name)..." -ForegroundColor Cyan
    & $PsqlPath -h $PgHost -p $PgPort -U morning_glory -d morning_glory -v ON_ERROR_STOP=1 -f $m.FullName
    if ($LASTEXITCODE -ne 0) { throw "Échec de $($m.Name)" }
    $i++
}

Write-Host "Base de données Morning Glory initialisée avec succès (migrations V1 à V$lastVersion) !" -ForegroundColor Green
Write-Host ""
Write-Host "IMPORTANT : la base a été remplie à la main, pas par Flyway. Au démarrage du backend, définissez :" -ForegroundColor Yellow
Write-Host "    SPRING_FLYWAY_BASELINE_VERSION=$lastVersion" -ForegroundColor Yellow
Write-Host "pour que Flyway considère ces migrations comme déjà appliquées." -ForegroundColor Yellow
