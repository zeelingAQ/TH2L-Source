# TH2L 0.5 · Lua 源码复原

结论：0.5 的界面与战斗逻辑确实全部用 Lua 写，并且**源码明文被烘进 FreakEngine.exe**，可以直接切出来。

- 来源：`th2l_0_5_glacier_of_blood_update.zip` → `FreakEngine.exe`（34,852,864 字节）
- 结果：59 段脚本文本（去重后，个别长脚本可能被切成相邻两段）、1,265,864 字节，见 `INDEX.md`
- 坐标基准：脚本按 **1280×720** 设计分辨率书写，例如
  - 主菜单 `makeLuaSprite('shop', 'luaver/buttom0', 32, 633)`
  - 商店格子 `makeAnimatedLuaSprite('slot1', 'item', 35, 410)`
  - 商店价格文本 `makeLuaText('price', '', 0, 1082, 551)`
- 数据表也在这里（可直接用于合并）：
  - 商店道具：cookie/cake/ice/juice/chili/mint/energy/mic/poison/shield，类型 `{2,2,2,2,5,5,5,3,3,4}`
  - 竞技场卡牌：`cardsA = {'heal','hit','switch','shield','glory','sleep'}`，价格 `{40,75,75,50,140,20}`
- 限制：只覆盖 Lua 层；引擎（hxcpp/Haxe）与 ndll 不在其中。
