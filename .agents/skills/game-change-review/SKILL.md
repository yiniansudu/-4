---
name: game-change-review
description: Review a proposed or completed change in this compiled AIR 30 and ActionScript 3 game for scope, architecture fit, gameplay risk, data safety, and verification quality. Use for change review without independently editing the reviewed files.
---

# 游戏改动审查

对改动作独立审阅，不代替优化实施，也不修改被审查文件。项目主要包含编译后的 SWF、AIR 启动文件和资源，原始 AS3 工程目前缺失。

## 审查步骤

1. 读取 `AGENTS.md`、用户授权范围、Git 状态和完整差异。区分本次修改与原有未提交文件。
2. 检查修改是否触及授权外的源码/配置/存档/启动参数，是否有大范围重构、删除或替换既有系统。
3. 沿现有架构检查 AS3/AIR 30 兼容性、事件和 Juggler 生命周期、Loader 与 BitmapData 所有权、Nape 更新顺序、DragonBones 显示对象清理及本地保存语义。
4. 检查行为保持风险，重点关注攻击命中与伤害、技能时序、敌人 AI、BUFF/装备属性、关卡事件、资源可见性和存档兼容。
5. 核对优化主张是否有修改前后同场景数据支撑。明确 FPS/帧时间、CPU、GPU、内存各自的实际采集口径；识别把相关性当因果、平均 CPU 当线程耗时或静态代码当运行时热点的情况。
6. 核对编译、自动/手动测试和回归证据。没有运行的测试应标为未执行，不能由代码审阅推断为通过。
7. 先列出可能造成严重功能或数据风险的问题，再列一般问题，注明文件、位置、影响和复现/验证建议。没有发现问题时说明审阅范围与残余风险。

## 完成标准

- 覆盖完整差异和用户授权范围。
- 结论有具体文件和可核实证据。
- 清楚区分问题、疑问与未验证风险。
- 不擅自修复或重写被审查内容。
