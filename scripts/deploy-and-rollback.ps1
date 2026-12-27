
$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path -Parent $PSScriptRoot

$Version1 = Join-Path $ProjectRoot "releases\version-1\deployment-output.csv"
$Version2 = Join-Path $ProjectRoot "releases\version-2\deployment-output.csv"
$ActiveFile = Join-Path $ProjectRoot "deployment\active-output.csv"
$Validator = Join-Path $ProjectRoot "scripts\validate_csv.py"
$LogFile = Join-Path $ProjectRoot "logs\deployment-rollback.log"

function Write-Log {
    param([string]$Message)

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Entry = "[$Timestamp] $Message"

    Add-Content -Path $LogFile -Value $Entry
    Write-Host $Entry
}

Write-Log "Starting deployment simulation."
Write-Log "Attempting deployment of Version 2."

try {
    Copy-Item $Version2 $ActiveFile -Force
    Write-Log "Version 2 copied to active deployment."

    $env:INPUT_FILE = $ActiveFile

    $ValidationOutput = & python $Validator 2>&1
    $ValidationExitCode = $LASTEXITCODE

    foreach ($Line in $ValidationOutput) {
        Write-Log "$Line"
    }

    if ($ValidationExitCode -ne 0) {
        Write-Log "Version 2 validation failed."
        Write-Log "Starting rollback to Version 1."

        Copy-Item $Version1 $ActiveFile -Force

        $env:INPUT_FILE = $ActiveFile
        $RollbackOutput = & python $Validator 2>&1
        $RollbackExitCode = $LASTEXITCODE

        foreach ($Line in $RollbackOutput) {
            Write-Log "$Line"
        }

        if ($RollbackExitCode -ne 0) {
            Write-Log "CRITICAL: Rollback validation failed."
            exit 2
        }

        Write-Log "Rollback successful. Version 1 is active."
        exit 0
    }

    Write-Log "Version 2 deployment successful."
}
finally {
    Remove-Item Env:INPUT_FILE -ErrorAction SilentlyContinue
}
