# 恢复源码与独立编译

`src` 是从《造梦西游4》v57.3 SWF 恢复并经过离线运行适配的 ActionScript 3 源码，不是作者提供的原始工程。反编译恢复可能丢失类型、注释及部分源码结构，行为必须通过构建和游戏回归验证。

当前源码来自已验证离线候选 `20261219-155009-offline-6ff785`。此候选的原始 SWF 和离线补丁摘要见 `../../造梦西游4/game-0d44074efedebbcb.swf` 与本目录 `offline.diff`。`all.xml`、`local-services.swc` 和 `lib/nape-release-2.0.16.swc` 是当前完整编译所需输入。

## 编译环境

- Windows
- Java 21，预期位于 `D:\Codex\Tools\EclipseTemurin-JRE-21.0.13\bin\java.exe`
- Apache Flex SDK 4.16.1，预期位于 `D:\Codex\Tools\Apache-Flex-SDK-4.16.1\apache-flex-sdk-4.16.1`
- Adobe AIR 30 的 `airglobal.swc`，预期位于 `D:\Codex\Tools\FFDec\flashlib\airglobal.swc`

运行 `Build-Swf.ps1` 会在被 Git 忽略的 `builds` 子目录中生成一个独立 SWF，不覆盖正在使用的游戏文件。编译成功后，脚本会按输出哈希为 SWF 命名。把该文件复制到项目根目录的 `造梦西游4` 子目录后，可用以下命令启动：

```powershell
.\Start-Game.ps1 -GameFile game-<16位哈希>.swf
```

需要先通过 `Start-Game.ps1 -Smoke` 运行隐藏启动检查。真实试玩产生的存档和运行记录保存在 `造梦西游4/test-data` 与 `造梦西游4/sessions`，这两个目录由 Git 忽略。

编译仅说明源码通过当前编译链。它不能证明所有关卡、技能、装备、存档迁移或原版行为完全一致。

## 本机验证记录

- 2026-12-19 使用 `Build-Swf.ps1` 编译，Java/Flex 编译退出码为 0，509 条编译警告，0 条编译错误。
- 产物 `game-1abc9a0d1d63ab1f.swf` 经 `Start-Game.ps1 -GameFile game-1abc9a0d1d63ab1f.swf -Smoke` 启动检查，入口为 `Preload`，225 项配置读取，运行错误 0，拦截和拒绝访问计数均为 0，存档写入数为 0。
- 默认试玩文件 `game-0d44074efedebbcb.swf` 也通过同一启动检查。该隐藏检查只进入初始化流程并自动退出，没有覆盖真实关卡、战斗、装备、长期游玩或性能表现。
