# 造梦西游4独立开发版

此目录包含从恢复工程构建的离线测试版本。它与原游戏目录分开运行，游戏文件位于 `造梦西游4` 子目录中。

## 启动

双击 `Start-Game.cmd`。首次启动时在游戏内创建角色，后续进度保存在 `造梦西游4/test-data/play.json`。每次运行记录保存在 `造梦西游4/sessions`。需要运行另一个构建时，可用 `Start-Game.ps1 -GameFile game-<16位哈希>.swf` 指定应用目录中的文件。

运行需要 D 盘的 AIR 30 运行环境，路径为 `D:\Codex\Tools\AIR-Runtime-30.0.0.107`。`Start-Game.ps1 -Smoke` 可运行隐藏启动检查。

## 当前版本

- 游戏版本：v57.3
- 离线构建：`20261219-155009-offline-6ff785`
- 构建修改：离线运行适配、存档隔离、恢复源码兼容修复和图标 PNG 回收提示调整
- 画面尺寸：940×590
- SWF 帧率设置：30 FPS

源文件是从 SWF 恢复的 ActionScript 3 工程，不是原始工程。当前独立构建和离线适配的说明见 `analysis/AS3Project/README.md`。

`test-data`、`sessions`、性能采样数据和个人 Skills 属于本地内容，Git 忽略这些内容。
