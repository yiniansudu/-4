---
name: game-performance-audit
description: Analyze measured performance symptoms in this ActionScript 3 and Adobe AIR 30 game, including combat, resource loading, synchronous local saves, and memory behavior. Use when collecting or interpreting profiler/runtime evidence. Do not use to make code changes.
---

# 游戏性能审计

用于定位本项目的卡顿和性能瓶颈。游戏使用 Flash 显示列表和 AIR，包含自有 `com.game.engine`、Nape、DragonBones、GreenSock 和本地同步存档路径。当前项目副本主要是编译产物，缺少原始 AS3 工程。

## 工作步骤

1. 先查看 `AGENTS.md`、用户描述的具体场景和当前工作区状态。沿用已完成诊断结果，不重复基础项目识别，除非新证据显示项目发生变化。
2. 把现象拆成可复现的事件，例如空场移动、普通攻击、技能特效、怪物密集、穿装备、掉落升级或进出关卡。记录游戏版本、关卡、操作和采样时间。
3. 使用现有、只读且已获准的采样方式。优先获取帧间隔或慢帧分布，再按问题需要采集进程/线程 CPU、GPU 引擎、工作集与专用内存、磁盘读写、资源日志和存档文件时间。
4. 对比基线场景与问题场景。把用户操作时刻、应用日志时间和操作系统采样放在同一时钟轴上。标明不同工具的采样粒度和时钟精度。
5. 如需静态检查 SWF 字节码、日志或资源，记录检查对象与方法偏移。没有源代码时不得编造源码文件、行号或方法耗时。
6. 将结果分为已证实、支持性线索和待验证假设。时间相关性不能单独证明因果。整机平均 CPU 不能排除单个游戏线程瓶颈；日志行数和资源数不能代表每帧工作量。
7. 按对用户可见卡顿的证据强度和影响排序，提出下一项最小验证实验。此 Skill 仅作诊断，不实施代码或配置变更。

## 项目重点

- 战斗路径关注 `BattleMap.onEnter`、`BattleMapBase.checkCollide`、`Collide.check`、`PlayerEntity.hitTest`、Nape `Physics.step`、AI 与 BUFF 更新，以及 DragonBones、滤镜和透明特效的重叠绘制。
- 装备、掉落、升级路径关注装备响应、BUFF/属性整理、`LocalHold.saveDataAll`、`LocalServerPlayerHandler`、JSON 序列化和同步文件写入。
- 进关或首次释放技能关注 `AssetLoader`、`BundleLoader`、`AssetManager`、SWF/图集解码、`BitmapData` 绘制与缓存生命周期。
- 越玩越卡时比较多轮进出关后的内存低点、对象/资源回收线索、句柄和日志增长，区分预热缓存与持续泄漏。
- 游戏配置的逻辑帧率约为 30 FPS。不能为了诊断自行修改帧率、渲染模式、AIR 启动参数或游戏配置。

## 完成标准

- 说明复现条件、采样口径和数据来源。
- 每个结论带证据等级，并保留缺失数据和工具局限。
- 优化建议映射到已识别的架构路径，给出不改变玩法的验证方向。
- 不修改项目文件；如任务要求实施，改用 `$game-performance-optimization` 并先确认授权范围。
