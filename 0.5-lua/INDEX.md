# 0.5 FreakEngine.exe 内嵌 Lua 复原索引

- 唯一脚本 **59** 个，合计 **1,265,864** 字节；重复块在“文件”列标 `=`。
- 抽取方式：PE 文本段连续可打印区（≥2 KB，含 UTF-8 续字节合并），**未反编译、未改语法**，块边界可能截断半行。
- 归类按内容关键词猜测，仅供定位，不代表官方文件名。

| 原块 | 字节 | 归类 | 文件 | 开头 |
|---|---:|---|---|---|
| block_73_26142440.lua | 3729 | GLSL(shader) | `script_01.lua` | `
		varying float openfl_Alphav;
		varying ve` |
| block_66_30906132.lua | 4928 | 谱面/舞台脚本 | `script_02.lua` | `local pattern = 0
function onCreate() setVar` |
| block_65_30911540.lua | 48205 | 对话/剧情 | `script_03.lua` | `card = 0
selection = 0
gScale = 0.675
userCh` |
| block_64_30961956.lua | 24384 | 对话/剧情 | `script_04.lua` | `gs = 0.667
isPaused = false
isClosing = fals` |
| block_63_31048132.lua | 4578 | 谱面/舞台脚本 | `script_05.lua` | `stats = {
    name = getDataFromSave('TH2L',` |
| block_62_31070228.lua | 25975 | 对话/剧情 | `script_06.lua` | `initSaveData('TH2L')

quit = 'empty'
item = ` |
| block_61_31096852.lua | 5483 | 谱面/舞台脚本 | `script_07.lua` | `function onCreate()

    dir = 'backgrounds/` |
| block_60_31102644.lua | 2584 | 谱面/舞台脚本 | `script_08.lua` | `function onCreatePost()
	makeLuaSprite('focu` |
| block_59_31109428.lua | 12758 | 对话/剧情 | `script_09.lua` | `gs = 0.667
canSpace = false
started = false
` |
| block_58_31123396.lua | 11743 | 谱面/舞台脚本 | `script_10.lua` | `gs = .667

function onCreatePost()

	alpha =` |
| block_57_31135700.lua | 7320 | 谱面/舞台脚本 | `script_11.lua` | ` local fighter = {
    name = 'seiko',
    d` |
| block_56_31143636.lua | 77973 | 竞技场·战斗 | `script_12.lua` | `initSaveData('TH2L')

if songName == 'Empty'` |
| block_55_31223908.lua | 18459 | 说明书 Lessons | `script_13.lua` | `gs = 0.667
isPaused = false
isClosing = fals` |
| block_53_31245188.lua | 5862 | 谱面/舞台脚本 | `script_14.lua` | `function onCreate()
    setProperty('ultraDi` |
| block_52_31251220.lua | 107197 | 许愿 | `script_15.lua` | `function onEndSong() return Function_Stop en` |
| block_51_31361124.lua | 2286 | 谱面/舞台脚本 | `script_16.lua` | `closing = false

function onCreate()
	makeLu` |
| block_50_31363508.lua | 7213 | 商店(带格子) | `script_17.lua` | `function onGameOver() return Function_Stop e` |
| block_49_31371844.lua | 4827 | 谱面/舞台脚本 | `script_18.lua` | `function onCreate()

yp = 120
scale = 1.2

m` |
| block_48_31377028.lua | 2222 | 谱面/舞台脚本 | `script_19.lua` | `function onCreate()
	makeAnimatedLuaSprite('` |
| block_47_31379348.lua | 13489 | 商店(带格子) | `script_20.lua` | `function onEndSong() return Function_Stop en` |
| block_46_31393316.lua | 5265 | 谱面/舞台脚本 | `script_21.lua` | `function onCreate()

yp = 120
scale = 1.2

m` |
| block_44_31401508.lua | 6801 | 商店(带格子) | `script_22.lua` | `gs = .667
alpha = .4

cfg = {
	basic   = {94` |
| block_42_31451524.lua | 5983 | 谱面/舞台脚本 | `script_23.lua` | `started = false

function onCreate()

    st` |
| block_41_31457716.lua | 4558 | 谱面/舞台脚本 | `script_24.lua` | `initSaveData('TH2L')

if songName == 'Empty'` |
| block_40_31463540.lua | 108996 | 对话/剧情 | `script_25.lua` | `quit = 'empty'
song = 0
menu = 0
gamepad = f` |
| block_39_31575716.lua | 21537 | 许愿 | `script_26.lua` | `local fighter = {
    name = 'mei',
    dead` |
| block_38_31597924.lua | 31242 | 谱面/舞台脚本 | `script_27.lua` | `local enemies = {
	dummy = {
		hp = 9999999,` |
| block_37_31630372.lua | 16584 | 对话/剧情 | `script_28.lua` | `function onCreate()
	dialog = getSortedCSV('` |
| block_35_31649236.lua | 81733 | 对话/剧情 | `script_29.lua` | `function onEndSong() return Function_Stop en` |
| block_34_31732772.lua | 6640 | 制作名单 | `script_30.lua` | `local lastY = 680 -- so I can use it to make` |
| block_33_31739620.lua | 3043 | 谱面/舞台脚本 | `script_31.lua` | `function onCreatePost()
	makeBlood('image', ` |
| block_32_31743604.lua | 51179 | 商店(带格子) | `script_32.lua` | `quit = 'empty'
item = 0
itemH = ''
menu = 0
` |
| block_31_31796388.lua | 55183 | 竞技场·卡牌 | `script_33.lua` | `arenaTime = 100*1000
state = 'round'
killed ` |
| block_30_31853300.lua | 4023 | 谱面/舞台脚本 | `script_34.lua` | `function onCreate()

    yp = 120
    scale ` |
| block_29_31857860.lua | 49909 | 菜单·选项(0.5.0) | `script_35.lua` | `local inputsel = 0
local gs = .667
local gam` |
| block_28_31909220.lua | 3654 | 谱面/舞台脚本 | `script_36.lua` | `function onCreate()
	sprite()

	-- first spa` |
| block_27_31913028.lua | 38634 | 商店(带格子) | `script_37.lua` | `tord = 0

pos = {
    y = 40, y2 = 606, y1 =` |
| block_26_31952900.lua | 29502 | 商店 | `script_38.lua` | `menuid = 0
txtorder = 0
gs = 0.667
sel = 0

` |
| block_25_31983300.lua | 6282 | 谱面/舞台脚本 | `script_39.lua` | `function onCreate()

yp = 120
scale = 1.2
na` |
| block_23_31991844.lua | 58393 | 谱面/舞台脚本 | `script_40.lua` | `function onCountdownStarted() -- note rgb
	f` |
| block_22_32053108.lua | 2618 | 其他 | `script_41.lua` | `local dark = true

function onEvent(n, v1, v` |
| block_21_32080004.lua | 36284 | 许愿 | `script_42.lua` | `function onEndSong() return Function_Stop en` |
| block_20_32117252.lua | 6345 | 其他 | `script_43.lua` | `removeItems = {}
used = {}

function useItem` |
| block_18_32125364.lua | 13759 | 谱面/舞台脚本 | `script_44.lua` | `local fighter = {
    name = 'miku',
    dea` |
| block_17_32151348.lua | 10618 | 谱面/舞台脚本 | `script_45.lua` | `

pos = {
    ['pause'] = {1177, 40, .667},
` |
| block_16_32196276.lua | 10411 | 谱面/舞台脚本 | `script_46.lua` | `function onCreate()

    dir = 'backgrounds/` |
| block_15_32207076.lua | 28175 | 对话/剧情 | `script_47.lua` | `local color = {
	draw = 'bf5f00',
	crushing ` |
| block_14_32236116.lua | 2515 | 谱面/舞台脚本 | `script_48.lua` | `function onCreate()

yp = 240
xp = 80
scale ` |
| block_13_32238740.lua | 2145 | 对话/剧情 | `script_49.lua` | `function onCreate()
	dialogTable = getSorted` |
| block_12_32240980.lua | 16584 | 对话/剧情 | `= script_28.lua` | `function onCreate()
	dialog = getSortedCSV('` |
| block_11_32259140.lua | 12588 | 谱面/舞台脚本 | `script_50.lua` | `function onCreate()

    yp = 120
    scale ` |
| block_10_32331060.lua | 21524 | 谱面/舞台脚本 | `script_51.lua` | `counter = {}
timers = {
    ['ES'] = {
     ` |
| block_09_32382740.lua | 4519 | 谱面/舞台脚本 | `script_52.lua` | `local total_ticks = 15
local cur_tick = 10

` |
| block_08_32387428.lua | 5021 | 谱面/舞台脚本 | `script_53.lua` | `function onCreate()

yp = 120
scale = 1.2

m` |
| block_07_32392612.lua | 32743 | 制作名单 | `script_54.lua` | `function onEndSong() return Function_Stop en` |
| block_06_32427204.lua | 34163 | 许愿 | `script_55.lua` | `cam = {660, 840, 1100}
ded = 0


function on` |
| block_05_32462916.lua | 4670 | 谱面/舞台脚本 | `script_56.lua` | `local x = {640, 1060}
local y = 475
local ta` |
| block_04_32467764.lua | 39042 | 许愿 | `script_57.lua` | `gs = .667
tord = 0
sel = 0

menu = 0
songPri` |
| block_02_32509108.lua | 3194 | 谱面/舞台脚本 | `script_58.lua` | `pos = {
    x = 1200, y1 = 580, y2 = 630,
}
` |
| block_00_32522388.lua | 15154 | 制作名单 | `script_59.lua` | `function onSongStart()
    playMusic('extern` |
