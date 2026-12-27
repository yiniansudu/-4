# BATTLE-PERF 独立基准

所有命令都在仓库根目录、同一 PowerShell 7 终端中串行运行。使用 Windows 私有桌面和隔离匿名档。无需操作日常游戏窗口。完整探索回归仍是 `run.py --version explore --jobs 1`，此基准不占其中的编号。结果见[报告](../../../性能优化报告.md)和[逐轮数据](../性能逐轮数据.md)。

## 准备

使用本分支的干净检出，安装或在用户目录准备 Python 3.10 以上、Git、Robocopy、PowerShell 7 和原工程编译依赖。原脚本默认工具目录可用时省略第一行。下例约定工具目录在仓库同级。环境变量只影响本终端的构建和回归，日常启动脚本仍走原路径。

```powershell
$env:ZM4_TOOLS = (Resolve-Path ..\zm4-perf-tools).Path
$bench = 'analysis/回归检查/performance.py'
$tools = 'analysis/回归检查/perf'
python -B -X utf8 "$tools/check_timelines.py"
Push-Location analysis/回归检查
try { python -B -X utf8 -m unittest perf.test_cycles perf.test_cycle_reload perf.test_fire perf.test_stats perf.test_compare perf.test_frames perf.test_gpu perf.test_encounters perf.test_entry perf.test_replay perf.test_role perf.test_stagger perf.test_scenes perf.test_saves perf.test_trace_windows } finally { Pop-Location }
python -B -X utf8 $bench smoke
python -B -X utf8 $bench battle --repeat 2
python -B -X utf8 "$tools/summary.py"
```

工具根目录下应有以下相对路径，SDK 需完整。与本轮版本、来源和摘要的对照见根目录报告。

- `AIR-Runtime-30.0.0.107/bin/adl.exe` 及同级于 bin 的 runtime。
- `EclipseTemurin-JRE-21.0.13/bin/java.exe`。
- `Apache-Flex-SDK-4.16.1/apache-flex-sdk-4.16.1/lib/mxmlc.jar`。
- `FFDec/flashlib/airglobal.swc`，需与 AIR 30 编译接口一致。

## 一条命令对照原探索版

同一终端配置好上述工具后，从仓库根目录选择一条执行。每次使用原探索版 S 与当前检出的 ExplorerGameFile，按 AB、BA、AB 跑三对独立进程，输出报告编号、工作量、各对差与中位数。每次游戏结束都要经过已有的控制器退出、保护与会话检查。失败会停止，不会改用前台。可在命令末尾追加 `--pairs 2` 至 `--pairs 5` 调整次数。

~~~powershell
python -B -X utf8 analysis/回归检查/perf/replay.py first
python -B -X utf8 analysis/回归检查/perf/replay.py firstDense
python -B -X utf8 analysis/回归检查/perf/replay.py battleRest
python -B -X utf8 analysis/回归检查/perf/replay.py battle
python -B -X utf8 analysis/回归检查/perf/replay.py dense
python -B -X utf8 analysis/回归检查/perf/replay.py fire
python -B -X utf8 analysis/回归检查/perf/replay.py cross
python -B -X utf8 analysis/回归检查/perf/replay.py rush
python -B -X utf8 analysis/回归检查/perf/replay.py rushDense
python -B -X utf8 analysis/回归检查/perf/replay.py cast
python -B -X utf8 analysis/回归检查/perf/replay.py castDense
python -B -X utf8 analysis/回归检查/perf/replay.py upgrade
python -B -X utf8 analysis/回归检查/perf/replay.py gear
python -B -X utf8 analysis/回归检查/perf/replay.py field
~~~

first、firstDense 的重点是从选关到实际右移。对照从原始帧、角色记录、可控标记与内部按键重算，要求按住窗口中每帧都有同一关的存活角色。battle、dense 检查常规战斗。rush、rushDense 在首个可控帧按 U，突进后须出现活敌。cast、castDense 先按 A 移到左侧，松开后第一次恢复可控待机时按 U，间隔数秒再按一次。必须两次消耗 19 点蓝并观察到动作 72，且全程无活敌。clickToCast 从选关计到首次观察到耗蓝和相应动作，包含加载和可能的转身等待。cast 和 warm 分别从对应的 U 派发时点起算，afterKey 和 afterWarm 是各自按下后 1.5 秒的最长帧。均为应用内观测。

upgrade、gear、field 每轮均启动独立的第二进程验证重载。主进程序号为 .1、.3 等，第二进程不计为新一轮。upgrade 用首次从 6 级升到 7 级的实际帧，与同帧死亡和重启经验核对。three 是该帧及随后两帧合计。gear 在城镇点开背包，field 在无活敌的朱雀街用 C 开包。两种脚本均重验八次换装、再开和重载后的装备、背包、战力和 BUFF。typical 和 worst 为穿脱后各 1.5 秒内最长帧的中位和最大值。overlap 是升级间隔或换装 ≥100 ms 间隔与沙盒写入的交集总长，保留原始长帧。所有这些命令都要求退出与保护检查成功。

复跑脚本只读取本地 Git 的 8ab0db11 里的原探索 SWF，核对完整 SHA-256，保存到唯一的 builds/reference-* 目录。历史深度不足时需有包含该提交的本地仓库。不会访问远端、切换工作树或替换正式入口。配对结果分开解释，不能把死亡数和实际用蓝次数不同的场次当作相同战斗负载。

## 重建同工具链两版

用 `git archive` 取补齐缺失源文件后的 A0 版本。保留仓库根目录的 .gitattributes 对文件的处理。指定提交后用空格再写路径，直接把子树作为归档根会在部分 Windows 环境改变 .as 的换行。其后性能驱动与生产代码独立。下例不切换当前检出，输出仅进入忽略目录。新产物的时间戳、编译顺序或元数据可能导致哈希不同。保存本次编译的日志、链接定义、完整哈希与路径。不要按修改时间自动挑一个 SWF。

```powershell
$work = "analysis/AS3Project/builds/baseline-$([guid]::NewGuid().ToString('N'))"
New-Item -ItemType Directory -Path $work | Out-Null
git archive --format=zip --output="$work/source.zip" f86acad9 analysis/AS3Project
if ($LASTEXITCODE) { throw '基线归档失败' }
Expand-Archive -LiteralPath "$work/source.zip" -DestinationPath "$work/A0"
pwsh -NoProfile -File "$work/A0/analysis/AS3Project/Build-Swf.ps1"
if ($LASTEXITCODE) { throw '基线构建失败' }
$a = @(Get-ChildItem "$work/A0/analysis/AS3Project/builds/*/game-*.swf")
if ($a.Count -ne 1) { throw '需要唯一的新构建' }
$baseline = $a[0].FullName
Get-FileHash -LiteralPath $baseline
pwsh -NoProfile -File analysis/AS3Project/Build-Swf.ps1
if ($LASTEXITCODE) { throw '候选构建失败' }
```

直接测本分支已验收的探索版时，B 侧省略 `--build`。核对新编译字节时，给 B 侧每一条命令补上 `--build` 和刚才编译成功所列文件的完整路径。`--build` 只接受 `analysis/AS3Project/builds/` 下名称与哈希相符的游戏。每一条都等前一条完成并检查退出码和保护结果。

```powershell
python -B -X utf8 $bench smoke --build $baseline
python -B -X utf8 $bench smoke
python -B -X utf8 $bench battle --build $baseline
python -B -X utf8 $bench battle --repeat 2
python -B -X utf8 $bench battle --build $baseline --repeat 2
python -B -X utf8 $bench battle
```

每条命令打印报告路径。复制最后四条计时报告文件名中 `ZaomengRegression-` 后的唯一十六进制前缀，按原顺序输入。`summary.py` 加 `--detail` 查看事件和阶段，默认取最近一轮，故排查历史结果时务必指定编号。

```powershell
$prefixes = (Read-Host '四个报告前缀，空格分隔') -split '\s+'
$sha = (Get-FileHash -LiteralPath $baseline).Hash.ToLowerInvariant()
python -B -X utf8 "$tools/compare.py" --baseline $sha @prefixes
python -B -X utf8 "$tools/summary.py" --detail $prefixes[0]
```

比较器按报告顺序展开每个 `--repeat`，将相邻两轮配成一对，固定差为 B−A。要求保护无变化、版本恰好两种、同模式、同夹具、系统/Python/DPI 与步骤一致、每对 A/B 各一、会话不重复。检查主流程和原始帧摘要。比较分支记录的驱动源文件摘要，早期报告无此字段时仍需按版本核对驱动。编译后的测试壳哈希会随构建变化。报告保留所有轮次，工作量不匹配时不能推断战斗阶段的效果。仅支持本页「一条命令对照原探索版」所列八种无诊断计时。从 actors.csv 第一条到退出帧必须逐条匹配 frames.json。检查实际位置、动作、血量和蓝量差、命中、连击、终结记录、开始可控的时间与活敌数，拒收工作量摘要与原始记录不符的轮次。自动比较要求控制器及工作进程均有明确的退出码 0。重载、装备、截图和长测须分开解读。

## 操作和无效样本

`performance.py` 接受下列模式。`--repeat N` 为 1–10，`smoke`、`long`、`endurance` 和 `soak` 限一次。启动后只在专用桌面内部派发游戏事件，无系统键鼠。长场景单批总时间应小于控制器的 30 分钟上限。不要从日常桌面调用 `native()` 或 `--worker`。若隔离或采集失败，保留 JSON 和日志排查。

|模式|实际动作与核对|
|---|---|
|smoke|在独立应用 ID 的包副本上调用启动脚本冒烟，指定游戏名，检查 Preload、225 项配置、错误、拦截、拒绝、无写入|
|kitFire|未央宫，关内八次换装后用火魔斩，再重启同一档穿戴进关施放。检查两个流程的时序、截图与持久化，均不计入性能对照|
|fire、fireShots|未央宫，悟空贴边向左空放火魔斩，再向右接敌释放。每次须实际扣蓝 66、完成 60 帧的动作 75 并恢复待机。后者按角色局部帧另取图|
|whiff、whiffShots|向左至边界，空场普攻和两次 U，要求无活敌、无受击、实际扣蓝。后者按动作帧单独截图，不计时|
|idle、contact|城镇和关内静置、移动、跳跃。另一轮接敌后不出招，核对受击与掉血|
|first、firstDense|朱雀街、未央宫首次看到可控角色时，游戏内部按下 D 一次，约 600 ms 后释放。核实待机、移动、右移、回图|
|rush、rushDense|朱雀街、未央宫，首次可控立即向前按一次 U。须确认动作 72、耗蓝 19、实际前冲和刷出活敌，记录施法及位移|
|cast、castDense|两关首次可控按 A 左移，在松开后第一个可控待机帧按 U，按计划在 19200 ms 再放。完整观察区段无活敌、命中与受击，两次均须在 1.5 秒内出现动作 72 且真实耗蓝 19|
|stagger|未央宫接敌后在掉血、受击动作 5 且不可操作时只按一次 U。须核对按下、松开和恢复可控，另报 1.5 秒内是否真的施法|
|battleRest|单进程连续五次朱雀街 battle。核对每圈 6 个死亡、峰值 3 个活敌、连击、两次 U 实际扣蓝、开包、回图和静置。固定 54 秒再次选关，每进程约 284 秒|
|battle、dense|朱雀街和未央宫。行走、跳跃、普攻、两次 U、开关背包、回图。用实际关卡、角色移动、敌人、掉血或死亡、连击、技能挂接状态与耗蓝核对|
|bare、visual|相同操作，前者关掉角色观察以估计开销，后者保留六处截图与显示树。两者都不纳入交付对照|
|burst、burstLong|未央宫按在场敌人决定移动、普攻和技能，自然蓄力后发空格。需达到阈值、归零、实际无双开启和持续期结束（至少 14 秒）。长版只增加 100 次追击决策，退出及检查向后平移 22.5 秒|
|finish、defeat|朱雀街自然通关、万佛朝阁自然阵亡。都要读结束面板和 result、回图，再开一个进程验证库存、灵魂、等级、经验与通关次数。含截图|
|upgrade|把匿名起点设为 6 级 699 经验，核对战斗升级、保存和重启|
|bag、pages、items|两件时装和重载，装备页 1→8→1，或原有五条单件/批量物品及重载检查|
|equipped|城镇实际穿脱八步、重开和重启后，保留同一匿名档再进朱雀街。开包核对已穿装备、磁盘实体和回图后的装备。含额外观察，不与普通战斗计时混算|
|gear、field|城镇或关内空场，穿第一套、换第二套、卸下两件、再穿第一套，重开面板并重载。核对战力、属性、背包实体、装备、BUFF、灵魂|
|lightbag、packed|4 或 196 件装备，翻页、穿一套、关闭、重开和重载。装备实体编号唯一|
|fieldLight、fieldPacked|相同 4 / 196 件装备，在朱雀街出生点用 C 开包，逐次核对 1→8→1，穿戴、重开、回图、重启。关内版本要求无受击和存活敌人|
|mall|商城首开、道具页、7 次下一页和 7 次上一页。核对每次 9 件商品、返回顺序和非全透明图标，关闭。检查记录在 shelves.json，不购买|
|reentry、cross、long、endurance、soak|同进程进关、使用 U、回图、开关背包和静置。分别为 2 圈、关卡 2→3→2、10 圈、20 圈或 50 圈。每圈检查实际地图、派发后 U 的动作与 19 点蓝消耗|

`run.profile` 每次从仓库的 `fixtures/角色样例.json` 创建全新测试档，只有重载检查复用同一档。具体变换与时间表在 `scenes.py`、`performance.py` 和 `run.items`。不控制随机数。`pursue` 的实际选择记录在 `inputs.json`。未达到要求的施法、受击、胜负和升级不作成功事件，单个事件缺失即使其余阶段通过也须另标。读档失败、内容异常、保护变化或错误退出不能当作通过。控制器打印总退出码，原始结果以本次报告为准。

poses 使用 battle 的相同输入，在独立的测试壳中按角色实际动画帧截取普攻、技能、连击和收招。每次只记录某标签的第一张，按 poses.json 的标签、时间戳、应用帧、动作、动作帧、角色 x/y、蓝量和连击对齐 PNG。截图单列，不能比较时间或峰值内存。visual 仍按原来的计划时间截图。

### 火魔斩的两段特效

`fire` 只给 r.profile 的匿名悟空增加 1101040、1101050 两个 1 级主动技能。它不验证学习流程。计划 11300 ms 选未央宫，18000 普攻 J，18700 向左 A 350 ms，19300 按 L 250 ms。24000 按 D 2500 ms，26650 再按 L 250 ms。随后开关背包并回图。实际时点取 marks.json。首次朝左避开前方出怪点，整次不许出现活敌。第二次须命中观察到的活敌并有连击。每次进入 75、消耗 66 点蓝、连续 60 个应用帧后恢复待机，才算有效。详见 stats.fire_casts。若版本改变技能逻辑，应另作调查，不能直接把失败算入有效样本。

- `replay.py fire` 与常规计时一样按实测派发和帧时间复算。firstL / repeatL 为按键至动作被观测到，firstFull / repeatFull 为派发至收招的最大帧间隔，landed 为第二次起手至首次伤害或死亡。原始摘要还含两次派发起 1.5 秒的统计、动作帧数、目标、耗蓝和连击。实际调用处理器的时间另用诊断副本核对。
- `performance.py fireShots` 要求两次施放各有局部帧 1、3、5、7、11、18、24、31、37、39、46、54、57 的 PNG。按 skill- 和 strike- 区分。空放时技能会越过左边界。第二次朝右的镜头、怪物、掉落和连击可能不同。即使局部帧一致，也要核对角色位置和现场状态。
- `performance.py kitFire` 用 gear_seed 加上述技能。第一进程在未央宫进入后插入 field 的真实穿脱步骤，检查装备实体、背包、属性、BUFF、灵魂和重开。J 及之后的动作延后 25000 ms，两次 L 计划在 44300、51650 ms，原逻辑下动作各 61 帧。第二进程读同一匿名档，穿戴进关，沿用基础 fire 时间表，仍严格要求各 60 帧。两次进程都须按 fireShots 留图并与各自的状态对齐，以落盘状态和前后经验核对奖励。对 fire_trace 诊断产物也可执行 `performance.py kitFire --build <路径>`，再用 `trace_windows.py fire <报告前缀>` 同查两次进程，换装流程末尾须多一条局部帧 [58,-2,19]，第 59 帧收招。
- 在项目根目录执行 `python -B -X utf8 analysis/回归检查/perf/fire_trace.py`。对输出的独立产物先执行 `performance.py smoke --build <路径>`，再执行 `performance.py fire --build <同一路径>`，最后执行 `python -B -X utf8 analysis/回归检查/perf/trace_windows.py fire <报告前缀>`。核对 L 的按键处理函数、动作 75、两段子技能 1101051 与 1101052，及角色局部第 58 帧的收招。这里的 RoleEntity.handKey 收到的是应用内按键事件。角色状态第一次被采样和 advanceTime 返回是两个不同的观察点。后者仍在 75 时应各有 59 条记录，与同轮的应用帧对齐。在这套角色和技能配置下，起止以原探索逻辑实测为准。诊断产物和截图轮都不能代替无探针性能对照。

### 反复进关

一轮 cross 用同一进程和同一匿名档进 2→3→2。读回重算先执行完整的步骤、退出、保护、帧与版本检查，再按 perf/cycles.py 从原始事件、角色、死亡、写入、内存与观测文件复核。U 必须在该次派发后 1.5 秒内触发动作 72 且扣蓝 19。确认死亡指原观测对象变为死亡且前一帧仍看到它存活，另列相邻帧可见掉血。各圈末 3.5 秒要有至少 10 次进程采样。每次回图按实际回车后 1.5 秒最大帧计，若并列取最早一次。另列该帧内的写入重叠，保留所有帧。

在项目根目录使用 python -B -X utf8 analysis/回归检查/perf/compare.py --baseline <A的哈希前缀> <报告前缀1> <报告前缀2> ...。同样可以对照 reentry、long、endurance 和 soak 的同模式新报告，分别连续 2、10、20、50 圈。后面三种长测每次只启动一个进程，按 A、B 再 B、A 等顺序分开运行，禁止同时启动。每个进程才是一个配对单位。旧采集若没有完整时钟及末圈静置覆盖，不能用于此对照。

### 核对首次操作

在 battle、dense、upgrade、first、firstDense、cast、castDense、rush 和 rushDense 中，当前驱动计划选关后 200 ms 开始观察角色。必须实际记录角色未出现帧、角色出现帧和可控帧。入场报告 arrival 的 before 为之前观察的无角色帧数，appearance、enabled 相对选关，frame 为应用内首次观察到可控标志的帧号。所有数字都来自实际执行记录。早期 81e9aeba 及之前的 battle 和 dense 计划 1700 ms 才启用，缺失出现前记录时只能视作时间上界，不能和新版直接配对。应用帧间隔始终从启动时记录。

用 `python -B -X utf8 $bench first` 或 `python -B -X utf8 $bench firstDense` 核对首次操作。两者只在专用测试壳首个可控采样、该关卡和指定角色上发一次内部按键，保留 inputs.json。firstMove.sent 从选关算至按下，move、shift 从按下算至状态 2、横坐标增加，clickToMove、clickToShift 从选关算起。保留 x0、x1、按住时长与派发后 1.5 秒的应用帧统计。未送达时不补按、不用标志代替响应。常规 battle / dense 仍按固定序列测试两次 U。

rush、rushDense 在首次可控时只派发一次 U。首招会前冲并触发刷怪。cast、castDense 通过先按住 A 约 600 ms 再松开，转向左侧空场。用 inputs.json 核实 A 和首次 U 的按下、释放时点，第二次 U 用固定按键步骤，见 marks.json。turnInput 标出 A 持续时间、位置和松开至首次 U 的等待。casts 中每项的 delay 是派发到首次确认耗蓝和动作 72 的毫秒数，clickToCast 是选关到该动作，转身试验包含真实的左移等待。rush 的 shift、enemy 分别是从 U 按下到 x 首次增加、首个正血量敌人出现，distance 为前 1.5 秒的最大向前位移。不能将两类试验的延时合并。stagger 中的 recovery 是受击期按下 U 到下一次可控标记的时间，不能当成施法延迟。配合 key_trace 查按键实际走到哪个分支。

商城和关内翻页用独立时间表。商城在打开与首切道具后各查 1.5 秒，不少于 15 个间隔，最长分别不得超过 250 和 220 ms，之后每秒翻一页。shelves.json 各项为步骤、读取起点、格子数据、读取用时，格子数据依次是销售条目、商品 ID、图标所属物品 ID、是否可见且位图非空。关内两种容量均按 400 ms 间隔翻页，点击后 200 ms 读取实际页码。上述读取都有观察开销，不与省略检查的场次相减。

## 证据口径

- `sandbox/reports/ZaomengRegression-*.json` 含模式、应用版本、夹具、运行环境、工作进程结果、每轮实际步骤和保护检查。相同编号的 `.log` 记录工作进程输出。按 `runs[].session` 到 `sandbox/造梦西游4/sessions/run-*/` 读取原始文件。不要提交这些文件。
- `frames.json` 为毫秒时间戳和与前次 ENTER_FRAME 的间隔。`marks.json` 按派发时刻记录帧号、计划步骤和累计写入。按间隔右端点归入 `(起点, 终点]`，保存整段慢帧和跨界记录，分段有重合时不能相加。均值 FPS 为 `1000×N/Σdt`，分位数按升序第 `ceil(pN)` 项。零毫秒保留。≥100 已包含在 ≥50 中，频率按每分钟折算。
- `actors.csv` 是变长整数流，用 `stats.actors` 读取。首列时间和帧号，随后为关卡、状态、坐标、生命、蓝量、连击、写入、AIR 内存、敌方槽数及每个槽的观察编号、角色 ID、生命、坐标。相邻连续帧且同一对象才比较扣血。`combat.json` 另记死亡、可控标志、经验和无双变化。`canManipulate` 只代表游戏内标志。菜单、物理键鼠和显示延迟不由此推算。
- `usage.json` 由所启动进程的句柄和创建时间采集。约 200 ms 一行，依次为进程年龄毫秒、内核加用户 CPU 秒、工作集、私有提交、进程峰值工作集、句柄数和全机空闲/内核/用户时间。内存为字节。用步骤时钟对齐，保留误差。从 E60a3 起，另用 elapsedMs 保存每条采样相对监测开始的单调时钟毫秒数。全程两个时钟各自必须严格递增且等长，相对差的极差超过 50 ms 即拒收。旧记录没有 elapsedMs 时仍检查原始进程年龄。不要重排时钟倒退的帧或采样。静置低点取回图关包后的 3.5 秒。缺少静置样本、超出缓冲或帧号不符时作废。
- `saves.json` 记录隔离壳写档的六个时刻及文件长度。相邻差依次覆盖校验、创建写入、读回、旧档校验备份、替换。序列化和离线服务内部耗时不能由此拆出。测试包装器按原次序写盘。没有修改日常保存。

## 诊断副本

在根目录分别运行 `python -B -X utf8 analysis/回归检查/perf/脚本名.py`。`diagnose` 用于进关与逐对比较，`resource_trace` 用于反复重进与存量，`combat_trace` 用于逐阵营、技能、AI、BUFF 和背包观察，`check_frames` 对有提示的动画再绘一次原画，按相邻原图的全图比较核验输出共享关系，并复核被提前否决的位图。它们仅向新建的 `builds/trace-*` 源码副本插桩。按程序输出的路径显式给 `--build`，先冒烟再跑对应场景。`trace.json` 每组五项为标签、起止毫秒、明细、附加计数。`summary.py --detail` 可核对阶段。`check_timelines.py` 只读审计六个无脚本素材及单独限定的 2001 特效，核对版本、时间轴及静帧表。修改素材必须重新审查脚本、嵌套时间轴、原画和回退条件。

### 复核主循环、实际绘制与子动画

以下为单独的诊断实验。在根目录把 `$tools` 设为 `analysis/回归检查/perf`。选择一条对应的构建命令，保留它输出的 SWF 路径。在 performance.py 用同一个 `--build` 参数先 smoke，再按需分别运行 battle、dense 或 upgrade。分析命令中的报告前缀需替换为对应的实际值。诊断样本不能进入干净版本的计时配对。

~~~powershell
python -B -X utf8 "$tools/raster_trace.py"
python -B -X utf8 "$tools/level_trace.py" --loop
python -B -X utf8 "$tools/effect_trace.py"

python -B -X utf8 "$tools/trace_windows.py" raster 位图诊断报告前缀
python -B -X utf8 "$tools/trace_windows.py" loop 经验诊断报告前缀
python -B -X utf8 "$tools/trace_windows.py" effects 子动画诊断报告前缀
~~~

- raster 只看 onLoadC1 范围内且排在其返回记录之前的转换。positions 是总时间轴位置，draws 是实际调用次数，area 是实际绘制的矩形面积之和。bounds 和 dedup 已包含在 raster 时间内。
- loop 用第一次经验增加所在帧及相邻两帧，与每类回调取时间交集。主循环外的毫秒数包含等待和未记录活动。逻辑步、物理、碰撞与死亡处理会嵌套。未执行的阶段显示 null。普通地图在预编译库中，SWBattleMap 是额外的对照。
- effects 针对原始默认服装。仅在诊断副本对两个片段强制走原来完整的绘制路径。通过原始特效图片、直接子实例和当前帧复核连续 ShowFrame 处是否相同。检查素材 SHA-256 和输出矩形。额外观察和绘制耗时不能当作播放器的实际收益，也不能据此给任意角色或装备开启复用。

### 输入与位图工作量

分别用 python -B -X utf8 "$tools/key_trace.py" 与 python -B -X utf8 "$tools/raster_trace.py" 创建独立诊断文件。给 performance.py 指定对应的 --build，每版先跑 smoke。

- 输入诊断用 stagger、dense。把 inputs.json 的按键 85 与 trace.json 的 handKey、roleDown、locked 及实际耗蓝逐条核对。locked 只在原不可控判断提前返回时记一笔。键到达处理器与技能被接受要分开计数。
- 位图诊断用 battle、dense、upgrade、gear、field。按 entry、resource、role、remain 的起止定位资源，同一次 raster 的末项是原时间轴帧数，对应 work 末两项是实际 draw 次数和像素数。bounds、dedup、assetKey 和上述阶段有嵌套，不能把全部耗时相加。像素数为绘制矩形的面积之和，不代表 GPU 时间或显存占用。
- 两种诊断只生成源码副本，不改变检出目录的游戏代码。不要把带 trace 的轮次与无探针版本配成收益对照。

### 怎样确认检查确实执行了

以下命令里的报告号必须替换为本次运行结果。先分别编译并指定对应的诊断 SWF 运行 smoke、battle 和 dense。两个检查器会拒绝诊断缓冲溢出、会话退出异常、像素差异、相邻引用不符或标记覆盖不足。使用同一份匿名夹具及仓库原始素材。

~~~powershell
python -B -X utf8 "$tools/check_frames.py"
# 给 performance.py 指定上一步的实际诊断文件，完成 smoke、battle、dense。
$prefixes = (Read-Host '依次输入 battle、dense 两份报告的前缀') -split '\s+'
python -B -X utf8 "$tools/check_frames.py" --quick --check @prefixes

python -B -X utf8 "$tools/check_frames.py" --fallback
# 再用新生成的回退测试文件运行 smoke、battle、dense。
$prefixes = (Read-Host '输入回退版 battle、dense 两个报告的前缀') -split '\s+'
python -B -X utf8 "$tools/check_frames.py" --fallback --quick --check @prefixes
~~~

六个常规素材在朱雀街合计 36 段、1458 个时间轴位置、853 个可沿用位置，未央宫为 17 段、712 个位置、328 个可沿用位置。另在两关用 2001，检查新建的 effect5_1（516），31 个位置、20 个可沿用。再检查首次默认外观完整生成的 effect5（517），120 个位置、115 个可沿用。对应首次正常合计为 38/1609/988 和 19/863/463。按片段名、长度、静帧位置和实际检查的子节点数校验。相同总数不能掩盖替换或错位。--quick 要求确实发生提前否决并执行完整比较，在这两关应分别出现 562、419 次。回退构建只在测试副本让预期的键不等，两关应分别核实 7、4 次检查，含同一角色素材各一次并且无静帧提示。报告分组检查要求同一构建。

~~~powershell
python -B -X utf8 "$tools/check_frames.py" --stale
# 用上一步产生的独立文件运行 smoke、battle 和 dense。
$prefixes = (Read-Host '输入引用失配版两份报告的前缀') -split '\s+'
python -B -X utf8 "$tools/check_frames.py" --stale --quick --check @prefixes
~~~

--stale 只在角色第 3 帧使本次转换的临时对照引用失效。每个受检角色特效仅可沿用一次，然后停用，实际子对象保持不变。版本不符和引用变化是两种不同的测试。脚本严格匹配改写位置，代码结构变化时应重新审查插桩点。

2001/1V500_1 的源文件 SHA-256 由 check_timelines.py 单独核实，核对符号、外层命令和默认部件第一帧的全部单子节点链。运行时的结构键保留脚本、映射、时间轴、静态形状的标签头和 ID 等内容，省略 JPEG3、Lossless2 及该素材非形变静态形状的具体绘图数据。这个键只作已知本地版本的过滤。它不能识别等长像素替换，不能替代原文件哈希、来源核实和逐帧检查。按相邻帧的实际矩形限制复用，子对象引用、数量、帧号或停止状态异常则从该帧起恢复绘制。条件只传给指定正向生成，不用于攻击框、受击框或换装重画。

### 两条角色生成路径

在仓库根目录沿用上面的 $tools。role_trace.py 的作用是检查已执行的转换与入口条件。它单独构建，和 check_frames.py 的原图检查不能混作同一个构建。

~~~powershell
python -B -X utf8 "$tools/role_trace.py"
# 把生成的 SWF 路径传给 performance.py，用同一诊断版依次执行 smoke、battle、dense、field、gear、equipped、kitFire。
$prefixes = (Read-Host '输入 battle、dense、field、gear、equipped 五个报告前缀') -split '\s+'
$kit = Read-Host '输入 kitFire 前缀'
python -B -X utf8 "$tools/role_trace.py" --check @prefixes --kit $kit
~~~

构建时 --before 只用于同时不含 516 和 517 两项的旧游戏源码副本，回读此前报告也要带 --before。--kit 可省略，仅用于回读。同轮 516 有 105 个直接部件，517 有 15 个。只有 516 已通过的同批资源、默认衣服和武器、同一定义域、draw_man 槽位符合且尚无完整绘制时才允许 517 沿用静帧。同一批只读取一次素材版本。通过 AssetItem、LoaderInfo、类表、类定义四个弱键确认来源，首次构造前清空，任何不符回退。验证默认首次、关内八步局部重画、城镇没有角色转换、重启穿装备的完整绘制。另用正常 check_frames.py 的诊断版跑 kitFire，再用 --quick --check 加该报告编号复算。两次进程应分别为 19/863/463 和 18/743/348，后者仅 516 符合条件。D35 的动作诊断另行执行。

单独用 role_trace.py --missing 编译另一份诊断副本。按以上做法执行 smoke、battle 和 dense，用 role_trace.py --missing --check 后接两关报告前缀，核验 517 的完整对照、缺失四个键中任一个、再次取用和最终实际原绘制 120 次、170284 像素。缺失只在临时标记表内模拟，不修改素材和外观。

### 资源与 GPU 分开观察

- resource_trace.py --buffers 在 --owners 的插桩基础上增加版本检查诊断。用生成物先跑 smoke，再跑 cross。summary.py --detail 列出 keyMemory，先核对每次匹配、输入位置、复制与结构字节。每个事件的明细为 URL、原长、复制长、结束长度、提取长、原位置及结束位置，随后是六组 System.totalMemoryNumber 和 System.freeMemory，分别在读取 loaderInfo.bytes 之前和之后、复制后、提取后、哈希前、哈希后取样。相邻差分累加按 total 和 free 分列，单位字节。inventory 的 born 与 live 中 keyCopy 为临时副本累计创建数和采样时弱键可见数。各次分配不能直接相加当作驻留或泄漏，不能跨构建用插桩时长判断收益。
- `performance.py battleRest` 沿用 battle 到 town 的操作时间。早窗为回图确认前 2250 ms，晚窗为选关后计划 50000 到 53500 ms 的实际派发时点，对应回图键后约 18.4–21.9 秒。原始报告 runs 下每个 cycles 的 early 和顶层内存值分别给出两个窗口的低点。窗口均要求至少 10 条进程采样。每圈 controls、back 分别为原战斗与回图帧统计，compare.py 统一用回图键后 1.5 秒复算 firstReturn 等字段。growthWS 为第五圈减第一圈的晚窗工作集低点，growthPrivate、growthHeap 和 growthHandles 同理。内存输出 MiB，原始 heapKiB 用 KiB。battleMax 与 battleOver100 分别为五圈战斗段的最大间隔和 ≥100 ms 合计。
- `performance.py soak` 单进程约 21 分钟。每轮取从 closed 到 checkpoint 的静置窗。建议按连续每十圈比较 wsMiB、privateMiB、heapKiB 和 handles 的中位，同时复查每圈 whole.over100 和回图帧与写入重叠。测试壳保留帧、操作及死亡记录至进程退出，比较同样长度、相同采样的两组。不按工作集单项判断泄漏。
- `performance.py cycleReload --from-cycle <报告前八位>` 单独验证已完成的 endurance 或 soak 干净计时轮。使用当次同版的构建（若非默认，请加同一 --build 参数）。必须保留 sandbox 中自动生成的匿名档、前一备份和关联记录。请在再次执行 run.py 清理临时目录前完成 cycleReload。会先从原始记录复核长测，再按会话日志定位匿名档，只读核对末次经验、长度和备份。将末档复制到全新随机名，单独重启进城核对经验、灵魂、装备、技能、背包及关卡记录。原始文件保持不动，不接受任意存档路径，不用于配对计时。
- resource_trace.py --owners 在诊断副本记录构造数、弱引用可见数及 Juggler、BUFF、加载器等存量。运行该版本的 endurance 后检查 trace.json 中每个 inventory。弱键可见包含未被自然回收的对象。报告会给出有无持续增加的线索，不能只靠弱键或工作集认定泄漏。
- performance.py gear --tree 单独观察本次 ADL 的线程数和进程树。每秒读取一次 Windows 父子进程关系快照，核对已持有的 ADL 进程句柄、PID 与创建时刻，丢弃跨进程结束的快照。tree.json 的 rows 每行是 ADL 启动后的毫秒、线程数、后代与采样开销毫秒。后代每行是 PID、父 PID、线程数、类型。仅保留本次 ADL 对应的关系，非已知类型只标 other。父 PID 是采样时的关系线索，可能错过短进程或有 PID 重用，不将后代 CPU 计入游戏，不能与 --gpu 同时使用。compare 和 encounters 均拒收附带此观察的轮次。
- performance.py battle --gpu 或 dense --gpu 单独观察 Windows GPU Engine 计数器，需要系统提供可读的 PDH 引擎实例。按本轮 ADL 进程句柄和创建时间定位，每秒采一次，按 PID 过滤，按适配器、引擎分别列值。不启动 ETW。gpu.json 各行为上次及本次采集的进程年龄毫秒、本次采集跨度毫秒、引擎百分比字典。仅统计完整落入窗口的相邻区间。计数缺失、覆盖不足或状态错误则缺测。成功时记录引擎数量，active 只列有非零样本的引擎及各自中位和峰值。该数据不代表显示器呈现。compare.py 拒收这种观察轮。

## 从原始帧复核伤害和慢帧

在仓库根目录运行 `python -B -X utf8 analysis/回归检查/perf/encounters.py 报告前缀1 报告前缀2`。只读同机已有会话。接受无额外观察的 battle、dense、burst、burstLong、contact、upgrade 和 whiff，按顺序每场输出一行 JSON，自动略过升级后的重载段。检查人物帧和应用帧对齐、耗蓝时点、操作窗口、死亡前一帧身份和保护结果。

- `--drops` 仅用于 battle、dense、upgrade。比较两条掉落同步记录、夹具的初始装备和会话内 previous.json 的逐 ID 件数。仅接受已核实的两种装备 200001001、201001001 或空列表，其他物品需单独核查。备份不等于关卡结束后最终保存，仍需重启检查。
- `targets` 按应用帧号和敌人实例去重。敌人仍在列表时的掉血，与对一帧前对象的死亡核对可能同时发生。这是观察到的受损目标次数，不能当作逻辑判定回调数或单个伤害数值。
- `windows` 以操作段内的单目标受损帧、多目标受损帧、角色掉血帧为中心，各取前后 500 ms。按右端点计入整帧，同类重叠窗口取并集，三类之间可以重叠。events 是该类帧数，ms 和 n 是选中间隔的时长之和与条数，quantiles 为 p50/p95/p99/最大，counts 和 perMinute 为 ≥50 和 ≥100 数量、频率。无此类事件返回 null。
- `U` 只看固定两次按键。从实际派发到动作 72 同时掉蓝，缺少记录为 null。around 从生效点前后各取 1.5 秒，targets 为生效后 1.5 秒内受损的不同对象数。时间相邻不证明某个技能造成这些伤害。追击时由脚本动态派发，另查 inputs.json。
- `bursts` 只分析自然无双。用实际帧复核空格按下和释放、蓄满后按下、怒气归零、状态开启、在场存活、回图操作前自然结束及至少 14 秒的持续期。readyToKey 从前一条满怒记录到派发计时，keyToActive 从派发计至首次观测到开启。before、active、after 分别为紧邻开启前、持续中、结束后三个等长的窗口。各列 time 帧统计、targets 去重受损数、hurt 掉血次数和 peak 活敌峰值。超出操作段或不能完整观察时该窗为 null，不能用 0 填补。其他模式输出空数组。
- `slow` 取操作段三个最慢间隔，按间隔开始前最后一步、帧末动作、活敌数、受损目标、连击和写档重叠毫秒定位。主动特效和回调细节需要分开跑诊断构建，不能从动作号猜测。

### 升级与装备属性诊断

`level_trace.py` 在独立副本记录死亡和掉落、加经验、等级变化、角色与装备属性刷新、状态快照、场景 BUFF、HUD 和五种通知。单独构建后，依次测该文件的 smoke、battle、upgrade 和需要的 gear 或 field，使用 `summary.py --detail` 核对。trace.json 内 updateExp 末两项为角色 ID 和等级差，levelNotice 为通知名和当次观察者副本长度。入口时间包含下级调用，不可相加。核实同一帧的 rewards 和写入记录，区分生命变化、经验、实际升级和重载。不要把诊断版当作性能计时轮。

### 核对长帧附近的进程负载

用 python -B -X utf8 "$tools/summary.py" --detail <报告前缀> 回读，每个 ≥100 ms 的完整帧按应用时钟划定起止。核对 PID 和共同时间戳后，找不晚于开始和不早于结束的两条最近采样。fromMs 与 untilMs 是这段外围窗口的应用时钟，wallMs 为其跨度，cpuMs 为期间整个 ADL 进程累计的 CPU 毫秒，多核并行时可超过墙钟。busyPercent 为同区间的整机忙碌百分比，取 100 × (1 − 空闲增量 / (内核增量 + 用户增量))。gapMs 是其中最长的采样间隔，可识别采样器自身的延迟。缺首尾不插值，旧版无共同时间戳不提供此项。不能把外围估计归给某个线程、回调或单帧，不能据此剔除停顿。

### 检查写入与慢帧的交集

运行 python -B -X utf8 "$tools/summary.py" --detail 报告前缀。核对每次保存的六个时间戳、字节数、次数及合计，再列出所有 ≥100 ms 帧内的验证、临时写、读回、旧文件校验和备份、替换五段。每个穿脱或回车操作另输出派发后 1.5 秒的最大间隔、该帧与写入的交集，末项为整个 1.5 秒窗口内的保存分段。三者不能相加。最大间隔按帧结束点归窗，写入交集按端点裁切。

### 回图和离线响应

执行 `python -B -X utf8 "$tools/return_trace.py"` 只在新建的诊断副本计时。用该副本先冒烟，再运行 first、firstDense、battle、dense 或 cross，检查 trace.json。在 marks.json 找到 keyUp 13 的实发时刻和已记录间隔数 i。frames.json 以 0 为首下标时，第 i、i+1 项为下一次、下两次应用帧。取每条时间范围和 saves.json 中 [首戳, 末戳] 的交集。

town.command 包含关卡清理、移除战斗和城镇通知。destroy 与 unload 记录素材键和同步调用。receiver 为 nfGoToTown 各订阅者，notice 为整个通知。service.local、service.callback、service.save 依次观察本地请求、响应处理和 LocalHold.saveDataAll 总调用，末项可包含测试壳文件写入。使用此诊断版运行 gear、field、upgrade 或 items 时，也可用 summary.py --detail 把每次写入按完整区间归入对应请求阶段。只统计观察起点以后的调用和保存，跨界或同时落入多个调用的写入保持未归属。部分请求在 service.local 内已经包含一次写入，回调后的 service.save 内还可能再写入。仅凭次数和长度不能判定内容相同。观察点并非互斥，不可把嵌套时间相加。计时边界外的剩余间隔不能直接归为 GC、GPU 或硬盘。
