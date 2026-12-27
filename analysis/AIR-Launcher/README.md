# AIR 日常启动壳

这里编译的是 `造梦西游4/launcher.swf`。游戏本体 `game-*.swf` 仍由 AS3Project 单独构建。源文件来自 20261219-193525-launcher-fda78a 构建留档，其 app.swf 与本次修复前仓库的 launcher.swf SHA-256 同为 `60a2b792a8d18b856d963346ba0663574761e58b5ea0616f6c0699c908469104`。

在显示窗口前设置 `NO_SCALE` 和 `TOP_LEFT`，由游戏的 `Preload.fitDirectClient` 统一处理 940×590 画面缩放与留边。回归驱动有自己的 DevLauncher，舞台设置需保持一致。不要把测试驱动当作日常启动壳。

## 本机构建

从仓库根目录运行 PowerShell。下列命令只在忽略目录生成候选文件。

```powershell
$tools = 'D:/Codex/Tools'
$sdk = "$tools/Apache-Flex-SDK-4.16.1/apache-flex-sdk-4.16.1"
$dir = New-Item -ItemType Directory -Path ("analysis/AS3Project/builds/launcher-" + (Get-Date -Format yyyyMMdd-HHmmss))
Push-Location analysis/AIR-Launcher
try {
    & "$tools/EclipseTemurin-JRE-21.0.13/bin/java.exe" "-Dapplication.home=$sdk" '-Dfile.encoding=UTF-8' '-Duser.language=en' `
        -jar "$sdk/lib/mxmlc.jar" '-load-config=' "-compiler.external-library-path=$tools/FFDec/flashlib/airglobal.swc" `
        '-compiler.source-path=src' '-target-player=30.0' '-swf-version=17' '-debug=false' '-optimize=true' `
        '-compiler.strict=true' "-output=$dir/launcher.swf" src/DevLauncher.as
    if ($LASTEXITCODE) { throw '启动壳编译失败' }
    Get-FileHash "$dir/launcher.swf"
} finally { Pop-Location }
```

用私有桌面和独立的空档副本启动日常壳，对照原画和高清回退的客户区截图，核对开始游戏、底栏、右侧文字、最大化和还原。测试驱动的 `R6-WINDOWS` 另查舞台模式、窗口尺寸和世界按钮坐标。只看显示树边界无法识别 AIR 在最终输出时再次缩放的问题。
