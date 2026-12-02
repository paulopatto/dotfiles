$ErrorActionPreference = 'Stop'

function Show-Usage {
    Write-Output 'Uso: .\installer\optional-ai.ps1 [--dry-run] [--with-codex] [--with-cursor] [--with-chatgpt]'
    Write-Output 'Sem flags --with-*, pergunta em um terminal. Resposta padrão: não.'
}

$dryRun = $false
$withCodex = $false
$withCursor = $false
$withChatgpt = $false

foreach ($argument in $args) {
    switch ($argument) {
        '--dry-run' { $dryRun = $true }
        '--with-codex' { $withCodex = $true }
        '--with-cursor' { $withCursor = $true }
        '--with-chatgpt' { $withChatgpt = $true }
        { $_ -in '-h', '--help' } { Show-Usage; return }
        default { throw "Opção desconhecida: $argument. Use --help para consultar as opções." }
    }
}

function Confirm-Install([string]$Name) {
    (Read-Host "Instalar ${Name}? [s/N]") -match '^(s(im)?|y(es)?)$'
}

if (-not ($withCodex -or $withCursor -or $withChatgpt) -and
    $Host.Name -eq 'ConsoleHost' -and -not [Console]::IsInputRedirected) {
    $withCodex = Confirm-Install 'Codex CLI'
    $withCursor = Confirm-Install 'Cursor'
    $withChatgpt = Confirm-Install 'ChatGPT desktop com Codex'
}

function Invoke-Install([string]$Program, [string[]]$Arguments) {
    if ($dryRun) {
        Write-Output "Simulação: $Program $($Arguments -join ' ')"
        return
    }
    & $Program @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "$Program falhou (código $LASTEXITCODE)."
    }
}

$wingetOptions = @('--exact', '--accept-source-agreements', '--accept-package-agreements', '--disable-interactivity', '--silent')

if ($withCodex) {
    Invoke-Install 'npm.cmd' @('install', '--global', '@openai/codex')
}
if ($withCursor) {
    Invoke-Install 'winget.exe' (@('install', '--id', 'Anysphere.Cursor', '--source', 'winget') + $wingetOptions)
}
if ($withChatgpt) {
    Invoke-Install 'winget.exe' (@('install', '--id', '9PLM9XGG6VKS', '--source', 'msstore') + $wingetOptions)
}
if (-not ($withCodex -or $withCursor -or $withChatgpt)) {
    Write-Output 'Nenhum aplicativo selecionado.'
}
