---
name: game-regression-testing
description: Design and perform regression checks after performance changes to this AIR 30 and ActionScript 3 game, especially combat timing, hit detection, equipment, saves, resource loading, and scene lifecycle. Use when validating a change for behavior preservation.
---

# 游戏回归测试

验证性能改动是否保留现有游戏行为。不得把测试过程中的修改、调参或存档覆盖当作默认许可。

## 工作步骤

1. 读取 `AGENTS.md` 和改动说明，检查 Git 差异及预期影响路径。确认游戏构建版本和测试副本，避免污染玩家唯一存档。
2. 根据改动路径设计基线与改动后相同的测试场景，并记录角色、关卡、敌人、操作顺序和构建版本。
3. 战斗/碰撞改动时核对攻击命中目标、伤害、击退、连击顺序、敌人受击行为和技能时序。
4. 装备/BUFF/存档改动时核对装备状态、属性与 BUFF、升级数据、掉落数据、JSON 存档写入和重启后读取。不得覆盖唯一存档来做测试。
5. 资源/动画改动时核对首次和重复加载、动画帧顺序、技能特效可见性、返回主城后的资源清理与重复进关行为。
6. 记录实际 FPS/帧时间、CPU、GPU、内存和日志变化。资源不可用时标为未测，不从画面观感推导精确数值。
7. 发现玩法变化、数据损坏、错误日志或重复进关内存持续抬升时，停止扩大测试，保留证据并通知用户。

## 完成标准

- 覆盖改动直接影响的路径和相关关键路径。
- 报告通过/失败/未测项及复现条件。
- 性能对比与功能正确性分开汇报，不能用帧率提升抵消行为回归。
