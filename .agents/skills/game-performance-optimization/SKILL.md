---
name: game-performance-optimization
description: Plan or implement narrowly scoped, evidence-based performance improvements for this ActionScript 3 and Adobe AIR 30 game while preserving gameplay and visual quality. Use when the user requests an optimization change, not for measurement-only audits.
---

# 游戏性能优化

仅在用户明确要求优化或修改时使用。本项目是 AIR 30 / AS3 游戏，使用 Flash 显示列表、自有引擎、Nape、DragonBones、GreenSock 与本地存档。现有目录缺少原始 AS3 工程，因此先确认目标是否有可维护源码和可复现构建链。

## 工作步骤

1. 读取 `AGENTS.md`，检查 Git 状态、源码/构建入口和相关子系统。保留已有工作区变更。
2. 要求候选瓶颈有 Profiler、帧时序、重复可复现行为或可验证调用路径支持。仅有猜测时先提出最小测量实验，不改代码。
3. 确认用户允许的文件范围和行为边界。说明改动原因、预计收益机制、风险、回退办法和验证计划。
4. 选择最小局部改动。优先复用本项目现有缓存、对象生命周期和更新机制；不要引入不兼容的 API 或新运行依赖。
5. 保持 AS3/AIR 30 兼容性。检查 Juggler/ENTER_FRAME 生命周期、事件监听器、定时器、显示列表所有权、BitmapData 与 Loader 清理，以及 Nape 物理步进和原有命中判定时序。
6. 不改变玩法、技能数值、敌人决策、伤害、碰撞边界、特效视觉质量或关卡内容。涉及这些风险时停止并先说明。
7. 在相同 AIR 构建、关卡、角色、操作和画面条件下比较修改前后帧时间、FPS、CPU、GPU、内存和资源加载数据。报告实际可得值及不可得值，不把理论收益说成测量收益。
8. 执行适当的 AS3 编译、场景回归和存档验证。没有源码/编译器时不得修改编译后 SWF 代替工程修复，也不得声称完成编译。

## 建议与限制

- 碰撞优化须保留像素级命中和原判定顺序，以同一攻击场景核对命中对象与伤害。
- 资源复用须处理 AIR Loader/应用域和 BitmapData 生命周期，避免共享资源被错误释放或跨关卡泄漏。
- 缓存与对象池须有明确容量、复用条件和释放边界，不能仅因分配频繁就无限保留对象。
- 存档优化须保证 JSON 内容、写入完成时机、退出持久性和异常恢复语义一致。不要在本地单机版本中假定网络服务行为。
- 绘制优化须用运行时 GPU/帧数据验证。不得为了降低绘制量删减特效、降低贴图分辨率或改变渲染质量。

## 完成标准

- 改动保持在授权范围并可审阅，列明文件和风险。
- 有可重复的修改前后数据和相关功能回归结果，或明确说明无法验证的项目。
- 用户可理解地知道改了什么、为何改、性能变化和残余风险。
