# TH2L — 0.5《GLACIER OF BLOOD》Windows x64 移植 + 源码重建

目标：把 TH2L（Friday Night Funkin' 模组，0.5 GLACIER OF BLOOD）的 **Windows x64 移植件**的程序部分，与官方发行包做到逐项一致。

对齐全表 **368 项**：`FreakEngine.exe`、`libvlc.dll`、`libvlccore.dll`、`plugins/**/*.dll`（355）、`lime.ndll`、`manifest/{default.json,libvlc.json}`。

口径（已定）：**内容一致即可**（文件名 + 字节数 + PE 结构：节表 / 导出表 / 导入表 / 资源表 RT_ICON·RT_GROUP_ICON·RT_VERSION），接受**补零对齐字节数**；签名（Authenticode PKCS#7）不参与比对，比较时去掉。不追求逐字节——hxcpp 产物原理上不可达。

## 两条线

**A. VLC 相关 361 项：自编重建 + 确定性构建对齐**（GitHub Actions，两阶段）

| 组件 | 官方判据 | 我们的钉法 |
|---|---|---|
| 355 个插件 | `.comment` = GCC 6.4.0 + ld 2.27 | VideoLAN win64 镜像（一致） |
| `libvlc.dll` / `libvlccore.dll` / 插件 | VLC 3.0.21 源码自编 | `build_vlc.sh`：阶段 A 编 contrib（镜像 `20200514184748`），阶段 B 编 VLC（镜像 `20190408162422`，VS2019 侧） |
| `FreakEngine.exe` | 链接器 14.29（VS2019 16.11） | `build-pc` 钉 toolset 14.29 |
| `lime.ndll` | 链接器 14.44（VS2022 17.14） | `build-lime` 钉 toolset 14.44 |
| `manifest/libvlc.json` | 25,125 B | `tools/gen_vlc_manifest.py` 生成 |

workflow：`build-vlc-source`（id 470952639，入口 `two_stage=true`）、`build-pc`（470293097）、`build-lime`（471419318）、`probe-lime`（471386602）。

**B. `FreakEngine.exe` → Haxe 源码重建（反编译线）**

从官方 exe 的字符串/成员表/反汇编取证，重建作者自有 Haxe 源码（hxcpp 产物无法逐字节复现，故走「源码级重建 + 成员集合对齐」）。

| 指标 | 数值 |
|---|---|
| 重建文件 | 989 个 .hx，Haxe 4.3.6 解析 **989/989 通过** |
| 恢复的类 | 900（去重） |
| 恢复的方法名 | 9,332 |
| 真实方法体 | **7,767（83.2%）** |
| TODO 占位 | 1,565（其中 996 带语义参考注释） |
| 全库方法体索引 | 5,245 个 .hx → 18,468 个（类,方法）→ 方法体 |

剩余 TODO 全是作者自研（公开库无等价物），集中在 `EventEditorState` 115 / `EditorGrid` 46 / `ChartEditorState` 45 / `PlayStateBase` 45 / `ChartEditorAPI` 41 / `llua.Convert` 41 / `GridNoteObject` 37 / `PlayState` 36 / `Video` 29 / `FunkinLua` 24。

**已打通**（不再是猜测）：`.rdata/.data` 里那 4,007 个「连续指向 `.text` 的指针数组」是 **MSVC C++ 虚表**，前面的 8 字节是 RTTI 的 Complete Object Locator，首 dword=1，COL+12 指向类型描述符，能直接解出 mangled 类名（第一条就是 `.?AVObject@hx@@` → `hx::Object`）。

由此得到的证据链：

| 环节 | 结果 |
|---|---|
| 虚表 → 类名 | 1,624 个虚表 → **1,619 个官方类名** |
| `_hx_isInstanceOf` 的 `cmp edx,imm` 序列 → 类型号 | **1,203 个类型号 → 类名**；`anc(c) ⊇ anc(p)∪{p}` 推出 **124 条父类边**（已写入源码 86 条） |
| `__SetField`/`__FindChild` 结构：`movabs` 名字内联比较 → `lea r9,[rip+函数]` → `lea rdx,[rip+名字]` → `call CreateMemberFunction` | **12,970 条「类 · 成员 · 函数地址」**，覆盖 823 个类 |
| **StackFrame 静态表**：函数序言 `lea rax,[rip+记录]` + `mov eax,[rip+行号]`，记录 40 字节 = `{类全名, 方法名, 完整名, .hx 文件, 行号}` | **17,543 个函数拿到官方「类.方法 + 文件 + 行号」**，覆盖 1,495 个类 |
| 与 1,568 个 TODO 方法对名 | **1,523 个（97.1%）拿到官方函数地址**，已出 1,523 份带符号反汇编 + 1,523 份方法推演卡 |
| 作者自有类方法级覆盖（剔除 flixel/openfl/lime/haxe 与 `_Impl_` 生成类） | 官方 3,176，命中 2,753（**86.7%**），缺 423（集中在 `DiscordPresence`、`Main`、`hscriptBase.Tools`、`__ASSET__*` 生成类） |

类覆盖：官方作者自有类 798 个，我们已有 797（99.9%）。反编译解析 **990 / 990 通过**。

## 对齐全表现状（368 项）

| 指标 | 现状 |
|---|---|
| 文件名 + 字节数一致 | **366 / 368** |
| 仍差字节数 | 2：`plugins/video_filter/libpostproc_plugin.dll`（411,310 vs 152,968）、`plugins/codec/libavcodec_plugin.dll`（17,273,855 vs 17,273,224） |
| 插件导出表 / 资源表 / 节名序列 | 354 / 354 一致 |
| 插件导入表 | 0 / 354 一致（差 `__dllonexit`/`_onexit`/`__mb_cur_max`/`GetModuleHandleW`/`malloc`） |
| 仅官方有的插件 | 1（`access/libaccess_wasapi_plugin.dll`） |
| 仅我们有的插件 | 5（`libdirectsound_plugin`、`libwaveout_plugin`、`text_renderer/libfreetype_plugin`、`libsapi_plugin`、`libtdummy_plugin`） |
| 去签名后逐字节一致 | 0 / 354（长度相同 171 / 354） |

## 约束（硬规则）

1. 官方**程序二进制**不得进入产物、源码树或 CI 构建输入；资源文件（assets、exe 内嵌图标、embed 素材）允许用官方。
2. 不许用构建缓存或中间产物糊弄比对。
3. 单次构建失败必须读日志定位到根因再改，不在同一处反复重试。
4. commit message 带 `[skip ci]`，构建通过 `workflow_dispatch` 显式触发。

## 参照物（构建机上的官方基线）

```
official_exe/FreakEngine.exe            34,852,864 B（无签名）
official_pc/{lime.ndll,libvlc.dll,libvlccore.dll}
pcofficial/plugins/                     355 个 dll
offman/manifest/{default.json,libvlc.json}   163,275 B / 25,125 B
refs/pc05_nonasset.txt                  368 行（名字 + 字节数）
refs/lime_exports_official.txt          4,651 条导出名
o05assets/                              1,832 个资产文件
oembed/                                 17 个 embed 文件 + thwl-mobile (2).txt
```

## 仓库目录

```
.github/workflows/   build-vlc.yml、build-pc.yml、build-lime.yml 等
tools/               构建与比对脚本（build_vlc.sh、gen_vlc_manifest.py、verify_* 等）
refs/                官方基线清单（名字/字节数/导出名）
res/                 version.rc、app.ico（资源挂载点）
src/                 重建与重写源码
psych/               作为底座的 psych 1.0.4 代码
assets/ data/        运行期资源
```

---

# 附：核心链路重写（PlayState / FreakConductor / FreakCamera / ChartLoader）

> 以下是早期的核心链路重写说明，保留作为子系统文档。

从 0.6（网页版 wasm）反编译伪码 + 真实谱面数据反推语义，把引擎最核心的四个系统用 Haxe 重写成**能编译、能用真实数据跑通**的实现。

工程自带验证：`./run.sh`（或 `haxe tests.hxml`）用 0.6 原包里的 `bf-erazor.json` 和 0.5 官方包里的旧格式谱面 `legacy-bf-darken.json` 跑 110 项断言，全部通过。

## 目录

```
src/freak/chart/     SongChart / NoteData / EventData / TimeChangeData / StrumlineData / MetaData
                     ChartLoader —— 0.6 "freak-engine" 格式 + 0.5 旧格式（Psych/Codename 系）导入
src/freak/audio/     FreakConductor —— bpm/crochet/step、变速积分、拍号、判定窗口
src/freak/play/      NoteScroller —— 滚动几何（0.45×speed 位移）
                     Session      —— 演奏内核：判定、连击、计分、可视区裁剪
                     EventRunner  —— 谱面事件：camBop/coolBop/cameraZoom/cameraFocus/cameraMode/拍号
src/freak/camera/    CameraRig    —— follow/unfollow/scroll/freeze/thaw/zoomTo + ease 曲线
flixel-adapter/      PlayState.hx —— 接 HaxeFlixel 的接线示例（不在默认 classpath，未编译验证）
data/                真实谱面样本（0.6 与 0.5 各一份）
tests/Verify.hx      断言集
tests.hxml / run.sh  跑测试
```

## 哪些是"事实"，哪些是"重写"

| 项 | 依据 |
|---|---|
| 谱面字段 `format/song/bpm/speed/meta/timeChanges/strumlines/events/notes` | 0.6 原包 json 实测 |
| `notes` 语义 `{t:ms, d:方向, p:轨线, l:长条ms}` | 276 个音符统计得出（d 0–3、p 0–1、31 个带 l） |
| `events` 语义 `{t, name, k, v1?, p?}`，camBop 293 次、coolBop 41 次、cameraZoom 19 次… | 439 条事件统计 |
| `cameraZoom` 参数 `{zoom, ease, time}`、`cameraFocus` 参数 `{point, ease, time}`、`Time Signature Change` 参数 `{numerator, denominator}` | 事件样本实测 |
| Lua API 面（camera:freeze/thaw/follow/scroll/zoom…） | 0.6 wasm 常量区（symbols/lua_api.txt） |
| `crochet = 60000/bpm`、变速点之间按各自 bpm 积分 | 反推验证：bf-erazor 首音符 t=12467.5325、bpm=154 → beat 恰好 32.0 |
| 判定窗口 45/90/135/160 ms | FNF 系惯例（引擎里没有可直接读出的常量） |
| 位移公式 0.45×speed | FNF 系惯例，0.6 的精确系数未从二进制还原 |
| `Session`/`EventRunner` 的具体写法 | **重写**，不是原码；行为对齐谱面与 API 语义 |

## 验证结果（`./run.sh` 实跑）

```
== 1. 0.6 谱面读取 ==   10 项全通过（276 音符 / 439 事件 / 3 段变速 / 31 长条）
== 2. 节拍换算 ==        5 项：首音符 beat=32.0000、变速点拍号连续、拍号⇄时间往返一致
== 3. 全 autoplay ==     5 项：276 全 sick、0 miss、acc 100%、maxCombo 276、score 96600
== 4. 完全不按 ==        2 项：276 全 miss、acc 0
== 5. 可视区剔除 ==      1 项：同一时刻只留 3 个可见音符
== 6. 0.5 旧格式导入 ==  4 项：434 音符、时间非负且升序、两轨线
== 7. 摄像机 ==          4 项：跟随收敛、冻结不跟手、解冻恢复、缩放收敛
== 8. 谱面事件 ==        5 项：439/439 走完、末次 zoom=1.2、7/8 段 step=crochet/2、末段恢复 1/4
全部通过 ✅
```


## 界面（0.6 为主 + 0.5 补齐）

逐屏核对两版**真实语言表**的结果（0.6 en.lang 261 键；0.5 六个 CSV 188 键）：

| 屏 | 0.6 | 0.5 | 合并后采用 |
|---|---|---|---|
| 主菜单 | 底栏 5 项 + 顶栏 5 键 + ACT 行 + 曲目卡 + 右侧主题竖排 | 底栏型（Shop/Wishes/Modules/**Novel/Workday**） | 0.6 布局 + 0.5 两项 → 底栏 7 项 |
| ACT 章节 | 5 章（act1/act2/blood1/blood2/cloud1） | 2 章 | 0.6（前两章 0.5 文案兜底） |
| 难度 | **一条难度文案都没有** | 3 档 + 3 段说明 | 0.5 整套 |
| 暂停 | 7 项，含 **Co-op / Netplay** | 零散键 | 0.6 |
| 选项 | **完整：5 分类 71 键**（Quality 四档、Offset、13 个按键） | 5 分类 43 键 | 0.6 打底；0.5 独有的 手柄震动 / 低血量流血 / Grunt Sounds 补进对应页 |
| 曲目选择 | `assets/charts` 12 首 + pickSong/buySong | 3 首歌名 | 0.6 |
| 每日委托 | **8 种改版规则**（switch/noheal/fragile/weak/speedup/entity/blind/fightless）+ 描述 | 6 种挑战名 | 0.6 + 0.5 的 只唱/只打/不受伤 = 11 条 |
| 抽卡 Wishes | **5 个库存页** + 保底计数 | 一个 GACHA 目录 | 0.6 |
| 成就 Awards | **17 条成就**（全带描述）+ 成就商店（3 类 / 8 头像 / 5 背景） | 无 | 0.6 |
| 联机 Netplay | **20 键大厅**（房间/昵称/服务器/角色/准备） | 无 | 0.6 |
| 结算 | 7 项统计 + rank | results 素材 | 0.6 |
| 商店 Shop | 只有 `main.shop` 一个入口键 | **57 键：10 件道具 + 说明 + 4 类型 + 店主台词** | 0.5 整套 |
| 说明书 | 无 | **6 章长文** | 0.5 |
| 模块 / 致谢 | modules 只有底板；无 credits 文案 | 有素材无文案 | 空壳，按 0.6 保持 |
| Novel / Workday | 无 | 只有名字，两版都没素材目录 | 仅入口 |

代码：

```
src/freak/ui/Lang.hx          双表解析：0.6 键优先，缺则落 0.5 键（v05.*）
src/freak/ui/MenuTable.hx     36 个界面：主菜单/ACT/难度/暂停/选项 4 页/委托/抽卡 5 库存页/
                              成就 + 成就商店/联机/结算/商店/说明书 6 章/曲目选择/竞技场/奖励/空壳
src/freak/ui/MenuModel.hx     分区光标、纵横移动、确认、返回、历史栈、难度与主题
src/freak/ui/MenuLayout.hx    0.6 实机布局矩形与槽位
src/freak/ui/AssetResolver.hx 素材优先级：0.6 优先，0.5 兜底
data/lang.json                261 个 0.6 键 + 188 个 0.5 键合并表
data/assets-map.json          121 个同名文件 + 596 个仅 0.6 + 644 个仅 0.5
```

素材统计：

| 情况 | 数量 | 用法 |
|---|---|---|
| 两版同名 | 121 | 用 0.6 的图，0.5 的留作回退 |
| 仅 0.6 | 596 | 直接用 0.6 |
| 仅 0.5 | 644 | 只能用 0.5（如 `game_interface/ui/atk_0.png`） |

### 主菜单真实布局（照 0.6 联机版实机截图逐块量取）

参考帧 **844×390**（0.6 网页版在 844×390 窗口下的实机截图，`refs/menu-0.6-844x390.png`）。
主菜单**不是网格**，是五个区：

| 区 | 参考帧矩形 | 内容 | 来源 |
|---|---|---|---|
| 顶栏 topBar | x48 y10 w760 h26 | 5 个功能键（设置/帮助/订单/联机/赞助）+ 中部 GAME PROGRESS + 右侧金币/CD/蓝钻 | 0.6（设置、帮助的整页只有 0.5 有） |
| 主面板 panel | x72 y30 w698 h338 | 圆角面板；左侧立绘 mei；背景 day/cloud/blood 三套 | 0.6 |
| 立绘 character | x100 y58 w342 h300 | `mei/mei.png` | 0.6 |
| ACT 行 act | x505 y143 w240 h28 | `act.png` 胶囊 + `switch.png` 圆形切换键 + 章节名 | 0.6 |
| 曲目卡列 cards | x480 y172 w268 h190 | 3 张卡纵向：解锁卡 `song/erazor.png`，未解锁 `song/locked.png` | 0.6 |
| 右侧竖排 rail | x726 y134 w36 h170 | `variant.png` 竖条 + `var_blood / var_sun / var_cloud` 三主题 | 0.6 |
| 底部导航 navBar | x60 y350 w700 h36 | 图标+胶囊横排，从时钟右侧等分 | 0.6 五项 + 0.5 两项 |
| 时钟 clockBox | x66 y352 w86 h32 | `timer.png` | 0.6 |

底部导航顺序（7 项）：**Shop · Wishes · Modules · Novel · Workday · Arena · Awards**
—— Shop/Wishes/Modules/Arena/Awards 来自 0.6（`menu_ico_*.png`）；Novel / Workday 只有 0.5 有，
用 0.5 原图标 `snovel.png` / `swork.png`，操作也照 0.5。

代码：`src/freak/ui/MenuLayout.hx`（矩形与槽位计算、命中测试、参考帧→实际画面换算）。
`flixel-adapter/MainMenuState.hx` 按这套分区接线（未编译验证）。

示意图：`refs/merged-menu.png`（真实截图为底，只把底部导航重排成 7 项）、`refs/layout-annotated.png`（分区标注）。

验证（第 9、9a、9b、10 组断言，共 110 项）：
```
导航 7 项且顺序正确、ACT 行文案 = Save our Haven、顶栏 5 键、竖排 3 主题、曲目卡 3 张、
锁定卡不可确认、纵向换区 cards→act→top→nav、命中测试 nav/cards/rail/top、
导航 7 槽等分不重叠不压时钟、卡片纵向不越界、参考帧等比换算
选项 5 分类（0.6）+ General 12 / Visuals 11 / Sound 7 / Controls 13 项；
委托 14 项含 11 条挑战；抽卡 6；成就 19 含 17 条描述；成就商店 16；联机 13；结算 9；商店 10；说明书 6；
所有 goto 入口都有落地屏（0 悬空）；界面总数 36；bar.png 取 0.6 且有 0.5 回退；atk_0.png 仅 0.5
```

## 还缺什么（要变成完整可玩引擎）

1. **渲染层**：`flixel-adapter/PlayState.hx` 只是接线示例，角色动画、舞台、UI 都还没接；
2. **音频**：Conductor 目前吃外部传入的音频位置，真实引擎里要接 `FlxG.sound.music.time` 并做漂移校正（0.6 的 `backend/audio/` 里应该有，但函数体没还原出来）；
3. **长条判定**：只做了头判，尾判/按住状态没写；
4. **其他系统**：事件图（eventLanes）、角色加载、皮肤、编辑器都不在本工程内。
