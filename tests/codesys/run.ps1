param(
    [string] $CodesysExe = $env:CODESYS_EXE,
    [string] $InstancePath = $env:CODESYS_INSTANCE_PATH
)

$ErrorActionPreference = 'Stop'

if (-not $CodesysExe) {
    $CodesysExe = Join-Path $env:ProgramFiles 'CODESYS 3.5.22.60\CODESYS\Common\CODESYS.exe'
}
if (-not (Test-Path -LiteralPath $CodesysExe -PathType Leaf)) {
    throw "CODESYS executable not found at '$CodesysExe'. Set CODESYS_EXE to the installed executable."
}
$CodesysExe = (Resolve-Path -LiteralPath $CodesysExe).Path

if (-not $InstancePath) {
    $installRoot = Split-Path -Parent (Split-Path -Parent $CodesysExe)
    $InstancePath = Join-Path $installRoot 'AdditionalFolders\Default'
}
if (-not (Test-Path -LiteralPath $InstancePath -PathType Container)) {
    throw "CODESYS instance not found at '$InstancePath'. Set CODESYS_INSTANCE_PATH to the instance directory."
}
$InstancePath = (Resolve-Path -LiteralPath $InstancePath).Path
$scriptPath = Join-Path $PSScriptRoot 'run.py'

$workDir = New-Item -ItemType Directory -Path (Join-Path ([IO.Path]::GetTempPath()) "rc4x-tests-$([guid]::NewGuid())")
$previousResult = $env:RC4X_TEST_RESULT
try {
    $env:RC4X_TEST_RESULT = Join-Path $workDir.FullName 'result.txt'
    $arguments = @(
        '--noUI'
        '--profile="CODESYS V3.5 SP22 Patch 6"'
        "--additionalfolder=`"$InstancePath`""
        "--runscript=`"$scriptPath`""
    )
    $process = Start-Process -FilePath $CodesysExe -ArgumentList $arguments -NoNewWindow -PassThru
    if (-not $process.WaitForExit(120000)) {
        Stop-Process -Id $process.Id
        $process.WaitForExit()
        throw 'CODESYS simulation did not exit within two minutes.'
    }

    $result = if (Test-Path -LiteralPath $env:RC4X_TEST_RESULT -PathType Leaf) {
        Get-Content -LiteralPath $env:RC4X_TEST_RESULT -Raw -Encoding UTF8
    } else {
        'CODESYS did not report a test result.'
    }
    if ($process.ExitCode -ne 0) {
        throw "CODESYS exited with code $($process.ExitCode). $result"
    }
    if ($result -cne 'OK') {
        throw "Structured Text simulation failed: $result"
    }
    Write-Host 'Structured Text simulation tests passed.'
} finally {
    $env:RC4X_TEST_RESULT = $previousResult
    Remove-Item -LiteralPath $workDir.FullName -Recurse
}
