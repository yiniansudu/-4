# 恢复源码与独立编译

`src` 是从《造梦西游4》v57.3 SWF 恢复并经过离线运行适配的 ActionScript 3 源码，不是作者提供的原始工程。反编译恢复可能丢失类型、注释及部分源码结构，行为必须通过构建和游戏回归验证。

当前源码来自已验证离线候选 `20261219-155009-offline-6ff785`。此候选的原始 SWF 和离线补丁摘要见 `../../造梦西游4/game-0d44074efedebbcb.swf` 与本目录 `offline.diff`。`all.xml`、`local-services.swc` 和 `lib/nape-release-2.0.16.swc` 是当前完整编译所需输入。

## 编译环境

- Windows
- Java 21，预期位于 `D:\Codex\Tools\EclipseTemurin-JRE-21.0.13\bin\java.exe`
- Apache Flex SDK 4.16.1，预期位于 `D:\Codex\Tools\Apache-Flex-SDK-4.16.1\apache-flex-sdk-4.16.1`
- Adobe AIR 30 的 `airglobal.swc`，预期位于 `D:\Codex\Tools\FFDec\flashlib\airglobal.swc`

运行 `Build-Swf.ps1` 会在被 Git 忽略的 `builds` 子目录中生成一个独立 SWF，不会覆盖游戏目录内的稳定版或探索版。编译成功后，脚本会按输出哈希为 SWF 命名。将新文件复制为探索版文件名 `造梦西游4/game-<哈希>.swf`，并同步更新 `Start-Game.cs` 中的探索版文件名，然后重新编译 `Start-Game.exe`。日常目录只保留稳定版和探索版两个 SWF。

```powershell
.\Start-Game.exe
.\Start-Game.exe stable
```

需要先通过 `Start-Game.ps1 -Smoke` 运行隐藏启动检查。真实试玩产生的存档和运行记录保存在 `造梦西游4/test-data` 与 `造梦西游4/sessions`，这两个目录由 Git 忽略。

编译仅说明源码通过当前编译链。它不能证明所有关卡、技能、装备、存档迁移或原版行为完全一致。

## 本机验证记录

- 使用 `Build-Swf.ps1` 编译时，Java/Flex 编译退出码为 0，509 条编译警告，0 条编译错误。
- 产物 `game-1abc9a0d1d63ab1f.swf` 经 `Start-Game.ps1 -GameFile game-1abc9a0d1d63ab1f.swf -Smoke` 启动检查，入口为 `Preload`，225 项配置读取，运行错误 0，拦截和拒绝访问计数均为 0，存档写入数为 0。
- 默认试玩文件 `game-0d44074efedebbcb.swf` 也通过同一启动检查。该隐藏检查只进入初始化流程并自动退出，没有覆盖真实关卡、战斗、装备、长期游玩或性能表现。
- 2026-12-20 在任务页三个筛选按钮增加停止自动播放的修复后，编译得到 `game-02a463e0f9ad886b.swf`。编译退出码 0、509 条警告、0 条错误，SHA-256 为 `02a463e0f9ad886b1379388959a8dd64a7a404bf489ca5ad23c56e53304f3bb6`。该版本尚未运行 Smoke 或实际玩法回归。
- 2026-12-20 背包整理、充值礼包和出售逻辑改动后，源码编译退出码 0、507 条警告、0 条错误，最终候选为 `game-9669d5b7101c2f6c.swf`。仅确认编译成功，未运行 Smoke 或真实玩法回归。该文件现作为探索版，仍需用户试玩。
- 当前稳定版为 `game-0d44074efedebbcb.swf`，当前探索版为 `game-12e0639a345d4b83.swf`。此前的中间候选已从游戏目录移除。Git 历史保留原有跟踪文件恢复来源。
- 稳定版与探索版启动时均传入 `play` 配置。启动器为每次运行创建独立会话目录，但存档路径和跨版本共用关系由外部 `local-services.swc` 管理，尚未完成本地存档实测。
- 2026-12-20 用户明确充值大回馈礼包允许重复领取。探索版移除了已领限制，并为单项领取增加了离线发奖处理。奖励来自当前回馈配置，每次成功后刷新背包并保存。新候选 `game-71659fe43238f7b8.swf` 编译退出码 0、507 条警告、0 条错误，尚未做游戏内回归。

- `game-12e0639a345d4b83.swf` 已编译并用隔离存档实测背包第 20 页和第 19 页、VIP8 重复发奖、VIP 充值每次加 100,000 点券和充值大回馈单项重复领取。编译退出码 0、507 条警告、0 条错误。启动响应对照及尚未验证的操作见根目录项目进展报告。
