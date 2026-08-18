$ErrorActionPreference = "SilentlyContinue"
$errorsFound = 0

function Test-RequiredCommand {
    param([string]$Name)
    if (Get-Command $Name) {
        Write-Host "[OK] $Name encontrado" -ForegroundColor Green
    } else {
        Write-Host "[ERRO] $Name não encontrado" -ForegroundColor Red
        $script:errorsFound++
    }
}

Test-RequiredCommand "git"
Test-RequiredCommand "docker"
Test-RequiredCommand "aws"

if (Get-Command docker) {
    docker info *> $null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Docker Engine está ativo" -ForegroundColor Green
    } else {
        Write-Host "[ERRO] Docker instalado, mas o Engine não está ativo ou acessível" -ForegroundColor Red
        $errorsFound++
    }

    docker compose version *> $null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Docker Compose v2 encontrado" -ForegroundColor Green
    } else {
        Write-Host "[ERRO] Docker Compose v2 não encontrado" -ForegroundColor Red
        $errorsFound++
    }
}

if ($errorsFound -eq 0) {
    Write-Host "`nAmbiente pronto para a aula." -ForegroundColor Green
    exit 0
}

Write-Host "`nForam encontrados $errorsFound problema(s). Consulte docs/01-instalacao.md." -ForegroundColor Yellow
exit 1

