$ErrorActionPreference = "Stop"

$backupRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$behaviorSource = "C:\Users\Davi\AppData\Roaming\Minecraft Bedrock\Users\Shared\games\com.mojang\development_behavior_packs\Solo-V (Re-Awakening)  BP"
$resourceSource = "C:\Users\Davi\AppData\Roaming\Minecraft Bedrock\Users\Shared\games\com.mojang\development_resource_packs\Solo-V (Re-Awakening) RP"
$behaviorTarget = Join-Path $backupRoot "BP"
$resourceTarget = Join-Path $backupRoot "RP"
$logPath = Join-Path $backupRoot "backup.log"
$mutex = [Threading.Mutex]::new($false, "Local\SoloVAddonGitHubBackup")

if (-not $mutex.WaitOne(0)) {
    exit 0
}

try {
    if (-not (Test-Path -LiteralPath $behaviorSource -PathType Container)) {
        throw "Behavior Pack não encontrado: $behaviorSource"
    }
    if (-not (Test-Path -LiteralPath $resourceSource -PathType Container)) {
        throw "Resource Pack não encontrado: $resourceSource"
    }

    New-Item -ItemType Directory -Force -Path $behaviorTarget, $resourceTarget | Out-Null

    & robocopy $behaviorSource $behaviorTarget /MIR /R:2 /W:2 /XD .git .codex .agents /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "Falha ao sincronizar o Behavior Pack (robocopy $LASTEXITCODE)." }

    & robocopy $resourceSource $resourceTarget /MIR /R:2 /W:2 /XD .git .codex .agents /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "Falha ao sincronizar o Resource Pack (robocopy $LASTEXITCODE)." }

    & git -C $backupRoot add --all
    if ($LASTEXITCODE -ne 0) { throw "Falha ao preparar as alterações do backup." }

    & git -C $backupRoot diff --cached --quiet
    if ($LASTEXITCODE -eq 0) {
        exit 0
    }
    if ($LASTEXITCODE -ne 1) { throw "Falha ao verificar alterações do backup." }

    $stamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss zzz"
    & git -C $backupRoot commit -m "backup: $stamp"
    if ($LASTEXITCODE -ne 0) { throw "Falha ao criar o commit do backup." }

    & git -C $backupRoot push origin main
    if ($LASTEXITCODE -ne 0) { throw "Falha ao enviar o backup ao GitHub." }

    Add-Content -LiteralPath $logPath -Value "$stamp - backup enviado com sucesso"
}
catch {
    $stamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss zzz"
    Add-Content -LiteralPath $logPath -Value "$stamp - ERRO: $($_.Exception.Message)"
    throw
}
finally {
    $mutex.ReleaseMutex()
    $mutex.Dispose()
}
