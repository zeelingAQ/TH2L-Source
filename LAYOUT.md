# 主菜单布局（照 0.6 联机版实机截图量取）

参考帧 **844×390**：`refs/menu-0.6-844x390.png`（0.6 网页版在 844×390 窗口下的真实运行截图）。
下面所有矩形都是在这张截图上一块块量出来的像素值，写在 `src/freak/ui/MenuLayout.hx` 里，渲染时按画面宽高等比放大。

**不是网格。** 主菜单是五个区：

| 区 | 参考帧矩形 (x y w h) | 内容 | 来源 |
|---|---|---|---|
| `topBar` | 48 10 760 26 | 5 个功能键（设置/帮助/订单/联机/赞助）+ 中部 GAME PROGRESS + 右侧金币/CD/蓝钻 | 0.6 |
| `panel` | 72 30 698 338 | 圆角主面板，背景 day / cloud / blood 三套 | 0.6 |
| `character` | 100 58 342 300 | 左侧立绘 `mei/mei.png`（1986×767） | 0.6 |
| `act` | 505 143 240 28 | `act.png` 胶囊 + `switch.png` 圆形切换键 + 章节名 | 0.6 |
| `cards` | 480 172 268 190 | 3 张卡纵向：解锁 `song/erazor.png`(621×161)，未解锁 `song/locked.png`(616×161) | 0.6 |
| `rail` | 726 134 36 170 | `variant.png`(87×383) 竖条 + `var_blood` / `var_sun` / `var_cloud`(78×78) | 0.6 |
| `navBar` | 60 350 700 36 | 图标+胶囊横排，从时钟右边等分；底衬 `bar.png`(1920×150) | 0.6 五项 + 0.5 两项 |
| `clockBox` | 66 352 86 32 | `timer.png`(117×45) + 时间文字 | 0.6 |

## 底部导航 7 项

`Shop · Wishes · Modules · Novel · Workday · Arena · Awards`

- 0.6 有的五项：`menu_ico_shop / wishes / mod / arena / awards.png`（99×99 字形，画在浅灰圆角牌 `buttom.png` 上，逆时针 8°）
- 0.5 才有的两项：`snovel.png` / `swork.png`（101×101，0.5 原图标原样用，操作也照 0.5）
- 胶囊底：`but_menu.png`(200×69) 九切片拉伸；文字用 `speeday.ttf`

Options / Help 不占底栏：0.6 本来就放在顶栏图标（`ico_set.png` / `ico_help.png`），点开落到 0.5 的整页选项（`v05.options.*`，5 分类 28 项）与说明书（`v05.manual.*`）。

## 示意图怎么来的

`refs/merged-menu.png`：以真实截图 ×2 为底（面板/立绘/ACT/卡片/竖排全在原始像素位置），
只把底部 `bar.png` 那一条重画成 7 项等分；素材全部取自两版原包，没有手绘。

`refs/layout-annotated.png`：同一张图加分区标注与图例。

## 代码

- `src/freak/ui/MenuLayout.hx` —— 上表矩形、`navSlot/cardSlot/railSlot/topSlot` 槽位、`hitZone` 命中测试、`scaleX/scaleY` 换算
- `src/freak/ui/MenuModel.hx` —— 分区光标（nav / cards / rail / act / top），纵向换区、曲目卡→竖排
- `src/freak/ui/MenuTable.hx` —— `main()` 按区分组：`items`=底栏、`act`、`top`、`rail`、`cards`
- `flixel-adapter/MainMenuState.hx` —— 按这套坐标接线（不在 classpath，未编译验证）

验证在 `tests/Verify.hx` 第 9 / 9b 组：导航 7 项顺序、槽位等分不重叠不压时钟、纵向顺序 顶栏<ACT<曲目卡<导航、立绘在左卡片在右、命中测试、参考帧换算。
