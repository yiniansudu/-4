param(
    [switch]$Smoke,
    [string]$GameFile = 'game-a8094f3a99e03941.swf'
)

$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
$appRoot = Join-Path $projectRoot '造梦西游4'
$runtimeRoot = 'D:\Codex\Tools\AIR-Runtime-30.0.0.107'
$adlPath = Join-Path $runtimeRoot 'bin\adl.exe'
$runtimePath = Join-Path $runtimeRoot 'runtime'
$descriptorPath = Join-Path $appRoot 'ZaomengDev.xml'
if ($GameFile -notmatch '^game-[a-f0-9]{16}\.swf$') {
    throw 'GameFile 必须是 game-加 16 位小写十六进制哈希的 SWF 文件名。'
}
$gameFile = $GameFile

try {
    foreach ($requiredPath in @($adlPath, $runtimePath, $descriptorPath, (Join-Path $appRoot $gameFile), (Join-Path $appRoot 'launcher.swf'), (Join-Path $appRoot 'config'), (Join-Path $appRoot 'assets'))) {
        if (-not (Test-Path -LiteralPath $requiredPath)) {
            throw "缺少运行文件：$requiredPath"
        }
    }

    $sessionsPath = Join-Path $appRoot 'sessions'
    $savePath = Join-Path $appRoot 'test-data'
    New-Item -ItemType Directory -Path $sessionsPath -Force | Out-Null
    New-Item -ItemType Directory -Path $savePath -Force | Out-Null

    $sessionName = 'run-' + [Guid]::NewGuid().ToString('N').Substring(0, 12)
    New-Item -ItemType Directory -Path (Join-Path $sessionsPath $sessionName) | Out-Null

    $profileName = 'play'
    $inputScript = '[]'
    if ($Smoke) {
        $profileName = 'test'
        $inputScript = '[[3000,"shot"],[7000,"exit"]]'
        # Windows PowerShell 5.1 strips unescaped JSON quotes when invoking adl.exe.
        if ($PSVersionTable.PSVersion.Major -eq 5) {
            $inputScript = $inputScript.Replace('"', '\"')
        }
    }

    $arguments = @(
        '-runtime', $runtimePath,
        '-nodebug',
        $descriptorPath,
        $appRoot,
        '--',
        $sessionName,
        $gameFile,
        $profileName,
        $inputScript
    )

    Push-Location $appRoot
    try {
        & $adlPath @arguments
        $resultCode = $LASTEXITCODE
    }
    finally {
        Pop-Location
    }

    if ($resultCode -ne 0) {
        throw "游戏退出代码为 $resultCode。会话记录位于 $sessionsPath\$sessionName"
    }
}
catch {
    if ($Smoke) {
        Write-Error $_.Exception.Message
        exit 1
    }
    Add-Type -AssemblyName PresentationFramework
    [System.Windows.MessageBox]::Show($_.Exception.Message, '造梦西游4独立开发版', 'OK', 'Error') | Out-Null
    exit 1
}
