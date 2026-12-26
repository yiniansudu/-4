param()

$ErrorActionPreference = 'Stop'
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$sourceRoot = Join-Path $PSScriptRoot 'src'
$runtimeRoot = 'D:\Codex\Tools'
if ($env:ZM4_TOOLS) { $runtimeRoot = (Resolve-Path -LiteralPath $env:ZM4_TOOLS).Path }
$javaPath = Join-Path $runtimeRoot 'EclipseTemurin-JRE-21.0.13\bin\java.exe'
$sdkRoot = Join-Path $runtimeRoot 'Apache-Flex-SDK-4.16.1\apache-flex-sdk-4.16.1'
$compilerJar = Join-Path $sdkRoot 'lib\mxmlc.jar'
$airGlobal = Join-Path $runtimeRoot 'FFDec\flashlib\airglobal.swc'
$nape = Join-Path $PSScriptRoot 'lib\nape-release-2.0.16.swc'
$services = Join-Path $PSScriptRoot 'local-services.swc'
$config = Join-Path $PSScriptRoot 'all.xml'

foreach ($required in @($javaPath, $compilerJar, $airGlobal, $nape, $services, $config, (Join-Path $sourceRoot 'Preload.as'))) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
        throw "缺少编译依赖或源码：$required"
    }
}

$buildId = Get-Date -Format 'yyyyMMdd-HHmmss'
$outputDirectory = Join-Path $PSScriptRoot "builds\$buildId"
$outputRelative = "builds\$buildId"
New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
$tempDirectory = Join-Path $outputDirectory 'tmp'
New-Item -ItemType Directory -Path $tempDirectory -Force | Out-Null
$temporarySwf = Join-Path $outputDirectory 'candidate.swf'
$arguments = @(
    '-Xmx2200m',
    '-XX:-UsePerfData',
    '-Duser.language=en',
    '-Duser.country=US',
    '-Dfile.encoding=UTF-8',
    "-Djava.io.tmpdir=$tempDirectory",
    "-Duser.home=$tempDirectory",
    "-Dapplication.home=$sdkRoot",
    '-jar', $compilerJar,
    '-load-config=',
    "-compiler.external-library-path=$airGlobal",
    '-compiler.source-path=src',
    '-target-player=30.0',
    '-swf-version=17',
    '-debug=false',
    '-optimize=true',
    "-output=$outputRelative\candidate.swf",
    "-compiler.library-path=$nape,local-services.swc",
    '-compiler.strict=true',
    "-link-report=$outputRelative\link.xml",
    '-load-config+=all.xml',
    'src/Preload.as'
)

$env:TEMP = $tempDirectory
$env:TMP = $tempDirectory
Push-Location $PSScriptRoot
try {
    $compileLog = Join-Path $outputDirectory 'compile.log'
    & $javaPath @arguments *> $compileLog
    $compileExitCode = $LASTEXITCODE
    $warningCount = (Select-String -LiteralPath $compileLog -SimpleMatch 'Warning:' | Measure-Object).Count
    $errorCount = (Select-String -LiteralPath $compileLog -SimpleMatch 'Error:' | Measure-Object).Count
    Write-Output "编译器退出码：$compileExitCode，警告数：$warningCount，错误数：$errorCount"
    if ($compileExitCode -ne 0) {
        throw "ActionScript 编译失败，日志位于 $outputDirectory\compile.log"
    }
}
finally {
    Pop-Location
}

$hash = (Get-FileHash -LiteralPath $temporarySwf -Algorithm SHA256).Hash.ToLowerInvariant().Substring(0, 16)
$namedSwf = Join-Path $outputDirectory "game-$hash.swf"
Move-Item -LiteralPath $temporarySwf -Destination $namedSwf
Write-Output "编译成功：$namedSwf"
Write-Output "SHA-256 前 16 位：$hash"
Write-Output '此结果尚未运行游戏回归。'
