# Unified build/test entry. Profile and source paths are read from config/project.yaml.
param(
    [ValidateSet('Build', 'Test', 'All')]
    [string]$Target = 'Build',
    [string]$Profile = '',
    [int]$TimeoutSeconds = 180,
    [switch]$Clean
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
. (Join-Path $PSScriptRoot 'read-project.ps1')

$project = Get-ProjectMetadata -Root $root
if (-not $Profile) { $Profile = $project.language_profile }

function Write-Report {
    param([string]$Name, [string]$Profile, [string]$Status, [string]$Message = '')

    $report = [pscustomobject]@{
        profile   = $Profile
        target    = $Name
        status    = $Status
        timestamp = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
        message   = $Message
    }

    $buildDir = Join-Path $root 'build'
    New-Item -ItemType Directory -Path $buildDir -Force | Out-Null
    $reportFile = Join-Path $buildDir ("last-{0}.json" -f $Name.ToLower())
    $report | ConvertTo-Json | Set-Content -Path $reportFile -Encoding ASCII
    Write-Host ("[{0}] {1}: {2}" -f $Status.ToUpper(), $Name, $Message)
}

function Find-CubeIde {
    if ($env:STM32CUBEIDE_EXE -and (Test-Path -LiteralPath $env:STM32CUBEIDE_EXE)) {
        return $env:STM32CUBEIDE_EXE
    }

    $command = Get-Command stm32cubeide.exe -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($command) { return $command.Source }

    $searchRoots = @('C:\ST', 'C:\Program Files\STMicroelectronics')
    foreach ($searchRoot in $searchRoots) {
        if (Test-Path -LiteralPath $searchRoot) {
            $candidate = Get-ChildItem -LiteralPath $searchRoot -Recurse -Filter 'stm32cubeide.exe' -File -ErrorAction SilentlyContinue |
                Sort-Object LastWriteTime -Descending |
                Select-Object -First 1
            if ($candidate) { return $candidate.FullName }
        }
    }
    return $null
}

function Invoke-FirmwareBuild {
    $firmwareRelative = if ($project.firmware_path) { $project.firmware_path } else { '2. Software/robot' }
    $firmwarePath = Join-Path $root ($firmwareRelative -replace '/', '\')
    $projectFile = Join-Path $firmwarePath '.cproject'

    if (-not (Test-Path -LiteralPath $projectFile)) {
        Write-Report -Name 'Build' -Profile $Profile -Status 'not_configured' -Message "STM32CubeIDE project not found: $firmwarePath"
        return $false
    }

    $cubeIde = Find-CubeIde
    if (-not $cubeIde) {
        Write-Report -Name 'Build' -Profile $Profile -Status 'not_configured' -Message 'STM32CubeIDE executable not found; set STM32CUBEIDE_EXE'
        return $false
    }

    $workspace = Join-Path $env:TEMP 'zero-robotic-arm-cubeide-workspace'
    New-Item -ItemType Directory -Path $workspace -Force | Out-Null
    $logPath = Join-Path $root 'build\last-build.log'
    $errPath = Join-Path $root 'build\last-build.err.log'
    $buildOption = if ($Clean) { '-cleanBuild' } else { '-build' }
    $argumentLine = "-nosplash -application org.eclipse.cdt.managedbuilder.core.headlessbuild -data `"$workspace`" -import `"$firmwarePath`" $buildOption robot/Debug"

    Write-Host "STM32CubeIDE build: $cubeIde"
    $process = Start-Process -FilePath $cubeIde -ArgumentList $argumentLine -NoNewWindow -PassThru `
        -RedirectStandardOutput $logPath -RedirectStandardError $errPath
    $finished = $process.WaitForExit($TimeoutSeconds * 1000)
    if (-not $finished) {
        $process.Kill()
        Write-Report -Name 'Build' -Profile $Profile -Status 'failed' -Message "Build timed out after $TimeoutSeconds seconds; see build/last-build.log"
        return $false
    }

    if ($process.ExitCode -eq 0) {
        Write-Report -Name 'Build' -Profile $Profile -Status 'passed' -Message "STM32CubeIDE Debug build completed; log: build/last-build.log"
        return $true
    }

    Write-Report -Name 'Build' -Profile $Profile -Status 'failed' -Message "STM32CubeIDE exited with code $($process.ExitCode); see build/last-build.log"
    return $false
}

function Invoke-TestStep {
    Write-Report -Name 'Test' -Profile $Profile -Status 'not_configured' -Message 'No host-side test target is configured yet; see EXC-002'
    return $false
}

$success = $true
switch ($Target) {
    'Build' { $success = Invoke-FirmwareBuild }
    'Test'  { $success = Invoke-TestStep }
    'All'   {
        $buildOk = Invoke-FirmwareBuild
        $testOk = Invoke-TestStep
        $success = $buildOk -and $testOk
    }
}

if (-not $success) { exit 1 }
exit 0