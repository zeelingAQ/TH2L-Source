quit = 'empty'
song = 0
menu = 0
gamepad = false
conditions = 1
requiredSong = ''
requiredRank = 0
requiredAct = 0
price = 0
requiredChar = ''
requiredActRank = 0
badPoints = 0
nextSong = 'darken'

accent = 'FFEA76'
accent2 = 0xFFFFFF

ArewardNum = 0
ArewardNumEnd = 1

load = ''
canLoad = false

popup = ''
page = 1
totalpages = 1
section = 0

input = 0
accept = false

canSelect = true
menuPos = 0



particleNum = 0
particleDie = 0

dialogTable = {}

function onEndSong()
    return Function_Stop
end

    
function onPause()
    return Function_Stop
end
    
function onGameOver()
    return Function_Stop
end


function onCreate()

luaDebugMode = true

runTimer('canLoad', 1)
initSaveData('TH2L')
dialogTable = getSortedCSV('dialogs/main.csv', getDataFromSave('TH2L', 'language'))

language = getDataFromSave('TH2L', 'language')

theme = getDataFromSave('TH2L', 'theme')
singer = getDataFromSave('TH2L', 'singer')
fighter = getDataFromSave('TH2L', 'fighter')

if theme == '-darken' then
    accent = 'B8B9BE'
elseif theme == '-overshadow' then
    accent = 'F499FF'
elseif theme == '-relevant' then
    accent = '99A5FF'
elseif theme == '-revamped' then
    accent = 'FF8986'
elseif theme == '-re-train' then
    accent = 'B8B9BE'
end

precacheMusic('ost/main')
precacheMusic('ost/main-drowned')
runTimer('music', 2)

    setDataFromSave('TH2L', 'discs', math.floor(getDataFromSave('TH2L', 'discs')))
    setDataFromSave('TH2L', 'coins', math.floor(getDataFromSave('TH2L', 'coins')))
    setDataFromSave('TH2L', 'keys', math.floor(getDataFromSave('TH2L', 'keys')))

    if getDataFromSave('TH2L', 'discs') > 99999 then
        setDataFromSave('TH2L', 'discs', 99999)
    end

    if getDataFromSave('TH2L', 'coins') > 9999 then
        setDataFromSave('TH2L', 'coins', 9999)
    end

    if getDataFromSave('TH2L', 'keys') > 999 then
        setDataFromSave('TH2L', 'keys', 999)
    end

    setPropertyFromClass('backend.ClientPrefs', 'data.antialiasing', true)

-- FONDO

    makeLuaSprite('bg', '')
    makeGraphic('bg', 1280, 720, '202020')
    setObjectCamera('bg', 'other')
    addLuaSprite('bg')

    makeLuaSprite('rec', 'luaver/main/rectangle'..theme, 0, 65)
    setObjectCamera('rec', 'other')
    addLuaSprite('rec')

-- LETRAS

    makeLuaSprite('text0', 'luaver/main/text0', 0, 100)
    setObjectCamera('text0', 'other')
    addLuaSprite('text0')
    setBlendMode('text0', 'add')

    makeLuaSprite('text0a', 'luaver/main/text0', 1280, 100)
    setObjectCamera('text0a', 'other')
    addLuaSprite('text0a')
    setBlendMode('text0a', 'add')

    doTweenX('text0', 'text0', -1280, 20)
    doTweenX('text0a', 'text0a', 0, 20)

    makeLuaSprite('text2', 'luaver/main/text2', 0, 300)
    setObjectCamera('text2', 'other')
    addLuaSprite('text2')
    setBlendMode('text2', 'add')

    makeLuaSprite('text2a', 'luaver/main/text2', 1280, 300)
    setObjectCamera('text2a', 'other')
    addLuaSprite('text2a')
    setBlendMode('text2a', 'add')

    doTweenX('text2', 'text2', -1280, 20)
    doTweenX('text2a', 'text2a', 0, 20)

    makeLuaSprite('text3', 'luaver/main/text2', 0, 600)
    setObjectCamera('text3', 'other')
    addLuaSprite('text3')
    setBlendMode('text3', 'add')

    makeLuaSprite('text3a', 'luaver/main/text2', 1280, 600)
    setObjectCamera('text3a', 'other')
    addLuaSprite('text3a')
    setBlendMode('text3a', 'add')

    doTweenX('text3', 'text3', -1280, 20)
    doTweenX('text3a', 'text3a', 0, 20)

-- SOLES

    makeLuaSprite('sun1', 'luaver/main/text1', 20, 200)
    setObjectCamera('sun1', 'other')
    addLuaSprite('sun1')
    setBlendMode('sun1', 'add')

    makeLuaSprite('sun2', 'luaver/main/text1', 106 + 20, 200)
    setObjectCamera('sun2', 'other')
    addLuaSprite('sun2')
    setBlendMode('sun2', 'add')

    makeLuaSprite('sun3', 'luaver/main/text1', 212 + 20, 200)
    setObjectCamera('sun3', 'other')
    addLuaSprite('sun3')
    setBlendMode('sun3', 'add')

    makeLuaSprite('sun4', 'luaver/main/text1', 318 + 20, 200)
    setObjectCamera('sun4', 'other')
    addLuaSprite('sun4')
    setBlendMode('sun4', 'add')

    makeLuaSprite('sun5', 'luaver/main/text1', 424 + 20, 200)
    setObjectCamera('sun5', 'other')
    addLuaSprite('sun5')
    setBlendMode('sun5', 'add')

    makeLuaSprite('sun6', 'luaver/main/text1', 530 + 20, 200)
    setObjectCamera('sun6', 'other')
    addLuaSprite('sun6')
    setBlendMode('sun6', 'add')

    makeLuaSprite('sun7', 'luaver/main/text1', 636 + 20, 200)
    setObjectCamera('sun7', 'other')
    addLuaSprite('sun7')
    setBlendMode('sun7', 'add')

    makeLuaSprite('sun8', 'luaver/main/text1', 742 + 20, 200)
    setObjectCamera('sun8', 'other')
    addLuaSprite('sun8')
    setBlendMode('sun8', 'add')

    makeLuaSprite('sun9', 'luaver/main/text1', 848 + 20, 200)
    setObjectCamera('sun9', 'other')
    addLuaSprite('sun9')
    setBlendMode('sun9', 'add')

    makeLuaSprite('sun10', 'luaver/main/text1', 954 + 20, 200)
    setObjectCamera('sun10', 'other')
    addLuaSprite('sun10')
    setBlendMode('sun10', 'add')

    makeLuaSprite('sun11', 'luaver/main/text1', 1060 + 20, 200)
    setObjectCamera('sun11', 'other')
    addLuaSprite('sun11')
    setBlendMode('sun11', 'add')

    makeLuaSprite('sun12', 'luaver/main/text1', 1166 + 20, 200)
    setObjectCamera('sun12', 'other')
    addLuaSprite('sun12')
    setBlendMode('sun12', 'add')

    makeLuaSprite('sun13', 'luaver/main/text1', -106 + 20, 200)
    setObjectCamera('sun13', 'other')
    addLuaSprite('sun13')
    setBlendMode('sun13', 'add')

    doTweenX('sun1', 'sun1', 106 + 20, 5)
    doTweenX('sun2', 'sun2', 212 + 20, 5)
    doTweenX('sun3', 'sun3', 318 + 20, 5)
    doTweenX('sun4', 'sun4', 424 + 20, 5)
    doTweenX('sun5', 'sun5', 530 + 20, 5)
    doTweenX('sun6', 'sun6', 636 + 20, 5)
    doTweenX('sun7', 'sun7', 742 + 20, 5)
    doTweenX('sun8', 'sun8', 848 + 20, 5)
    doTweenX('sun9', 'sun9', 954 + 20, 5)
    doTweenX('sun10', 'sun10', 1060 + 20, 5)
    doTweenX('sun11', 'sun11', 1166 + 20, 5)
    doTweenX('sun12', 'sun12', 1166 + 106 + 20, 5)
    doTweenX('sun13', 'sun13', 0 + 20, 5)

    doTweenAngle('sun1a', 'sun1', 180, 5)
    doTweenAngle('sun2a', 'sun2', 180, 5)
    doTweenAngle('sun3a', 'sun3', 180, 5)
    doTweenAngle('sun4a', 'sun4', 180, 5)
    doTweenAngle('sun5a', 'sun5', 180, 5)
    doTweenAngle('sun6a', 'sun6', 180, 5)
    doTweenAngle('sun7a', 'sun7', 180, 5)
    doTweenAngle('sun8a', 'sun8', 180, 5)
    doTweenAngle('sun9a', 'sun9', 180, 5)
    doTweenAngle('sun10a', 'sun10', 180, 5)
    doTweenAngle('sun11a', 'sun11', 180, 5)
    doTweenAngle('sun12a', 'sun12', 180, 5)
    doTweenAngle('sun13a', 'sun13', 180, 5)

-- TH2L

    makeLuaSprite('th2l1', 'luaver/main/text3', 20, 360)
    setObjectCamera('th2l1', 'other')
    addLuaSprite('th2l1')
    setBlendMode('th2l1', 'add')
    doTweenX('th2l1', 'th2l1', 1140 + 280, 30)

    makeLuaSprite('th2l2', 'luaver/main/text4', 300, 360)
    setObjectCamera('th2l2', 'other')
    addLuaSprite('th2l2')
    setBlendMode('th2l2', 'add')
    doTweenX('th2l2a', 'th2l2', 1140 + 280, 24)

    makeLuaSprite('th2l3', 'luaver/main/text5', 580, 360)
    setObjectCamera('th2l3', 'other')
    addLuaSprite('th2l3')
    setBlendMode('th2l3', 'add')
    doTweenX('th2l3a', 'th2l3', 1140 + 280, 18)

    makeLuaSprite('th2l4', 'luaver/main/text6', 860, 360)
    setObjectCamera('th2l4', 'other')
    addLuaSprite('th2l4')
    setBlendMode('th2l4', 'add')
    doTweenX('th2l4a', 'th2l4', 1140 + 280, 12)

    makeLuaSprite('th2l5', 'luaver/main/text7', 1140, 360)
    setObjectCamera('th2l5', 'other')
    addLuaSprite('th2l5')
    setBlendMode('th2l5', 'add')
    doTweenX('th2l5a', 'th2l5', 1140 + 280, 6)

    makeLuaSprite('th2l6', 'luaver/main/text7', 20 - 280, 360)
    setObjectCamera('th2l6', 'other')
    addLuaSprite('th2l6')
    setBlendMode('th2l6', 'add')
    doTweenX('th2l6a', 'th2l6', 1140 + 280, 36)

-- MEI

    makeLuaSprite('mei', 'luaver/main/mei'..theme, -700)
    setObjectCamera('mei', 'other')
    addLuaSprite('mei')
    doTweenX('mei', 'mei', -10, 2, 'circOut')
    setProperty('mei.antialiasing', false)

    doTweenX('mei_sx1', 'mei.scale', 0.99, 2, 'sineInOut')
    doTweenY('mei_sy1', 'mei.scale', 1.01, 3, 'sineInOut')
    doTweenY('mei_y1', 'mei', -5, 3, 'sineInOut')

-- WEAS

    makeLuaText('curTime', '0:00', 0, 30, 15)
    setTextFont('curTime', 'changa.ttf')
    setTextSize('curTime', 15)
    setProperty('curTime.antialiasing', true)
    setTextBorder('curTime', 2, '202020')
    setObjectCamera('curTime', 'other')
    addLuaText('curTime', true)

    makeLuaSprite('actrec', 'luaver/main/act', 827, 145)
    setObjectCamera('actrec', 'other')
    addLuaSprite('actrec')

    makeLuaText('actnum', dialogTable['ACT'] .. '1', 79, 827, 144)
    setTextFont('actnum', 'changa.ttf')
    setTextSize('actnum', 24)
    setTextColor('actnum', '000000')
    setTextBorder('actnum', 0)
    setObjectCamera('actnum', 'other')
    setProperty('actnum.antialiasing', true)
    addLuaText('actnum')

    makeLuaText('act', dialogTable['ACT_SAVING'], 282, 911, 144)
    setTextFont('act', 'changa.ttf')
    setTextAlignment('act', 'left')
    setTextSize('act', 24)
    setTextBorder('act', 3, '000000')
    setObjectCamera('act', 'other')
    setProperty('act.antialiasing', true)
    addLuaText('act')

    makeLuaSprite('square', 'luaver/main/square', 820 - 4, 189 - 8)
    setObjectCamera('square', 'other')
    addLuaSprite('square')

    makeLuaSprite('square2', 'luaver/main/square', 1220, 189 - 8)
    setObjectCamera('square2', 'other')
    addLuaSprite('square2')
    setProperty('square2.alpha', 0.6)

    if not getDataFromSave('TH2L', 'lock-darken') then
    makeLuaSprite('song2', 'luaver/main/song1', 1220 + 4, 189)
    setObjectCamera('song2', 'other')
    addLuaSprite('song2')
    setProperty('song2.alpha', 0.6)
    end

    makeLuaSprite('song', 'luaver/main/song0', 820, 189)
    setObjectCamera('song', 'other')
    addLuaSprite('song')

    makeLuaSprite('type', 'luaver/main/atrox', 1136, 175)
    setObjectCamera('type', 'other')
    addLuaSprite('type', true)

    makeLuaSprite('mission', 'luaver/main/mission0', 840, 208)
    setObjectCamera('mission', 'other')
    addLuaSprite('mission', true)

    makeLuaSprite('mission2', 'luaver/main/mission1', 840, 208)
    setObjectCamera('mission2', 'other')
    addLuaSprite('mission2', true)

    if not getDataFromSave('TH2L', 'ch-erazor') then
        setProperty('mission2.alpha', 0)
    end

    makeLuaText('name', 'ERAZOR', 0, 841, 390)
    setTextFont('name', 'extrabold.ttf')
    setTextSize('name', 40)
    setTextBorder('name', 3, '000000')
    setProperty('name.antialiasing', true)
    setObjectCamera('name', 'other')
    addLuaText('name', true)

    makeLuaText('artist', 'rareblin & eden_essence', 0, 841, 444)
    setTextFont('artist', 'changa.ttf')
    setTextSize('artist', 16)
    setProperty('artist.antialiasing', true)
    setObjectCamera('artist', 'other')
    addLuaText('artist', true)

    makeLuaText('time', dialogTable['TIME'], 0, 1024, 505 - 10)
    setTextFont('time', 'changa.ttf')
    setTextColor('time', '404040')
    setTextSize('time', 24)
    setProperty('time.antialiasing', true)
    setObjectCamera('time', 'other')
    addLuaText('time', true)

    makeLuaText('time_txt', '0:00', 0, 1094, 505 - 10)
    setTextFont('time_txt', 'changa.ttf')
    setTextSize('time_txt', 24)
    setObjectCamera('time_txt', 'other')
    setProperty('time_txt.antialiasing', true)
    addLuaText('time_txt', true)

    makeLuaText('diff', dialogTable['DIFF'], 0, 1024, 520)
    setTextFont('diff', 'changa.ttf')
    setTextColor('diff', '404040')
    setTextSize('diff', 24)
    setProperty('diff.antialiasing', true)
    setObjectCamera('diff', 'other')
    addLuaText('diff', true)

    makeLuaText('diff_txt', 'Basic', 0, 1076, 520)
    setTextFont('diff_txt', 'changa.ttf')
    setTextSize('diff_txt', 24)
    setProperty('diff_txt.antialiasing', true)
    setObjectCamera('diff_txt', 'other')
    addLuaText('diff_txt', true)

    makeLuaSprite('squarelock', 'luaver/main/squarelock', 841, 380)
    setObjectCamera('squarelock', 'other')
    addLuaSprite('squarelock')
    setProperty('squarelock.alpha', 0)

    makeLuaText('condition1', '1. ...', 0, 860, 429)
    setTextFont('condition1', 'changa.ttf')
    setTextSize('condition1', 24)
    setProperty('condition1.antialiasing', true)
    setObjectCamera('condition1', 'other')
    addLuaText('condition1')
    setProperty('condition1.alpha', 0)

    makeLuaText('condition2', '2. ...', 0, 860, 460)
    setTextFont('condition2', 'changa.ttf')
    setTextSize('condition2', 24)
    setProperty('condition2.antialiasing', true)
    setObjectCamera('condition2', 'other')
    addLuaText('condition2')
    setProperty('condition2.alpha', 0)

    makeLuaText('condition3', '3. ...', 0, 860, 491)
    setTextFont('condition3', 'changa.ttf')
    setTextSize('condition3', 24)
    setProperty('condition3.antialiasing', true)
    setObjectCamera('condition3', 'other')
    addLuaText('condition3')
    setProperty('condition3.alpha', 0)

-- BOTONES

    makeLuaSprite('play', 'luaver/main/play0', 845, 503 - 6)
    setObjectCamera('play', 'other')
    addLuaSprite('play')

    makeLuaSprite('play_hover', 'luaver/main/play1', 845, 503 - 6)
    setObjectCamera('play_hover', 'other')
    addLuaSprite('play_hover')
    setProperty('play_hover.alpha', 0)

    makeLuaSprite('unlock', 'luaver/buttom7', 845, 303)
    setObjectCamera('unlock', 'other')
    addLuaSprite('unlock')
    setProperty('unlock.alpha', 0)

    makeLuaSprite('unlock_hover', 'luaver/buttom8', 845, 303)
    setObjectCamera('unlock_hover', 'other')
    addLuaSprite('unlock_hover')
    setProperty('unlock_hover.alpha', 0)

    makeLuaText('unlock_txt', 'UNLOCK', getProperty('unlock.width'), 845, 310)
    setTextFont('unlock_txt', 'changa.ttf')
    setTextSize('unlock_txt', 28)
    setProperty('unlock_txt.antialiasing', true)
    setObjectCamera('unlock_txt', 'other')
    addLuaText('unlock_txt')
    setProperty('unlock_txt.alpha', 0)


    makeAnimatedLuaSprite('rank', 'game_interface/name', 943, 506); addLuaSprite('rank', true)
    addAnimationByPrefix('rank', '0', '1name')
    for i = 1, 8 do addAnimationByPrefix('rank', i, i..'name') end
    setObjectCamera('rank', 'other'); scaleObject('rank', 0.8, 0.8)
    playAnim('rank', getDataFromSave('TH2L', singer..' erazor'))

    makeLuaSprite('prev', 'luaver/buttom5', 760 - 4, 319 - 4)
    setObjectCamera('prev', 'other')
    addLuaSprite('prev')

    makeLuaSprite('prev_hover', 'luaver/buttom6', 760 - 4, 319 - 4)
    setObjectCamera('prev_hover', 'other')
    addLuaSprite('prev_hover')
    setProperty('prev_hover.alpha', 0)

    makeLuaSprite('prev_icon', 'luaver/main/arrow', 760 - 4, 319 - 4)
    setObjectCamera('prev_icon', 'other')
    addLuaSprite('prev_icon')

    makeLuaSprite('lb', 'game_interface/xbox/lb', 760 - 5, 319 + 140)
    setObjectCamera('lb', 'other')
    addLuaSprite('lb')
    setProperty('lb.alpha', 0)

    makeLuaSprite('next', 'luaver/buttom5', 1210 - 4, 319 - 4)
    setProperty('next.flipX', true)
    setObjectCamera('next', 'other')
    addLuaSprite('next', true)

    makeLuaSprite('next_hover', 'luaver/buttom6', 1210 - 4, 319 - 4)
    setProperty('next_hover.flipX', true)
    setObjectCamera('next_hover', 'other')
    addLuaSprite('next_hover', true)
    setProperty('next_hover.alpha', 0)

    makeLuaSprite('next_icon', 'luaver/main/arrow', 1210 - 4, 319 - 4)
    setProperty('next_icon.flipX', true)
    setObjectCamera('next_icon', 'other')
    addLuaSprite('next_icon', true)

    makeLuaSprite('quit', 'luaver/buttom4', 32, 45)
    setObjectCamera('quit', 'other')
    addLuaSprite('quit')

    makeLuaSprite('quit_hover', 'luaver/buttom3', 32, 45)
    setObjectCamera('quit_hover', 'other')
    addLuaSprite('quit_hover')
    setProperty('quit_hover.alpha', 0)

    makeLuaSprite('quit_icon', 'luaver/main/quit', 32, 45)
    setObjectCamera('quit_icon', 'other')
    addLuaSprite('quit_icon')

    makeLuaSprite('manual', 'luaver/buttom2', 92, 45)
    setObjectCamera('manual', 'other')
    addLuaSprite('manual')

    makeLuaSprite('manual_hover', 'luaver/buttom3', 92, 45)
    setObjectCamera('manual_hover', 'other')
    addLuaSprite('manual_hover')
    setProperty('manual_hover.alpha', 0)

    makeLuaSprite('manual_icon', 'luaver/main/manual', 92, 45)
    setObjectCamera('manual_icon', 'other')
    addLuaSprite('manual_icon')

    if getDataFromSave('TH2L', 'main-manual') then
    makeLuaSprite('manual_dot', 'luaver/main/dot', 92 + 30, 45)
    setObjectCamera('manual_dot', 'other')
    addLuaSprite('manual_dot')
    setBlendMode('manual_dot', 'add')
    end

    makeLuaSprite('settings', 'luaver/buttom2', 152, 45)
    setObjectCamera('settings', 'other')
    addLuaSprite('settings')

    makeLuaSprite('settings_hover', 'luaver/buttom3', 152, 45)
    setObjectCamera('settings_hover', 'other')
    addLuaSprite('settings_hover')
    setProperty('settings_hover.alpha', 0)

    makeLuaSprite('settings_icon', 'luaver/main/settings', 152, 45)
    setObjectCamera('settings_icon', 'other')
    addLuaSprite('settings_icon')


    makeLuaSprite('shop', 'luaver/buttom0', 32, 633)
    setObjectCamera('shop', 'other')
    addLuaSprite('shop')

    makeLuaSprite('shop_hover', 'luaver/buttom1', 32, 633)
    setObjectCamera('shop_hover', 'other')
    addLuaSprite('shop_hover')
    setProperty('shop_hover.alpha', 0)

    makeLuaText('shop_txt', dialogTable['SHOP'], getProperty('shop.width'), getProperty('shop.x'), getProperty('shop.y') + 5)
    setTextFont('shop_txt', 'changa.ttf')
    setTextSize('shop_txt', 28)
    setTextBorder('shop_txt', 0)
    setProperty('shop_txt.antialiasing', true)
    setTextColor('shop_txt', 'FFFFFF')
    setObjectCamera('shop_txt', 'other')
    addLuaText('shop_txt')

    if getDataFromSave('TH2L', 'main-shop') then
    makeLuaSprite('shop_dot', 'luaver/main/dot', 32 + 120, 633)
    setObjectCamera('shop_dot', 'other')
    addLuaSprite('shop_dot')
    setBlendMode('shop_dot', 'add')
    end


    makeLuaSprite('team', 'luaver/buttom0', 180, 633)
    setObjectCamera('team', 'other')
    addLuaSprite('team')

    makeLuaSprite('team_hover', 'luaver/buttom1', 180, 633)
    setObjectCamera('team_hover', 'other')
    addLuaSprite('team_hover')
    setProperty('team_hover.alpha', 0)

    makeLuaText('team_txt', dialogTable['TEAM'], getProperty('team.width'), getProperty('team.x'), getProperty('team.y') + 5)
    setTextFont('team_txt', 'changa.ttf')
    setTextSize('team_txt', 28)
    setTextBorder('team_txt', 0)
    setTextColor('team_txt', 'FFFFFF')
    setObjectCamera('team_txt', 'other')
    setProperty('team_txt.antialiasing', true)
    addLuaText('team_txt')

    if getDataFromSave('TH2L', 'main-team') then
    makeLuaSprite('team_dot', 'luaver/main/dot', 180 + 120, 633)
    setObjectCamera('team_dot', 'other')
    addLuaSprite('team_dot')
    setBlendMode('team_dot', 'add')
    end


    makeLuaSprite('gacha', 'luaver/buttom0', 328, 633)
    setObjectCamera('gacha', 'other')
    addLuaSprite('gacha')

    makeLuaSprite('gacha_hover', 'luaver/buttom1', 328, 633)
    setObjectCamera('gacha_hover', 'other')
    addLuaSprite('gacha_hover')
    setProperty('gacha_hover.alpha', 0)

    makeLuaText('gacha_txt', dialogTable['GACHA'], getProperty('gacha.width'), getProperty('gacha.x'), getProperty('gacha.y') + 5)
    setTextFont('gacha_txt', 'changa.ttf')
    setTextSize('gacha_txt', 28)
    setTextBorder('gacha_txt', 0)
    setTextColor('gacha_txt', 'FFFFFF')
    setProperty('gacha_txt.antialiasing', true)
    setObjectCamera('gacha_txt', 'other')
    addLuaText('gacha_txt')

    if getDataFromSave('TH2L', 'main-gacha') then
    makeLuaSprite('gacha_dot', 'luaver/main/dot', 328 + 120, 633)
    setObjectCamera('gacha_dot', 'other')
    addLuaSprite('gacha_dot')
    setBlendMode('gacha_dot', 'add')
    end



    if os.date("%d") ~= getDataFromSave('TH2L', 'date') then
    makeLuaSprite('mailnew', 'luaver/main/mail2', 210, 45)
    setObjectCamera('mailnew', 'other')
    addLuaSprite('mailnew')

    makeLuaSprite('mail_dot', 'luaver/main/dot', 210 + 65, 45)
    setObjectCamera('mail_dot', 'other')
    addLuaSprite('mail_dot')
    setBlendMode('mail_dot', 'add')
    end


    makeLuaSprite('kofi', 'luaver/main/ko-fi', 1184, 626)
    setObjectCamera('kofi', 'other')
    addLuaSprite('kofi')
    scaleObject('kofi', 0.125, 0.125)

    if not getDataFromSave('TH2L', 'cc-check') then
    makeLuaSprite('specials', 'luaver/main/specials0', -40, 630 + 2)
    setObjectCamera('specials', 'other')
    addLuaSprite('specials')

    makeLuaSprite('specials_hover', 'luaver/main/specials1', -40, 630 + 2)
    setObjectCamera('specials_hover', 'other')
    addLuaSprite('specials_hover')
    setProperty('specials_hover.alpha', 0)
    end

    makeLuaSprite('mixrec', 'luaver/main/mixrec', 885, 641)
    setObjectCamera('mixrec', 'other')
    addLuaSprite('mixrec')

    makeLuaSprite('mixbut', 'luaver/main/mix', 1105, 623)
    setObjectCamera('mixbut', 'other')
    addLuaSprite('mixbut')

    makeLuaText('mix', '', 206, 896, 639)
    setTextFont('mix', 'changa.ttf')
    setTextBorder('mix', 0)
    setTextColor('mix', '000000')
    setTextAlignment('mix', 'right')
    setProperty('mix.antialiasing', true)
    setTextSize('mix', 24)
    setObjectCamera('mix', 'other')
    addLuaText('mix')

    if song == 0 then
        setTextString('name', 'ERAZOR')
        setTextString('diff_txt', 'Basic')

        if language == 'ES' then
            setTextString('diff_txt', 'Basico')
        end


        if singer == 'bf' then
            setTextString('time_txt', '2:28')
            setTextString('artist', 'rareblin & eden_essence')
            setTextString('mix', dialogTable['BF_SONGS'])

            setProperty('mixrec.color', 0x66CCFF)
            setProperty('mixbut.color', 0x66CCFF)
        elseif singer == 'gf' then
            setTextString('time_txt', '2:41')
            setTextString('artist', 'matfunked ft. demonstep')
            setTextString('mix', dialogTable['GF_MIX'])

            setProperty('mixrec.color', 0xFF667A)
            setProperty('mixbut.color', 0xFF667A)
        end
    end

-- INFORMACION

    makeLuaSprite('keys', 'luaver/keys', 688, -50)
    setObjectCamera('keys', 'other')
    addLuaSprite('keys')
    doTweenY('keys', 'keys', 32, 1, 'circOut')

    makeLuaText('ktbg', '', 0, getProperty('keys.x') + 21, getProperty('keys.y') + 18)
    setTextFont('ktbg', 'changa.ttf')
    setTextSize('ktbg', 26)
    setTextBorder('ktbg', 0)
    setTextColor('ktbg', '303030')
    setObjectCamera('ktbg', 'other')
    setProperty('ktbg.antialiasing', true)
    addLuaText('ktbg')
    doTweenY('ktbg', 'ktbg', 30 + 18, 1, 'circOut')

    if getDataFromSave('TH2L', 'keys') < 10 then
        setTextString('ktbg', '00')
    elseif getDataFromSave('TH2L', 'keys') >= 10 and getDataFromSave('TH2L', 'keys') < 100 then
        setTextString('ktbg', '0')
    end

    makeLuaText('keys_txt', getDataFromSave('TH2L', 'keys'), 0, getProperty('ktbg.x') + getProperty('ktbg.width') - 3, getProperty('keys.y') + 16)
    setTextFont('keys_txt', 'changa.ttf')
    setTextSize('keys_txt', 26)
    setTextBorder('keys_txt', 0)
    setTextColor('keys_txt', 'FFFFFF')
    setObjectCamera('keys_txt', 'other')
    setProperty('keys_txt.antialiasing', true)
    addLuaText('keys_txt')
    doTweenY('keys_txt', 'keys_txt', 32 + 16, 1, 'circOut')

    makeLuaSprite('discs', 'luaver/discs', 852, -50)
    setObjectCamera('discs', 'other')
    addLuaSprite('discs')
    doTweenY('discs', 'discs', 30, 1, 'circOut')

    makeLuaText('dtbg', '', 0, getProperty('discs.x') + 17, getProperty('discs.y') + 18)
    setTextFont('dtbg', 'changa.ttf')
    setTextSize('dtbg', 26)
    setTextBorder('dtbg', 0)
    setTextColor('dtbg', '303030')
    setObjectCamera('dtbg', 'other')
    setProperty('dtbg.antialiasing', true)
    addLuaText('dtbg')
    doTweenY('dtbg', 'dtbg', 30 + 18, 1, 'circOut')

    if getDataFromSave('TH2L', 'discs') < 10 then
        setTextString('dtbg', '0000')
    elseif getDataFromSave('TH2L', 'discs') >= 10 and getDataFromSave('TH2L', 'discs') < 100 then
        setTextString('dtbg', '000')
    elseif getDataFromSave('TH2L', 'discs') >= 100 and getDataFromSave('TH2L', 'discs') < 1000 then
        setTextString('dtbg', '00')
    elseif getDataFromSave('TH2L', 'discs') >= 1000 and getDataFromSave('TH2L', 'discs') < 10000 then
        setTextString('dtbg', '0')
    end

    makeLuaText('discs_txt', getDataFromSave('TH2L', 'discs'), 0, getProperty('dtbg.x') + getProperty('dtbg.width') - 3, getProperty('discs.y') + 18)
    setTextFont('discs_txt', 'changa.ttf')
    setTextSize('discs_txt', 26)
    setTextColor('discs_txt', 'FFFFFF')
    setObjectCamera('discs_txt', 'other')
    setProperty('discs_txt.antialiasing', true)
    addLuaText('discs_txt')
    doTweenY('discs_txt', 'discs_txt', 30 + 18, 1, 'circOut')


    

    makeLuaSprite('coins', 'luaver/coins', 1052, -50)
    setObjectCamera('coins', 'other')
    addLuaSprite('coins')
    doTweenY('coins', 'coins', 30, 1, 'circOut')

    makeLuaText('ctbg', '', 0, getProperty('coins.x') + 17, getProperty('coins.y') + 18)
    setTextFont('ctbg', 'changa.ttf')
    setTextSize('ctbg', 26)
    setTextBorder('ctbg', 0)
    setTextColor('ctbg', '303030')
    setObjectCamera('ctbg', 'other')
    setProperty('ctbg.antialiasing', true)
    addLuaText('ctbg')
    doTweenY('ctbg', 'ctbg', 30 + 18, 1, 'circOut')

    if getDataFromSave('TH2L', 'coins') < 10 then
        setTextString('ctbg', '000')
    elseif getDataFromSave('TH2L', 'coins') >= 10 and getDataFromSave('TH2L', 'coins') < 100 then
        setTextString('ctbg', '00')
    elseif getDataFromSave('TH2L', 'coins') >= 100 and getDataFromSave('TH2L', 'coins') < 1000 then
        setTextString('ctbg', '00')
    end

    makeLuaText('coins_txt', getDataFromSave('TH2L', 'coins'), 0, getProperty('ctbg.x') + getProperty('ctbg.width') - 3, getProperty('coins.y') + 17)
    setTextFont('coins_txt', 'changa.ttf')
    setTextSize('coins_txt', 26)
    setTextBorder('coins_txt', 0)
    setProperty('coins_txt.antialiasing', true)
    setTextColor('coins_txt', 'FFFFFF')
    setObjectCamera('coins_txt', 'other')
    addLuaText('coins_txt')
    doTweenY('coins_txt', 'coins_txt', 30 + 18, 1, 'circOut')

-- CURSOR

    makeLuaSprite('black', ''); addLuaSprite('black', true)
    makeGraphic('black', 1280, 720, '000000'); setProperty('black.alpha', 0)
    setObjectCamera('black', 'other')

    makeLuaSprite('static', 'luaver/static')
    setObjectCamera('static', 'other')
    addLuaSprite('static', true)
    setBlendMode('static', 'multiply')
    setProperty('static.alpha', 0)
    setProperty('static.antialiasing', false)
    scaleObject('static', 2, 2)

    makeLuaSprite('pop-up', 'luaver/main/square2')
    setObjectCamera('pop-up', 'other')
    addLuaSprite('pop-up', true)
    screenCenter('pop-up', 'xy')

    makeLuaText('pop_title', 'Title', 544, getProperty('pop-up.x') + 20, getProperty('pop-up.y') + 20)
    setTextFont('pop_title', 'changa.ttf')
    setTextSize('pop_title', 28)
    setTextAlignment('pop_title', 'left')
    setTextBorder('pop_title', 0)
    setProperty('pop_title.antialiasing', true)
    setObjectCamera('pop_title', 'other')
    addLuaText('pop_title')

    makeLuaText('pop_txt', 'text', 280, getProperty('pop-up.x') + 20, getProperty('pop-up.y') + 60)
    setTextFont('pop_txt', 'changa.ttf')
    setTextSize('pop_txt', 18)
    setTextAlignment('pop_txt', 'left')
    setTextBorder('pop_txt', 0)
    setProperty('pop_txt.antialiasing', true)
    setObjectCamera('pop_txt', 'other')
    addLuaText('pop_txt')

    makeLuaText('pop_page', 'Page 0/1', 280, getProperty('pop-up.x') + 20, getProperty('pop-up.y') + 260)
    setTextFont('pop_page', 'changa.ttf')
    setTextSize('pop_page', 18)
    setTextAlignment('pop_page', 'left')
    setTextBorder('pop_page', 0)
    setProperty('pop_page.antialiasing', true)
    setObjectCamera('pop_page', 'other')
    addLuaText('pop_page')

    makeLuaSprite('ok', 'luaver/buttom0', getProperty('pop-up.x') + 20, 440)
    setObjectCamera('ok', 'other')
    addLuaSprite('ok', true)

    makeLuaSprite('ok_hover', 'luaver/buttom1', getProperty('pop-up.x') + 20, 440)
    setObjectCamera('ok_hover', 'other')
    addLuaSprite('ok_hover', true)
    setProperty('ok_hover.alpha', 0)

    makeLuaText('ok_txt', 'Ok', 141, getProperty('pop-up.x') + 20, 446)
    setTextFont('ok_txt', 'changa.ttf')
    setTextSize('ok_txt', 28)
    setTextAlignment('ok_txt', 'center')
    setTextBorder('ok_txt', 0)
    setProperty('ok_txt.antialiasing', true)
    setObjectCamera('ok_txt', 'other')
    addLuaText('ok_txt')




    makeLuaSprite('basics', 'luaver/buttom0', getProperty('pop-up.x') - 155, 213)
    setObjectCamera('basics', 'other')
    addLuaSprite('basics', true)

    makeLuaSprite('basics_hover', 'luaver/buttom1', getProperty('basics.x'), getProperty('basics.y'))
    setObjectCamera('basics_hover', 'other')
    addLuaSprite('basics_hover', true)
    setProperty('basics_hover.alpha', 0)

    makeLuaText('basics_txt', dialogTable['MANUAL_BASICS'], 141, getProperty('basics.x'), getProperty('basics.y') + 6)
    setTextFont('basics_txt', 'changa.ttf')
    setTextSize('basics_txt', 28)
    setTextAlignment('basics_txt', 'center')
    setTextBorder('basics_txt', 0)
    setProperty('basics_txt.antialiasing', true)
    setObjectCamera('basics_txt', 'other')
    addLuaText('basics_txt')
    setTextAutoSize('basics_txt', true)

    makeLuaSprite('combat', 'luaver/buttom0', getProperty('basics.x'), getProperty('basics.y') + 60)
    setObjectCamera('combat', 'other')
    addLuaSprite('combat', true)

    makeLuaSprite('combat_hover', 'luaver/buttom1', getProperty('combat.x'), getProperty('combat.y'))
    setObjectCamera('combat_hover', 'other')
    addLuaSprite('combat_hover', true)
    setProperty('combat_hover.alpha', 0)

    makeLuaText('combat_txt', dialogTable['MANUAL_COMBAT'], 141, getProperty('combat.x'), getProperty('combat.y') + 6)
    setTextFont('combat_txt', 'changa.ttf')
    setTextSize('combat_txt', 28)
    setTextAlignment('combat_txt', 'center')
    setTextBorder('combat_txt', 0)
    setProperty('combat_txt.antialiasing', true)
    setObjectCamera('combat_txt', 'other')
    addLuaText('combat_txt')
    setTextAutoSize('basics_txt', true)

    makeLuaSprite('mechanics', 'luaver/buttom0', getProperty('combat.x'), getProperty('combat.y') + 60)
    setObjectCamera('mechanics', 'other')
    addLuaSprite('mechanics', true)

    makeLuaSprite('mechanics_hover', 'luaver/buttom1', getProperty('mechanics.x'), getProperty('mechanics.y'))
    setObjectCamera('mechanics_hover', 'other')
    addLuaSprite('mechanics_hover', true)
    setProperty('mechanics_hover.alpha', 0)

    makeLuaText('mechanics_txt', dialogTable['MANUAL_TRICKS'], 141, getProperty('mechanics.x'), getProperty('mechanics.y') + 6)
    setTextFont('mechanics_txt', 'changa.ttf')
    setTextSize('mechanics_txt', 28)
    setTextAlignment('mechanics_txt', 'center')
    setTextBorder('mechanics_txt', 0)
    setProperty('mechanics_txt.antialiasing', true)
    setObjectCamera('mechanics_txt', 'other')
    addLuaText('mechanics_txt')
    setTextAutoSize('basics_txt', true)

    makeLuaSprite('practice', 'luaver/buttom0', getProperty('mechanics.x'), getProperty('mechanics.y') + 60)
    setObjectCamera('practice', 'other')
    addLuaSprite('practice', true)

    makeLuaSprite('practice_hover', 'luaver/buttom1', getProperty('practice.x'), getProperty('practice.y'))
    setObjectCamera('practice_hover', 'other')
    addLuaSprite('practice_hover', true)
    setProperty('practice_hover.alpha', 0)

    makeLuaText('practice_txt', dialogTable['MANUAL_TRAIN'], 141, getProperty('practice.x'), getProperty('practice.y') + 6)
    setTextAutoSize('practice_txt', true)
    setTextFont('practice_txt', 'changa.ttf')
    setTextSize('practice_txt', 28)
    setTextAlignment('practice_txt', 'center')
    setTextBorder('practice_txt', 0)
    setProperty('practice_txt.antialiasing', true)
    setObjectCamera('practice_txt', 'other')
    addLuaText('practice_txt')
    




    makeLuaSprite('close', 'luaver/buttom0', getProperty('basics.x'), getProperty('basics.y') + 240)
    setObjectCamera('close', 'other')
    addLuaSprite('close', true)
    setProperty('close.color', 0xFF8888)

    makeLuaSprite('close_hover', 'luaver/buttom1', getProperty('close.x'), getProperty('close.y'))
    setObjectCamera('close_hover', 'other')
    addLuaSprite('close_hover', true)
    setProperty('close_hover.alpha', 0)

    makeLuaText('close_txt', dialogTable['CLOSE'], 141, getProperty('close.x'), getProperty('close.y') + 6)
    setTextFont('close_txt', 'changa.ttf')
    setTextSize('close_txt', 28)
    setTextAlignment('close_txt', 'center')
    setTextBorder('close_txt', 0)
    setProperty('close_txt.antialiasing', true)
    setObjectCamera('close_txt', 'other')
    addLuaText('close_txt')
    setTextAutoSize('close_txt', true)

    makeLuaSprite('prevpage', 'luaver/buttom2', 560, 440)
    setObjectCamera('prevpage', 'other')
    addLuaSprite('prevpage', true)

    makeLuaSprite('prevpage_hover', 'luaver/buttom3', getProperty('prevpage.x'), getProperty('prevpage.y'))
    setObjectCamera('prevpage_hover', 'other')
    addLuaSprite('prevpage_hover', true)
    setProperty('prevpage_hover.alpha', 0)

    makeLuaSprite('prevpage_icon', 'luaver/main/arrow', 558, 397)
    setObjectCamera('prevpage_icon', 'other')
    addLuaSprite('prevpage_icon', true)

    makeLuaSprite('nextpage', 'luaver/buttom2', 620, 440)
    setObjectCamera('nextpage', 'other')
    addLuaSprite('nextpage', true)

    makeLuaSprite('nextpage_hover', 'luaver/buttom3', getProperty('nextpage.x'), getProperty('nextpage.y'))
    setObjectCamera('nextpage_hover', 'other')
    addLuaSprite('nextpage_hover', true)
    setProperty('nextpage_hover.alpha', 0)

    makeLuaSprite('nextpage_icon', 'luaver/main/arrow', 621, 397)
    setObjectCamera('nextpage_icon', 'other')
    setProperty('nextpage_icon.flipX', true)
    addLuaSprite('nextpage_icon', true)


    setProperty('prevpage.alpha', 0)
    setProperty('prevpage_hover.alpha', 0)
    setProperty('prevpage_icon.alpha', 0)
    setProperty('nextpage.alpha', 0)
    setProperty('nextpage_hover.alpha', 0)
    setProperty('nextpage_icon.alpha', 0)
    setProperty('pop_page.alpha', 0)
    setProperty('basics.alpha', 0)
    setProperty('basics_txt.alpha', 0)
    setProperty('combat.alpha', 0)
    setProperty('combat_txt.alpha', 0)
    setProperty('mechanics.alpha', 0)
    setProperty('mechanics_txt.alpha', 0)
    setProperty('practice.alpha', 0)
    setProperty('practice_txt.alpha', 0)
    setProperty('close.alpha', 0)
    setProperty('close_txt.alpha', 0)
    setProperty('ok.alpha', 0)
    setProperty('ok_txt.alpha', 0)
    setProperty('pop-up.scale.y', 0)
    setProperty('pop_title.alpha', 0)
    setProperty('pop_txt.alpha', 0)

    makeAnimatedLuaSprite('press', 'game_interface/press', 0, 0)
    addAnimationByPrefix('press', 'anim', 'press idle', 32, false)
    setObjectCamera('press', 'other')
    scaleObject('press', 0.7, 0.7)
    addLuaSprite('press', true)
    setBlendMode('press', 'add')

    makeLuaSprite('cursor', 'cursor')
    setObjectCamera('cursor', 'other')
    addLuaSprite('cursor', true)

    if getDataFromSave('TH2L', 'mobile') then
        setProperty('cursor.alpha', 0)
    end

    if theme ~= '' then
        setProperty('bg.color', accent2)
        setProperty('shop.color', accent2)
        setProperty('team.color', accent2)
        setProperty('gacha.color', accent2)
        setProperty('manual.color', accent2)
        setProperty('settings.color', accent2)
        setProperty('next.color', accent2)
        setProperty('prev.color', accent2)
        setProperty('square.color', accent2)
        setProperty('square2.color', accent2)
    end

    flushSaveData('TH2L')


end





function onCreatePost()
    -- XMAS & HALLOWEEN EFFECT
    if os.date("%m") == '12' then
    makeLuaSprite('snowEffect', '')
    setObjectCamera('snowEffect', 'other')
    makeGraphic('snowEffect', 1285, 725, '030811')
    setBlendMode('snowEffect', 'add')
    addLuaSprite('snowEffect', true)
    runTimer('snow', 0.1)
    elseif os.date("%m") == '10' then
    makeLuaSprite('fireEffect', '')
    setObjectCamera('fireEffect', 'other')
    makeGraphic('fireEffect', 1285, 725, '110703')
    setBlendMode('fireEffect', 'add')
    addLuaSprite('fireEffect', true)
    runTimer('fire', 0.1)
    end
end












function onTimerCompleted(tag)

    if tag == 'fire' then
        makeLuaSprite('fire'..particleNum, '', getRandomInt(5, 1275), 725)
        setObjectCamera('fire'..particleNum, 'other')
        makeGraphic('fire'..particleNum, 4, 4, 'FF9955')
        setBlendMode('fire'..particleNum, 'add')
        addLuaSprite('fire'..particleNum, true)
        doTweenY('firey'..particleNum, 'fire'..particleNum, -10, 20)
        doTweenAngle('firea'..particleNum, 'fire'..particleNum, 999999, 20)
        particleNum = particleNum + 1
        runTimer('fire', getRandomFloat(0, 0.7))
    end

    if tag == 'snow' then
        makeLuaSprite('snow'..particleNum, '', getRandomInt(5, 1275), -10)
        setObjectCamera('snow'..particleNum, 'other')
        makeGraphic('snow'..particleNum, 4, 4, 'FFFFFF')
        addLuaSprite('snow'..particleNum, true)
        doTweenY('snowy'..particleNum, 'snow'..particleNum, 725, 20)
        doTweenAngle('snowa'..particleNum, 'snow'..particleNum, 999999, 20)
        particleNum = particleNum + 1
        runTimer('snow', getRandomFloat(0, 0.7))
    end

    if tag == 'manual_load' then
        loadSong(load)
    end

    if tag == 'canSelect' then
        canSelect = true
    end

    if tag == 'music' then
        if not getDataFromSave('TH2L', 'drama') then
            playMusic('ost/main', 0.6, true)
        else
            playMusic('void', 0.1, true)
        end
    end

    if tag == 'canLoad' then
        canLoad = true
    end

    if tag == 'starapp2' then
        if ArewardNumEnd <= ArewardNum then
        

        makeLuaSprite('star'..ArewardNumEnd, 'particles/star', getProperty('reward'..ArewardNumEnd..'.x') - 20, getProperty('reward'..ArewardNumEnd..'.y') - 20)
        setObjectCamera('star'..ArewardNumEnd, 'other')
        addLuaSprite('star'..ArewardNumEnd)
        startTween('starscale'..ArewardNumEnd, 'star'..ArewardNumEnd..'.scale', {x = 0, y = 0}, 0.4, {ease = 'backIn'})
        removeLuaSprite('reward'..ArewardNumEnd)
        ArewardNumEnd = ArewardNumEnd + 1
        
        runTimer('starapp2', getRandomFloat(0.01, 0.2))
        end
    end
end












function onTweenCompleted(tag)

    if tag == 'snowy'..particleDie then
        removeLuaSprite('snow'..particleDie)
        particleDie = particleDie + 1
    end

    if tag == 'firey'..particleDie then
        removeLuaSprite('fire'..particleDie)
        particleDie = particleDie + 1
    end



    if tag == 'text0' then
        setProperty('text0.x', 0)
        setProperty('text0a.x', 1280)
        doTweenX('text0', 'text0', -1280, 20)
        doTweenX('text0a', 'text0a', 0, 20)
    end

    if tag == 'text2' then
        setProperty('text2.x', 0)
        setProperty('text2a.x', 1280)
        doTweenX('text2', 'text2', -1280, 20)
        doTweenX('text2a', 'text2a', 0, 20)
    end

    if tag == 'text3' then
        setProperty('text3.x', 0)
        setProperty('text3a.x', 1280)
        doTweenX('text3', 'text3', -1280, 20)
        doTweenX('text3a', 'text3a', 0, 20)
    end

    if tag == 'sun1a' then
    setProperty('sun1.angle', 0)
    setProperty('sun2.angle', 0)
    setProperty('sun3.angle', 0)
    setProperty('sun4.angle', 0)
    setProperty('sun5.angle', 0)
    setProperty('sun6.angle', 0)
    setProperty('sun7.angle', 0)
    setProperty('sun8.angle', 0)
    setProperty('sun9.angle', 0)
    setProperty('sun10.angle', 0)
    setProperty('sun11.angle', 0)
    setProperty('sun12.angle', 0)
    setProperty('sun13.angle', 0)
    doTweenAngle('sun1a', 'sun1', 180, 5)
    doTweenAngle('sun2a', 'sun2', 180, 5)
    doTweenAngle('sun3a', 'sun3', 180, 5)
    doTweenAngle('sun4a', 'sun4', 180, 5)
    doTweenAngle('sun5a', 'sun5', 180, 5)
    doTweenAngle('sun6a', 'sun6', 180, 5)
    doTweenAngle('sun7a', 'sun7', 180, 5)
    doTweenAngle('sun8a', 'sun8', 180, 5)
    doTweenAngle('sun9a', 'sun9', 180, 5)
    doTweenAngle('sun10a', 'sun10', 180, 5)
    doTweenAngle('sun11a', 'sun11', 180, 5)
    doTweenAngle('sun12a', 'sun12', 180, 5)
    doTweenAngle('sun13a', 'sun13', 180, 5)

    setProperty('sun1.x', 20)
    setProperty('sun2.x', 106 + 20)
    setProperty('sun3.x', 212 + 20)
    setProperty('sun4.x', 318 + 20)
    setProperty('sun5.x', 424 + 20)
    setProperty('sun6.x', 530 + 20)
    setProperty('sun7.x', 636 + 20)
    setProperty('sun8.x', 742 + 20)
    setProperty('sun9.x', 848 + 20)
    setProperty('sun10.x', 954 + 20)
    setProperty('sun11.x', 1060 + 20)
    setProperty('sun12.x', 1166 + 20)
    setProperty('sun13.x', -106 + 20)

    doTweenX('sun1', 'sun1', 106 + 20, 5)
    doTweenX('sun2', 'sun2', 212 + 20, 5)
    doTweenX('sun3', 'sun3', 318 + 20, 5)
    doTweenX('sun4', 'sun4', 424 + 20, 5)
    doTweenX('sun5', 'sun5', 530 + 20, 5)
    doTweenX('sun6', 'sun6', 636 + 20, 5)
    doTweenX('sun7', 'sun7', 742 + 20, 5)
    doTweenX('sun8', 'sun8', 848 + 20, 5)
    doTweenX('sun9', 'sun9', 954 + 20, 5)
    doTweenX('sun10', 'sun10', 1060 + 20, 5)
    doTweenX('sun11', 'sun11', 1166 + 20, 5)
    doTweenX('sun12', 'sun12', 1166 + 106 + 20, 5)
    doTweenX('sun13', 'sun13', 0 + 20, 5)
    end

    if tag == 'th2l1' then
        setProperty('th2l1.x', 20 - 280)
        doTweenX('th2l1', 'th2l1', 1140 + 280, 36)
    end

    if tag == 'th2l2a' then
        setProperty('th2l2.x', 20 - 280)
        doTweenX('th2l2a', 'th2l2', 1140 + 280, 36)
    end

    if tag == 'th2l3a' then
        setProperty('th2l3.x', 20 - 280)
        doTweenX('th2l3a', 'th2l3', 1140 + 280, 36)
    end

    if tag == 'th2l4a' then
        setProperty('th2l4.x', 20 - 280)
        doTweenX('th2l4a', 'th2l4', 1140 + 280, 36)
    end

    if tag == 'th2l5a' then
        setProperty('th2l5.x', 20 - 280)
        doTweenX('th2l5a', 'th2l5', 1140 + 280, 36)
    end

    if tag == 'th2l6a' then
        setProperty('th2l6.x', 20 - 280)
        doTweenX('th2l6a', 'th2l6', 1140 + 280, 36)
    end

if tag == 'mei_sx1' then
        doTweenX('mei_sx2', 'mei.scale', 1, 2, 'sineInOut')
        doTweenY('mei_sy', 'mei.scale', 1, 3, 'sineInOut')
        doTweenY('mei_y', 'mei', 0, 3, 'sineInOut')
    end

    if tag == 'mei_sx2' then
        doTweenX('mei_sx1', 'mei.scale', 0.99, 3, 'sineInOut')
        doTweenY('mei_sy', 'mei.scale', 1.01, 2, 'sineInOut')
        doTweenY('mei_y', 'mei', -3, 3, 'sineInOut')
    end

    if hover == nil then 
        hover = ''
    end

    if tag == hover..'X1' then
        doTweenX(hover..'X2', hover..'_hover.scale', 1.15, 0.4, 'sineIn')
        doTweenY(hover..'Y2', hover..'_hover.scale', 1.25, 0.4, 'sineIn')
    end

    if tag == hover..'X2' then
        doTweenX(hover..'X1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
        doTweenY(hover..'Y1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
    end

    if tag == hover..'C1' then
        doTweenColor(hover..'C2', hover..'_hover', 'FFFFFF', 0.6, 'sineIn')
    end

    if tag == hover..'C2' then
        doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
    end

    if tag == hover..'C1T' then
        doTweenColor(hover..'C2T', hover..'_txt', 'FFFFFF', 0.6, 'sineIn')
    end

    if tag == hover..'C2T' then
        doTweenColor(hover..'C1T', hover..'_txt', accent, 0.6, 'sineIn')
    end

end






















function onUpdate()

setProperty('static.flipX', getRandomBool(50))
setProperty('static.flipY', getRandomBool(50))

if getDataFromSave('TH2L', 'keys') < 10 then
    setTextString('ktbg', '00')
elseif getDataFromSave('TH2L', 'keys') >= 10 and getDataFromSave('TH2L', 'keys') < 100 then
    setTextString('ktbg', '0')
end

setProperty('keys_txt.x', getProperty('ktbg.x') + getProperty('ktbg.width') - 3)

if keyboardJustPressed('F6') then
    ArewardAnim(getProperty('keys.x') + 50, 40, 'key')
    playSound('coins')
    setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') + 5)
end

if keyboardJustPressed('F7') then
    ArewardAnim(getProperty('discs.x') + 50, 40, 'disc')
    playSound('coins')
    setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') + 50)
end

if keyboardJustPressed('F8') then
    ArewardAnim(getProperty('coins.x') + 50, 40, 'coin')
    playSound('coins')
    setDataFromSave('TH2L', 'coins', getDataFromSave('TH2L', 'coins') + 50)
end



changeDiscordPresence('In the Main Menu', 'Discs: '..getDataFromSave('TH2L', 'discs'), '', false, false, 'main')

setTextString('curTime', os.date("%x | %I:%M"))

----------------- BASICO
    if keyboardJustPressed('F11') then
        playSound('MENUSOUNDS/menu_LevelsSlide', 1)

        if menu == 0 then
        setProperty('black.alpha', 1)
        doTweenAlpha('black', 'black', 0, 0.5)
        end

        if getPropertyFromClass('openfl.Lib', 'application.window.fullscreen') then
            setPropertyFromClass('openfl.Lib', 'application.window.fullscreen', false)
        else
            setPropertyFromClass('openfl.Lib', 'application.window.fullscreen', true)
        end
    end








    if mouseClicked('left') and getProperty('cursor.scale.x') ~= 0.9 then
        doTweenX('cursorX', 'cursor.scale', 0.9, 0.1, 'backOut')
        doTweenY('cursorY', 'cursor.scale', 0.9, 0.1, 'backOut')
    end

    if mouseReleased('left') and getProperty('cursor.scale.x') ~= 1 then
        accept = true
        playSound('MENUSOUNDS/click_Release', 1)
        doTweenX('cursorX', 'cursor.scale', 1, 0.4, 'bounceOut')
        doTweenY('cursorY', 'cursor.scale', 1, 0.4, 'bounceOut')
        setProperty('press.x', getProperty('cursor.x') - 38)
        setProperty('press.y', getProperty('cursor.y') - 35)
        playAnim('press', 'anim', true)
    end

    if anyGamepadJustPressed('A') then
        accept = true
    end

    if keyboardJustPressed('Z') then
        accept = true
    end

    if keyboardJustPressed('ENTER') then
        accept = true
    end



        if mousePos ~= getMouseX('other') then
            setProperty('cursor.alpha', 1)
            input = 0
            mousePos = getMouseX('other')
        end

        if input == 0 then
            setProperty('cursor.x', getMouseX('other'))
            setProperty('cursor.y', getMouseY('other'))
        end

        if gamepadAnalogX(0, true) == -1 and canSelect then
            menuPosition('left')
            canSelect = false
            runTimer('canSelect', 0.1)
            setProperty('cursor.alpha', 0)
            input = 2
        end

        if gamepadAnalogX(0, true) == 1 and canSelect then
            menuPosition('right')
            canSelect = false
            runTimer('canSelect', 0.1)
            setProperty('cursor.alpha', 0)
            input = 2
        end

        if gamepadAnalogY(0, true) == -1 and canSelect then
            menuPosition('up')
            canSelect = false
            runTimer('canSelect', 0.1)
            setProperty('cursor.alpha', 0)
            input = 2
        end

        if gamepadAnalogY(0, true) == 1 and canSelect then
            menuPosition('down')
            canSelect = false
            runTimer('canSelect', 0.1)
            setProperty('cursor.alpha', 0)
            input = 2
        end

        if keyboardJustPressed('RIGHT') and canSelect then
            setProperty('cursor.alpha', 0)
            input = 1
            menuPosition('right')
            canSelect = false
            runTimer('canSelect', 0.1)
        end

        if keyboardJustPressed('LEFT') and canSelect then
            setProperty('cursor.alpha', 0)
            input = 1
            menuPosition('left')
            canSelect = false
            runTimer('canSelect', 0.1)
        end

        if keyboardJustPressed('UP') and canSelect then
            setProperty('cursor.alpha', 0)
            input = 1
            menuPosition('up')
            canSelect = false
            runTimer('canSelect', 0.1)
        end

        if keyboardJustPressed('DOWN') and canSelect then
            setProperty('cursor.alpha', 0)
            input = 1
            menuPosition('down')
            canSelect = false
            runTimer('canSelect', 0.1)
        end


        if getProperty('cursor.x') > 1248 then
            cancelTween('cursorMX')
            setProperty('cursor.x', 1248)
        end

        if getProperty('cursor.x') < 0 then
            cancelTween('cursorMX')
            setProperty('cursor.x', 0)
        end

        if getProperty('cursor.y') > 682 then
            cancelTween('cursorMY')
            setProperty('cursor.y', 682)
        end

        if getProperty('cursor.y') < 0 then
            cancelTween('cursorMY')
            setProperty('cursor.y', 0)
        end





    if keyboardJustPressed('R') then
        restartSong()
    end



    if not getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
        if mouseOverlaps('play', 'camOther') and menu == 0 then -- PLAY BUTTOM
            if hover ~= 'play' then
                hover = 'play' 
                playSound('MENUSOUNDS/menu_scroll', 1)
                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenX(hover..'X', 'play_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y', 'play_hover.scale', 1, 0.3, 'circOut')
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
            end
        else
            setProperty('play_hover.alpha', 0)
            if hover == 'play' then
                hover = 'empty'
            end
        end
    end




    if getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
        if mouseOverlaps('unlock', 'camOther') and menu == 0 then -- UNLOCK SONG BUTTOM
            if hover ~= 'unlock' then

                setObjectOrder('diff', getObjectOrder('unlock_hover') - 1)
                setObjectOrder('diff_txt', getObjectOrder('unlock_hover') - 1)
                setObjectOrder('time', getObjectOrder('unlock_hover') - 1)
                setObjectOrder('time_txt', getObjectOrder('unlock_hover') - 1)

                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'unlock'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_txt.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                doTweenColor(hover..'C1T', hover..'_txt', accent, 0.6, 'sineIn')
            end
        else
                setProperty('unlock_hover.alpha', 0)
                setProperty('unlock_txt.color', 0xFFFFFF)
            if hover == 'unlock' then
                hover = ''
            end
        end
    end


        if mouseOverlaps('prev', 'camOther') and menu == 0 then -- PREV SONG BUTTOM
            if hover ~= 'prev' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'prev'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                setProperty(hover..'_icon.color', 0x000000)
            end
        else
                setProperty('prev_hover.alpha', 0)
                setProperty('prev_icon.color', 0xFFFFFF)
            if hover == 'prev' then
                hover = ''
            end
        end




        if mouseOverlaps('next', 'camOther') and menu == 0 then -- NEXT SONG BUTTOM
            if hover ~= 'next' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'next'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                setProperty(hover..'_icon.color', 0x000000)
            end
        else
                setProperty('next_hover.alpha', 0)
                setProperty('next_icon.color', 0xFFFFFF)
            if hover == 'next' then
                hover = ''
            end
        end


        if mouseOverlaps('quit', 'camOther') and menu == 0 then -- QUIT BUTTOM
            if hover ~= 'quit' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'quit'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFF3434)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenX(hover..'X1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                setProperty(hover..'_icon.color', 0x000000)
            end
        else
                setProperty('quit_hover.alpha', 0)
                setProperty('quit_icon.color', 0xFFFFFF)
            if hover == 'quit' then
                hover = ''
            end
        end



        if mouseOverlaps('manual', 'camOther') and menu == 0 then -- MANUAL BUTTOM
            if hover ~= 'manual' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'manual'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                setProperty(hover..'_icon.color', 0x000000)
            end
        else
                setProperty('manual_hover.alpha', 0)
                setProperty('manual_icon.color', 0xFFFFFF)
            if hover == 'manual' then
                hover = 'empty'
            end
        end


        if mouseOverlaps('settings', 'camOther') and menu == 0 then -- SETTINGS BUTTOM
            if hover ~= 'settings' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'settings'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1.05, 0.3, 'circOut')
                setProperty(hover..'_icon.color', 0x000000)
            end
        else
                setProperty('settings_hover.alpha', 0)
                setProperty('settings_icon.color', 0xFFFFFF)
            if hover == 'settings' then
                hover = 'empty'
            end
        end








        if mouseOverlaps('shop', 'camOther') and menu == 0 then -- SHOP BUTTOM
            if hover ~= 'shop' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'shop'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('shop_hover.alpha', 0)
                setTextColor('shop_txt', 'FFFFFF')
            if hover == 'shop' then
                hover = 'empty'
            end
        end


        if mouseOverlaps('team', 'camOther') and menu == 0 then -- TEAM BUTTOM
            if hover ~= 'team' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'team'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('team_hover.alpha', 0)
                setTextColor('team_txt', 'FFFFFF')
            if hover == 'team' then
                hover = 'empty'
            end
        end


        if mouseOverlaps('gacha', 'camOther') and menu == 0 then -- GACHA BUTTOM
            if hover ~= 'gacha' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'gacha'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('gacha_hover.alpha', 0)
                setTextColor('gacha_txt', 'FFFFFF')
            if hover == 'gacha' then
                hover = 'empty'
            end
        end

        if os.date("%d") ~= getDataFromSave('TH2L', 'date') and mouseOverlaps('mailnew', 'camOther') and menu == 0 then -- MAIL BUTTON
            if hover ~= 'mailnew' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                doTweenX('mailX', 'mailnew.scale', 1.1, 0.3, 'circOut')
                doTweenY('mailY', 'mailnew.scale', 1.1, 0.3, 'circOut')
                hover = 'mailnew'
            end
        else
            doTweenX('mailX', 'mailnew.scale', 1, 0.3, 'circOut')
            doTweenY('mailY', 'mailnew.scale', 1, 0.3, 'circOut')
            if hover == 'mailnew' then
                hover = 'empty'
            end
        end


        if mouseOverlaps('kofi', 'camOther') and menu == 0 then -- KO-FI BUTTON
            if hover ~= 'kofi' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                doTweenX('kofiX', 'kofi.scale', 0.139, 0.3, 'expoOut')
                doTweenY('kofiY', 'kofi.scale', 0.139, 0.3, 'expoOut')
                hover = 'kofi'
            end
        else
            doTweenX('kofiX', 'kofi.scale', 0.125, 0.3, 'expoOut')
            doTweenY('kofiY', 'kofi.scale', 0.125, 0.3, 'expoOut')
            if hover == 'kofi' then
                hover = 'empty'
            end
        end



        if not getDataFromSave('TH2L', 'cc-check') and mouseOverlaps('specials', 'camOther') and menu == 0 then -- SPECIALS BUTTOM
            if hover ~= 'specials' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'specials'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y', hover..'_hover.scale', 1, 0.3, 'circOut')
            end
        else
                setProperty('specials_hover.alpha', 0)
            if hover == 'specials' then
                hover = ''
            end
        end


        if mouseOverlaps('ok', 'camOther') and menu == 1 and popup == 'specials' then -- GACHA BUTTOM
            if hover ~= 'ok' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'ok'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('ok_hover.alpha', 0)
                setTextColor('ok_txt', 'FFFFFF')
            if hover == 'ok' then
                hover = 'empty'
            end
        end




        if mouseOverlaps('basics', 'camOther') and menu == 1 and popup ~= 'specials' then -- BASICS SECTION
            if hover ~= 'basics' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'basics'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('basics_hover.alpha', 0)
                setTextColor('basics_txt', 'FFFFFF')
            if hover == 'basics' then
                hover = 'empty'
            end
        end

        if mouseOverlaps('combat', 'camOther') and menu == 1 and popup ~= 'specials' then -- COMBAT SECTION
            if hover ~= 'combat' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'combat'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('combat_hover.alpha', 0)
                setTextColor('combat_txt', 'FFFFFF')
            if hover == 'combat' then
                hover = 'empty'
            end
        end

        if mouseOverlaps('mechanics', 'camOther') and menu == 1 and popup ~= 'specials' then -- TRICKS SECTION
            if hover ~= 'mechanics' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'mechanics'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('mechanics_hover.alpha', 0)
                setTextColor('mechanics_txt', 'FFFFFF')
            if hover == 'mechanics' then
                hover = 'empty'
            end
        end

        if mouseOverlaps('practice', 'camOther') and menu == 1 and popup ~= 'specials' then -- TRAIN SONG
            if hover ~= 'practice' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'practice'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('practice_hover.alpha', 0)
                setTextColor('practice_txt', 'FFFFFF')
            if hover == 'practice' then
                hover = 'empty'
            end
        end

        if mouseOverlaps('close', 'camOther') and menu == 1 and popup ~= 'specials' then -- CLOSE BUTTOM
            if hover ~= 'close' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'close'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setTextColor(hover..'_txt', '000000')
            end
        else
                setProperty('close_hover.alpha', 0)
                setTextColor('close_txt', 'FFFFFF')
            if hover == 'close' then
                hover = 'empty'
            end
        end

        if mouseOverlaps('prevpage', 'camOther') and menu == 1 and popup ~= 'specials' and getProperty('prevpage.alpha') == 1 then -- PREVPAGE BUTTOM
            if hover ~= 'prevpage' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'prevpage'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setProperty('prevpage_icon.color', 0x000000)
            end
        else
                setProperty('prevpage_hover.alpha', 0)
                setProperty('prevpage_icon.color', 0xFFFFFF)
            if hover == 'prevpage' then
                hover = ''
            end
        end

        if mouseOverlaps('nextpage', 'camOther') and menu == 1 and popup ~= 'specials' and getProperty('nextpage.alpha') == 1 then -- PREVPAGE BUTTOM
            if hover ~= 'nextpage' then
                playSound('MENUSOUNDS/menu_scroll', 1)
                hover = 'nextpage'

                setProperty(hover..'_hover.alpha', 1)
                setProperty(hover..'_hover.color', 0xFFFFFF)
                setProperty(hover..'_hover.scale.x', 1.1)
                setProperty(hover..'_hover.scale.y', 1.1)
                doTweenColor(hover..'C1', hover..'_hover', accent, 0.6, 'sineIn')
                doTweenX(hover..'X1', hover..'_hover.scale', 1, 0.3, 'circOut')
                doTweenY(hover..'Y1', hover..'_hover.scale', 1, 0.3, 'circOut')
                setProperty('nextpage_icon.color', 0x000000)
            end
        else
                setProperty('nextpage_hover.alpha', 0)
                setProperty('nextpage_icon.color', 0xFFFFFF)
            if hover == 'nextpage' then
                hover = ''
            end
        end





if not getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
if hover == 'play' and accept then
    if song == 0 then
        load = singer..' erazor'
    elseif song == 1 then
        load = singer..' darken'
    elseif song == 2 then
        load = singer..' overshadow'
    elseif song == 3 then
        load = singer..' relevant'
    elseif song == 4 then
        load = singer..' revamped'
    elseif song == 5 then
        load = singer..' re-train'
    end
    setDataFromSave('TH2L', 'drama', false)

    if canLoad then
    onTransition()
    end
end
end

if getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
if hover == 'unlock' and accept then

    if getDataFromSave('TH2L', 'discs') < price then -- price
    badPoints = 1
    end

    if requiredSong ~= '' then
        if getDataFromSave('TH2L', singer..' '..requiredSong) < requiredRank then
            badPoints = 1
        end
    end

    if requiredChar ~= '' then
        if getDataFromSave('TH2L', 'lock-'..requiredChar) then
            badPoints = 1
        end
    end

    if requiredAct == 1 then
        if getDataFromSave('TH2L', singer..' erazor') < requiredActRank then
            badPoints = 1
        elseif getDataFromSave('TH2L', singer..' darken') < requiredActRank then
            badPoints = 1
        elseif getDataFromSave('TH2L', singer..' darken') < requiredActRank then
            badPoints = 1
        end
    end

    if badPoints == 0 then
        purchased()
    elseif badPoints == 1 then
        playSound('MENUSOUNDS/menu_btn_Locked', 1)
    end
end
end




if hover == 'next' and accept then
    playSound('MENUSOUNDS/menu_accept', 1)
    onChangeSong(1)
end

if hover == 'prev' and accept then
    playSound('MENUSOUNDS/menu_accept', 1)
    onChangeSong(0)
end

if hover == 'shop' and accept then
    playSound('MENUSOUNDS/menu_accept', 1)
    load = 'shop'

    if canLoad then
    onTransition()
    end
end

if hover == 'gacha' and accept then
    playSound('MENUSOUNDS/menu_accept', 1)
    load = 'gacha'

    if canLoad then
    onTransition()
    end
end

if hover == 'team' and accept then
    playSound('MENUSOUNDS/menu_accept', 1)
    

    if canLoad then
    canLoad = false
    cameraFade('other', '000000', 0.9, true)
    doTweenAngle('camOthera', 'camOther', -5, 0.9, 'expoIn')
    doTweenZoom('camOtherz', 'camOther', 1.5, 0.9, 'expoIn')
    load = 'team'
    soundFadeOut(_, 0.3, 0)
    runTimer('manual_load', 1.1)
    end
end


if hover == 'settings' and accept then
    playSound('MENUSOUNDS/menu_accept', 1)
    openOptions()
end

if hover == 'info' and accept then
    playSound('MENUSOUNDS/menu_btn_About', 1)
end

if hover == 'quit' and accept then
    playSound('MENUSOUNDS/menu_Back', 1)
    load = 'begin'

    if canLoad then
    onTransition()
    end
end

if os.date("%d") ~= getDataFromSave('TH2L', 'date') and hover == 'mailnew' and accept then
    setDataFromSave('TH2L', 'date', os.date("%d"))
    setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') + 3)
    setTextString('keys_txt', getDataFromSave('TH2L', 'keys'))
    removeLuaSprite('mailnew')
    removeLuaSprite('mail_dot')
    playSound('coins', 1)
    ArewardAnim(215, 50, 'key')
    ArewardAnim(215, 50, 'key')
    ArewardAnim(215, 50, 'key')

    if getDataFromSave('TH2L', 'keys') > 999 then
        setDataFromSave('TH2L', 'keys', 999)
    end
end


if hover == 'kofi' and accept then
    if not getDataFromSave('TH2L', 'kofi-check') then
        playSound('coins')
        setDataFromSave('TH2L', 'kofi-check', true)
        setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') + 3)
        setTextString('keys_txt', getDataFromSave('TH2L', 'keys'))
        ArewardAnim(600, 50, 'key')
        ArewardAnim(600, 50, 'key')
        ArewardAnim(600, 50, 'key')
        flushSaveData('TH2L')
    end
    loadURL('https://ko-fi.com/thwlbpm')
end

if not getDataFromSave('TH2L', 'cc-check') and hover == 'specials' and accept then
    playSound('MENUSOUNDS/menu_btn_About')
    onPopup('specials', 1)
    setDataFromSave('TH2L', 'cc-check', true)
    removeLuaSprite('specials')
    removeLuaSprite('specials_hover')

end

if hover == 'manual' and accept then
    removeLuaSprite('manual_dot')
    setDataFromSave('TH2L', 'main-manual', false)
    playSound('MENUSOUNDS/menu_btn_About')
    onPopup('manual', 1)
end

if hover == 'basics' and accept then
    playSound('MENUSOUNDS/menu_btn_About')
    onPopup('basics', 1)
end

if hover == 'combat' and accept then
    playSound('MENUSOUNDS/menu_btn_About')
    onPopup('combat', 1)
end

if hover == 'mechanics' and accept then
    playSound('MENUSOUNDS/menu_btn_About')
    onPopup('tricks', 1)
end

if hover == 'practice' and accept then
    doTweenAlpha('static', 'static', 0, 0.5, 'expoOut')
    doTweenZoom('camOther', 'camOther', 1, 1, 'expoOut')
    playSound('MENUSOUNDS/menu_accept', 1)
    load = 'practice'
    setDataFromSave('TH2L', 'drama', false)

    if canLoad then
    onTransition()
    end
end

if hover == 'ok' and accept and menu == 1 and popup == 'specials' then
    playSound('MENUSOUNDS/menu_accept', 1)
    onPopup('specials', 0)
end

if hover == 'close' and accept and menu == 1 then
    playSound('MENUSOUNDS/menu_Back')
    onPopup('manual', 0)
end

if hover == 'nextpage' and accept and menu == 1 then
    section = section + 1
    playSound('MENUSOUNDS/menu_accept', 1)
    onPopup(popup..'1', 1)
end

if hover == 'prevpage' and accept and menu == 1 then
    section = section - 1
    playSound('MENUSOUNDS/menu_accept', 1)
    onPopup(popup..'1', 1)
end


    accept = false

end

















function onChangeSong(direction)

    setProperty('type.scale.x', 1.06)
    setProperty('type.scale.y', 1.06)
    startTween('type', 'type.scale', {x = 1, y = 1}, 0.4, {ease = 'circOut'})

requiredSong = ''
requiredRank = 0
requiredAct = 0
price = 0
requiredChar = ''
requiredActRank = 0
badPoints = 0

    playSound('MENUSOUNDS/menu_LevelsSlide', 1)
    setProperty('name.x', 841 - 10)
    setProperty('artist.x', 841 - 10)
    setProperty('name.alpha', 0)
    setProperty('artist.alpha', 0)
    doTweenAlpha('namea', 'name', 1, 0.5)
    doTweenAlpha('artista', 'artist', 1, 0.5)
    doTweenX('namex', 'name', 841, 0.5, 'circOut')
    doTweenX('artistx', 'artist', 841, 0.5, 'circOut')

    setProperty('time.alpha', 0)
    doTweenAlpha('time', 'time', 1, 0.3)

    setProperty('time_txt.alpha', 0)
    doTweenAlpha('time_txt', 'time_txt', 1, 0.3)

    setProperty('diff.alpha', 0)
    doTweenAlpha('diff', 'diff', 1, 0.3)

    setProperty('diff_txt.alpha', 0)
    doTweenAlpha('diff_txt', 'diff_txt', 1, 0.3)
    setProperty('unlock_hover.alpha', 0)
    cancelTween('rank')

    if direction == 0 then
        if song > 0 then
            song = song - 1
        elseif song == 0 then
            song = 2
        end

        setProperty('prev.x', 760 - 4 - 10)
        setProperty('prev_hover.x', 760 - 4 - 10)
        setProperty('play.x', 845 - 20)
        setProperty('play_hover.x', 845 - 20)
        setProperty('square2.x', 1220 - 50)
        setProperty('square.x', 820 - 4 - 50)
        setProperty('squarelock.x', 841 - 50)
        setProperty('unlock.x', 845 - 50)
        setProperty('unlock_hover.x', 845 - 50)
        setProperty('unlock_txt.x', 845 - 50)
        setProperty('condition1.x', 860 - 50)
        setProperty('condition2.x', 860 - 50)
        setProperty('condition3.x', 860 - 50)
    end


    if direction == 1 then
        if song < 2 then
            song = song + 1
        elseif song == 2 then
            song = 0
        end

        setProperty('next.x', 1210 - 4 + 10)
        setProperty('next_hover.x', 1210 - 4 + 10)
        setProperty('play.x', 845 + 20)
        setProperty('play_hover.x', 845 + 20)
        setProperty('square2.x', 1220 + 50)
        setProperty('square.x', 820 - 4 + 50)
        setProperty('squarelock.x', 841 + 50)
        setProperty('unlock.x', 845 + 50)
        setProperty('unlock_hover.x', 845 + 50)
        setProperty('unlock_txt.x', 845 + 50)
        setProperty('condition1.x', 860 + 50)
        setProperty('condition2.x', 860 + 50)
        setProperty('condition3.x', 860 + 50)
    end

        doTweenX('play', 'play', 845, 0.3, 'backOut')
        doTweenX('prev', 'prev', 760 - 4, 0.3, 'backOut')
        doTweenX('next', 'next', 1210 - 4, 0.3, 'backOut')
        doTweenX('prev_hover', 'prev_hover', 760 - 4, 0.3, 'backOut')
        doTweenX('play_hover', 'play_hover', 845, 0.3, 'backOut')
        doTweenX('next_hover', 'next_hover', 1210 - 4, 0.3, 'backOut')
        doTweenX('square2', 'square2', 1220, 0.3, 'backOut')
        doTweenX('square', 'square', 820 - 4, 0.3, 'backOut')
        doTweenX('squarelock', 'squarelock', 841, 0.3, 'backOut')
        doTweenX('unlock', 'unlock', 845, 0.3, 'backOut')
        doTweenX('unlock_hover', 'unlock_hover', 845, 0.3, 'backOut')
        doTweenX('unlock_txt', 'unlock_txt', 845, 0.3, 'backOut')
        doTweenX('condition1', 'condition1', 860, 0.3, 'backOut')
        doTweenX('condition2', 'condition2', 860, 0.3, 'backOut')
        doTweenX('condition3', 'condition3', 860, 0.3, 'backOut')




    if song < 3 then
        setTextString('actnum', dialogTable['ACT'] .. '1')
        setTextString('act', dialogTable['ACT_SAVING'])

    elseif song > 2 then
        setTextString('actnum', dialogTable['ACT'] .. '2')
        setTextString('act', dialogTable['ACT_BLINDED'])
    end

    if song == 0 then
        setTextString('name', 'ERAZOR')
        setTextString('diff_txt', dialogTable['DIFF_BASIC'])

        if singer == 'bf' then
            setTextString('time_txt', '2:28')
            setTextString('artist', 'rareblin & eden_essence')

        elseif singer == 'gf' then
            setTextString('time_txt', '2:41')
            setTextString('artist', 'matfunked ft. demonstep, alwk')
        end
        nextSong = 'darken'
    elseif song == 1 then
        setTextString('name', 'DARKEN')
        setTextString('diff_txt', dialogTable['DIFF_NORMAL'])

        conditions = 2
        setTextString('condition1', '1. Erazor "A" Rank')
        setTextString('condition2', '2. 1.500 CDs')
        setTextString('condition3', '...')

        if language == 'ES' then
            setTextString('condition1', '1. Erazor en "A"')
            setTextString('condition2', '2. 1.500 Discos')
            setTextString('condition3', '...')
        end

        price = 1500
        requiredSong = 'erazor'
        requiredRank = 2

        if singer == 'bf' then
            setTextString('time_txt', '?:??')
            setTextString('artist', '???')
        elseif singer == 'gf' then
            setTextString('time_txt', '2:07')
            setTextString('artist', 'alwk ft. matfunked')
        end
        nextSong = 'overshadow'
    elseif song == 2 then
        setTextString('name', 'OVERSHADOW')
        setTextString('diff_txt', dialogTable['DIFF_COMPLEX'])

        if singer == 'bf' then
            setTextString('time_txt', '2:41')
            setTextString('artist', 'maiandraw')
        elseif singer == 'gf' then
            setTextString('time_txt', '2:37')
            setTextString('artist', 'speedz')
        end

        conditions = 2
        setTextString('condition1', '1. Darken "A" Rank')
        setTextString('condition2', '2. 4.000 CDs')
        setTextString('condition3', '...')

        if language == 'ES' then
            setTextString('condition1', '1. Darken en "A"')
            setTextString('condition2', '2. 4.000 Discos')
            setTextString('condition3', '...')
        end

        price = 4000
        requiredSong = 'darken'
        requiredRank = 2
        nextSong = 'relevant'
    elseif song == 3 then
        setTextString('name', 'RELEVANT')
        setTextString('diff_txt', dialogTable['DIFF_NORMAL'])
        if singer == 'bf' then
            setTextString('time_txt', '?:??')
            setTextString('artist', '???')
        elseif singer == 'gf' then
            setTextString('time_txt', '?:??')
            setTextString('artist', '???')
        end

        conditions = 3
        setTextString('condition1', '1. ACT1 "S" Rank')
        setTextString('condition2', '2. 15.000 CDs')
        setTextString('condition3', '3. Mei Unlocked')

        if language == 'ES' then
            setTextString('condition1', '1. ACTO1 en "S"')
            setTextString('condition2', '2. 15.000 Discos')
            setTextString('condition3', '3. Mei Desbloqueada')
        end

        price = 15000
        requiredAct = 1
        requiredActRank = 3
        requiredChar = 'mei'
        nextSong = 'revamped'
    elseif song == 4 then
        setTextString('name', 'REVAMPED')
        setTextString('diff_txt', dialogTable['DIFF_COMPLEX'])

        if singer == 'bf' then
            setTextString('time_txt', '?:??')
            setTextString('artist', '???')
        elseif singer == 'gf' then
            setTextString('time_txt', '?:??')
            setTextString('artist', '???')
        end

        conditions = 2
        setTextString('condition1', '1. Relevant "S" Rank')
        setTextString('condition2', '2. 30.000 CDs')
        setTextString('condition3', '...')

        if language == 'ES' then
            setTextString('condition1', '1. Relevant en "S"')
            setTextString('condition2', '2. 30.000 Discos')
            setTextString('condition3', '...')
        end

        price = 30000
        requiredSong = 'relevant'
        requiredRank = 3
        nextSong = 're-train'
    elseif song == 5 then
        setTextString('name', 'RE-TRAIN')
        setTextString('diff_txt', dialogTable['DIFF_EXPERT'])

        if singer == 'bf' then
            setTextString('time_txt', '?:??')
            setTextString('artist', '???')
        elseif singer == 'gf' then
            setTextString('time_txt', '?:??')
            setTextString('artist', '???')
        end

        conditions = 3
        setTextString('condition1', '1. ACT1 "SSS" Rank')
        setTextString('condition2', '2. Revamped "S" Rank')
        setTextString('condition3', '3. 50.000 CDs')

        if language == 'ES' then
            setTextString('condition1', '1. ACTO1 en "SSS"')
            setTextString('condition2', '2. Revamped en "S"')
            setTextString('condition3', '3. 50.000 Discos')
        end

        price = 50000
        requiredSong = 'revamped'
        requiredAct = 1
        requiredActRank = 5
        requiredRank = 2
        nextSong = 'erazor'
    end

    removeLuaSprite('song2')

    if not getDataFromSave('TH2L', 'lock-'..nextSong) then

    if song < 2 then
        makeLuaSprite('song2', 'luaver/main/song'..song + 1, 1220 + 4, 189)
    else
        makeLuaSprite('song2', 'luaver/main/song0', 1220 + 4, 189)
    end
    setObjectCamera('song2', 'other')
    addLuaSprite('song2')
    if direction == 0 then
        setProperty('song2.x', 1220 + 2 - 50)
    elseif direction == 1 then
        setProperty('song2.x', 1220 + 2 + 50)
    end
    doTweenX('song2', 'song2', 1220 + 4, 0.3, 'backOut')
    end

    playAnim('rank', getDataFromSave('TH2L', singer..' '..string.lower(getTextString('name'))))

    removeLuaSprite('song')
    if getDataFromSave('TH2L', 'ch-'..string.lower(getTextString('name'))) then
        setProperty('mission.alpha', 0); setProperty('mission2.alpha', 1)
    else
        setProperty('mission.alpha', 1); setProperty('mission2.alpha', 0)
    end

    if not getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
        setProperty('condition1.alpha', 0)
        setProperty('condition2.alpha', 0)
        setProperty('condition3.alpha', 0)

        setProperty('rank.alpha', 0)
        doTweenAlpha('ranka', 'rank', 1, 0.37)
        callMethod('rank.scale.set', {1.3, 1.3})
        startTween('ranks', 'rank.scale', {x = 0.7, y = 0.7}, 1, {ease = 'expoOut'})

        cancelTween('unlockC1T')
        cancelTween('unlockC2T')
        setProperty('unlock.alpha', 0)
        setProperty('unlock_hover.alpha', 0)
        setProperty('unlock_txt.alpha', 0)
        setProperty('squarelock.alpha', 0)

        makeLuaSprite('song', 'luaver/main/song'..song, 820, 189)
        setObjectCamera('song', 'other')
        addLuaSprite('song')
        setProperty('song.alpha', 0)
        setProperty('song.scale.x', 1.2)
        setProperty('song.scale.y', 1.2)
        doTweenX('songX', 'song.scale', 1, 0.3, 'circOut')
        doTweenY('songY', 'song.scale', 1, 0.3, 'circOut')
        doTweenAlpha('songA', 'song', 1, 0.3, 'circOut')
        setProperty('play.alpha', 1)

        setProperty('name.y', 390)
        setProperty('artist.y', 444)
        setProperty('time.y', 505 - 10)
        setProperty('time_txt.y', 505 - 10)
        setProperty('diff.y', 520)
        setProperty('diff_txt.y', 520)
    else
        if conditions == 1 then
            setProperty('condition1.alpha', 1)
            setProperty('condition2.alpha', 0.4)
            setProperty('condition3.alpha', 0.4)
        elseif conditions == 2 then
            setProperty('condition1.alpha', 1)
            setProperty('condition2.alpha', 1)
            setProperty('condition3.alpha', 0.4)
        elseif conditions == 3 then
            setProperty('condition1.alpha', 1)
            setProperty('condition2.alpha', 1)
            setProperty('condition3.alpha', 1)
        end
        setProperty('unlock.alpha', 1)
        setProperty('unlock_txt.alpha', 1)
        setProperty('squarelock.alpha', 1)

        setProperty('mission.alpha', 0)
        setProperty('mission2.alpha', 0)
        setProperty('play.alpha', 0)
        setProperty('play_hover.alpha', 0)
        setProperty('rank.alpha', 0)
        setProperty('name.y', 207)
        setProperty('artist.y', 260)
        setProperty('time.y', 300)
        setProperty('time_txt.y', 300)
        setProperty('diff.y', 324)
        setProperty('diff_txt.y', 324)
    end





end


function purchased()
    setDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name')), false)
    setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') - price)
    setTextString('discs_txt', getDataFromSave('TH2L', 'discs'))
    playSound('money')
    onChangeSong(2)
    flushSaveData('TH2L')
end


function onTransition()
    canLoad = false
    soundFadeOut(_, 0.3, 0)
    runTimer('manual_load', 0.5)
end


function mouseOverlaps(obj, camera)
    mX = getProperty('cursor.x')
    mY = getProperty('cursor.y')
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
end


function ArewardAnim(x, y, image)
    ArewardNum = ArewardNum + 1

    makeAnimatedLuaSprite('reward'..ArewardNum, image, x, y)
    scaleObject('reward'..ArewardNum, 0.7, 0.7)
    addAnimationByPrefix('reward'..ArewardNum, 'anim', image..' idle', 15, true)
    setObjectCamera('reward'..ArewardNum, 'other')
    addLuaSprite('reward'..ArewardNum)

    doTweenY('rewardy'..ArewardNum, 'reward'..ArewardNum, getProperty('reward'..ArewardNum..'.y') + getRandomInt(-140, 140), 0.7, 'circOut')
    doTweenX('rewardx'..ArewardNum, 'reward'..ArewardNum, getProperty('reward'..ArewardNum..'.x') + getRandomInt(-140, 140), 0.7, 'circOut')

    runTimer('starapp2', 0.7)
end



function onPopup(name, anim)

    if name == 'specials' then
        popup = 'specials'
        setTextString('pop_title', 'Upcoming Feature!')
        setTextString('pop_txt', "Cyber Cycle, the infinite survival mode, is gone! I'm sorry I didn't get this in on time! I've come up with a lot of ideas I'd like to work on with more time.")
        makeLuaSprite('popimage', 'luaver/main/image1', 688, getProperty('pop-up.y') + 16)
        setProperty('ok.alpha', 1)
        setProperty('ok_txt.alpha', 1)
    elseif name == 'manual' then
        popup = 'manual'
        section = 1
        setTextString('pop_title', 'Manual')
        setTextString('pop_txt', "Hi, User! Welcome to TH2L, Read this little manual i did if you have any doubts about how to explore the interfaces or how mechanics work!")
        makeLuaSprite('popimage', 'luaver/main/image2', 688, getProperty('pop-up.y') + 16)
        page = 1 
        totalpages = 1
    elseif name == 'basics' then
        popup = 'basics'
        section = 2
        setTextString('pop_title', 'The Basics')
        setTextString('pop_txt', "During the game you will get a certain amount of coins and CDs according to your performance, and when you defeat enemies you will get keys depending on their difficulty.")
        makeLuaSprite('popimage', 'luaver/main/image3', 688, getProperty('pop-up.y') + 16)
        page = 1
        totalpages = 6
    elseif name == 'basics1' and section == 2 then
        popup = 'basics'
        setTextString('pop_title', 'The Basics')
        setTextString('pop_txt', "During the game you will get a certain amount of coins and CDs according to your performance, and when you defeat enemies you will get keys depending on their difficulty.")
        makeLuaSprite('popimage', 'luaver/main/image3', 688, getProperty('pop-up.y') + 16)
        page = 1
        totalpages = 6
    elseif name == 'basics1' and section == 3 then
        popup = 'basics'
        setTextString('pop_title', 'Unlock Songs')
        setTextString('pop_txt', "To advance, you'll have to meet the requirements for each song and then purchase them with CDs. This usually requires a minimum rank in previous songs.")
        makeLuaSprite('popimage', 'luaver/main/image4', 688, getProperty('pop-up.y') + 16)
        page = 2
        totalpages = 6
    elseif name == 'basics1' and section == 4 then
        popup = 'basics'
        setTextString('pop_title', 'Ranks')
        setTextString('pop_txt', "The amount of coins and CDs you get will depend largely on the score you get to complete the song, so be sure to stay consistent in the fight!")
        makeLuaSprite('popimage', 'luaver/main/image5', 688, getProperty('pop-up.y') + 16)
        page = 3
        totalpages = 6
    elseif name == 'basics1' and section == 5 then
        popup = 'basics'
        setTextString('pop_title', 'Final Ranks')
        setTextString('pop_txt', "There are two maximum ranks: C+, and O+ which is the same but can only be obtained by not missing arrows and not taking damage during the fight.")
        makeLuaSprite('popimage', 'luaver/main/image6', 688, getProperty('pop-up.y') + 16)
        page = 4
        totalpages = 6
    elseif name == 'basics1' and section == 6 then
        popup = 'basics'
        setTextString('pop_title', 'Team Stats')
        setTextString('pop_txt', "In each fight, your team will gain XP (based on your rank). Check back regularly to boost their skills with CDs; this is very useful if you want to defeat stronger enemies.")
        makeLuaSprite('popimage', 'luaver/main/image7', 688, getProperty('pop-up.y') + 16)
        page = 5
        totalpages = 6
    elseif name == 'basics1' and section == 7 then
        popup = 'basics'
        setTextString('pop_title', 'The Gachapon')
        setTextString('pop_txt', "To unlock new acts, you'll also need to unlock new fighters. Use your coins in gachapon to get items, recolors, pets, and new characters! Good luck!")
        makeLuaSprite('popimage', 'luaver/main/image8', 688, getProperty('pop-up.y') + 16)
        page = 6
        totalpages = 6

    elseif name == 'combat' then
        popup = 'combat'
        section = 2
        setTextString('pop_title', 'Sing & Fight')
        setTextString('pop_txt', "The singer heals his fighter, and the fighter defends the singer and defeats the opponent; the main rule of dependency in TH2L.")
        makeLuaSprite('popimage', 'luaver/main/image9', 688, getProperty('pop-up.y') + 16)
        page = 1
        totalpages = 6
    elseif name == 'combat1' and section == 2 then
        popup = 'combat'
        setTextString('pop_title', 'Sing & Fight')
        setTextString('pop_txt', "The singer heals his fighter, and the fighter defends the singer and defeats the opponent; the main rule of dependency in TH2L.")
        makeLuaSprite('popimage', 'luaver/main/image9', 688, getProperty('pop-up.y') + 16)
        page = 1
        totalpages = 6
    elseif name == 'combat1' and section == 3 then
        popup = 'combat'
        setTextString('pop_title', 'Ultimate Attack')
        setTextString('pop_txt', "Fighters have a Ultimate Attack. To charge it, perform <Style Moves> (Perfect Block, Switch Block, Stun and Parry). I'll cover them in more detail in <Tricks>.")
        makeLuaSprite('popimage', 'luaver/main/image10', 688, getProperty('pop-up.y') + 16)
        page = 2
        totalpages = 6
    elseif name == 'combat1' and section == 4 then
        popup = 'combat'
        setTextString('pop_title', 'Seiko')
        setTextString('pop_txt', "Seiko is one of the first sequential-style fighter available, you need to follow a specific combo (Basic + Basic + Secondary + Secondary + Special)")
        makeLuaSprite('popimage', 'luaver/main/image11', 688, getProperty('pop-up.y') + 16)
        page = 3
        totalpages = 6
    elseif name == 'combat1' and section == 5 then
        popup = 'combat'
        setTextString('pop_title', "Seiko's Book")
        setTextString('pop_txt', "The special attack has two variants: quick and charged. Find the right moment and hold the special button to perform a heavy attack that will do more damage!")
        makeLuaSprite('popimage', 'luaver/main/image12', 688, getProperty('pop-up.y') + 16)
        page = 4
        totalpages = 6
    elseif name == 'combat1' and section == 6 then
        popup = 'combat'
        setTextString('pop_title', "Mei Marley")

        if not getDataFromSave('TH2L', 'lock-mei') then
            setTextString('pop_txt', "Mei is the first S-rank and perpetual-style character. She's isn't combo-driven, and her mechanics change to that of a tennis ball, which you'll hit accurately to double your damage.")
            makeLuaSprite('popimage', 'luaver/main/image13', 688, getProperty('pop-up.y') + 16)
        else
            setTextString('pop_txt', "Unlock Mei Marley to read this page.")
            makeLuaSprite('popimage', 'luaver/main/image-lock', 688, getProperty('pop-up.y') + 16)
        end
        page = 5
        totalpages = 6
    elseif name == 'combat1' and section == 7 then
        popup = 'combat'
        setTextString('pop_title', "Ball & Parry")

        if not getDataFromSave('TH2L', 'lock-mei') then
            setTextString('pop_txt', "Mei's most important mechanic is Parrying, so make sure you master it. Throw a ball one beat after the enemy sets up, and hit just as they throw the punch.")
            makeLuaSprite('popimage', 'luaver/main/image14', 688, getProperty('pop-up.y') + 16)
        else
            setTextString('pop_txt', "Unlock Mei Marley to read this page.")
            makeLuaSprite('popimage', 'luaver/main/image-lock', 688, getProperty('pop-up.y') + 16)
        end
        page = 6
        totalpages = 6
    elseif name == 'tricks' then
        popup = 'tricks'
        section = 2
        setTextString('pop_title', 'Perfect Block')
        setTextString('pop_txt', "Block precisely at the exact moment the enemy throws the blow. Your rank will increase, you'll take less damage, and your next hit will be a guaranteed critical hit!")
        makeLuaSprite('popimage', 'luaver/main/image15', 688, getProperty('pop-up.y') + 16)
        page = 1
        totalpages = 4
    elseif name == 'tricks1' and section == 2 then
        popup = 'tricks'
        setTextString('pop_title', 'Perfect Block')
        setTextString('pop_txt', "Block precisely at the exact moment the enemy throws the blow. Your rank will increase, you'll take less damage, and your next hit will be a guaranteed critical hit!")
        makeLuaSprite('popimage', 'luaver/main/image15', 688, getProperty('pop-up.y') + 16)
        page = 1
        totalpages = 4
    elseif name == 'tricks1' and section == 3 then
        popup = 'tricks'
        setTextString('pop_title', 'Switch Block')
        setTextString('pop_txt', "Instead of blocking, switch characters at the right moment to perform a Switch Block. You won't take damage, and your special attack will fully charge! (it has cooldown)")
        makeLuaSprite('popimage', 'luaver/main/image16', 688, getProperty('pop-up.y') + 16)
        page = 2
        totalpages = 4
    elseif name == 'tricks1' and section == 4 then
        popup = 'tricks'
        setTextString('pop_title', 'Combo Master')
        setTextString('pop_txt', "To master Seiko's gameplay, make sure you always have your special charged and perform it just before the enemy attacks. You'll avoid all types of damage, including projectiles.")
        makeLuaSprite('popimage', 'luaver/main/image17', 688, getProperty('pop-up.y') + 16)
        page = 3
        totalpages = 4
    elseif name == 'tricks1' and section == 5 then
        popup = 'tricks'
        setTextString('pop_title', 'Projectile Collision')
        if not getDataFromSave('TH2L', 'lock-mei') then
            setTextString('pop_txt', "Can't parry projectiles? Too busy doing Mei's special attack? Try throwing a ball when the enemy throws the projectile to collide with it.")
            makeLuaSprite('popimage', 'luaver/main/image18', 688, getProperty('pop-up.y') + 16)
        else
            setTextString('pop_txt', "Unlock Mei Marley to read this page.")
            makeLuaSprite('popimage', 'luaver/main/image-lock', 688, getProperty('pop-up.y') + 16)
        end
        page = 4
        totalpages = 4
    end


    if name ~= 'specials' then
        if page > 1 then
            setProperty('prevpage.alpha', 1)
            setProperty('prevpage_icon.alpha', 1)
        elseif page == 1 then
            setProperty('prevpage.alpha', 0.3)
            setProperty('prevpage_hover.alpha', 0)
            setProperty('prevpage_icon.alpha', 0.3)
        end

        if page < totalpages then
            setProperty('nextpage.alpha', 1)
            setProperty('nextpage_icon.alpha', 1)
        elseif page == totalpages then
            setProperty('nextpage.alpha', 0.3)
            setProperty('nextpage_hover.alpha', 0)
            setProperty('nextpage_icon.alpha', 0.3)
        end
    end


    if anim == 1 then
        doTweenZoom('camOther', 'camOther', 1.1, 1, 'expoOut')
        menu = 1
        musicPos = getSoundTime(_)

        if not getDataFromSave('TH2L', 'drama') then
            playMusic('ost/main-drowned', 0.5, true)
        end

        setSoundTime(_, musicPos)
        doTweenAlpha('black', 'black', 0.5, 0.5, 'expoOut')
        doTweenAlpha('static', 'static', 0.5, 0.5, 'expoOut')
        doTweenY('pop-up', 'pop-up.scale', 1, 0.5, 'expoOut')
        doTweenAlpha('pop_title', 'pop_title', 1, 0.4, 'expoOut')
        doTweenAlpha('pop_txt', 'pop_txt', 1, 0.4, 'expoOut')
        
        setObjectCamera('popimage', 'other')
        setProperty('popimage.scale.y', 0)
        doTweenY('popimage', 'popimage.scale', 1, 0.5, 'expoOut')
        addLuaSprite('popimage', true)

        if name ~= 'specials' then
            setTextString('pop_page', page..'/'..totalpages)
            doTweenAlpha('pop_page', 'pop_page', 1, 0.4, 'expoOut')

            doTweenAlpha('basics', 'basics', 1, 0.4, 'expoOut')
            doTweenAlpha('basics_txt', 'basics_txt', 1, 0.4, 'expoOut')
            doTweenAlpha('combat', 'combat', 1, 0.4, 'expoOut')
            doTweenAlpha('combat_txt', 'combat_txt', 1, 0.4, 'expoOut')
            doTweenAlpha('mechanics', 'mechanics', 1, 0.4, 'expoOut')
            doTweenAlpha('mechanics_txt', 'mechanics_txt', 1, 0.4, 'expoOut')
            doTweenAlpha('practice', 'practice', 1, 0.4, 'expoOut')
            doTweenAlpha('practice_txt', 'practice_txt', 1, 0.4, 'expoOut')
            doTweenAlpha('close', 'close', 1, 0.4, 'expoOut')
            doTweenAlpha('close_txt', 'close_txt', 1, 0.4, 'expoOut')
        end

    elseif anim == 0 then
        
        section = 0
        menu = 0
        musicPos = getSoundTime(_)

        if not getDataFromSave('TH2L', 'drama') then
            playMusic('ost/main', 0.6, true)
        end

        setSoundTime(_, musicPos)
        doTweenAlpha('black', 'black', 0, 0.5, 'expoOut')
        doTweenAlpha('static', 'static', 0, 0.5, 'expoOut')
        doTweenZoom('camOther', 'camOther', 1, 1, 'expoOut')
        doTweenY('pop-up', 'pop-up.scale', 0, 0.5, 'expoOut')
        doTweenAlpha('pop_title', 'pop_title', 0, 0.4, 'expoOut')
        doTweenAlpha('pop_txt', 'pop_txt', 0, 0.4, 'expoOut')
        doTweenY('popimage', 'popimage.scale', 0, 0.5, 'expoOut')
        setProperty('ok.alpha', 0)
        setProperty('ok_hover.alpha', 0)
        setProperty('ok_txt.alpha', 0)
        doTweenAlpha('pop_page', 'pop_page', 0, 0.4, 'expoOut')
        setProperty('basics.alpha', 0)
        setProperty('basics_hover.alpha', 0)
        setProperty('basics_txt.alpha', 0)
        setProperty('combat.alpha', 0)
        setProperty('combat_hover.alpha', 0)
        setProperty('combat_txt.alpha', 0)
        setProperty('mechanics.alpha', 0)
        setProperty('mechanics_hover.alpha', 0)
        setProperty('mechanics_txt.alpha', 0)
        setProperty('practice.alpha', 0)
        setProperty('practice_hover.alpha', 0)
        setProperty('practice_txt.alpha', 0)
        setProperty('close.alpha', 0)
        setProperty('close_hover.alpha', 0)
        setProperty('close_txt.alpha', 0)
        setProperty('prevpage.alpha', 0)
        setProperty('prevpage_hover.alpha', 0)
        setProperty('prevpage_icon.alpha', 0)
        setProperty('nextpage.alpha', 0)
        setProperty('nextpage_hover.alpha', 0)
        setProperty('nextpage_icon.alpha', 0)
        popup = ''
    end

        setObjectOrder('popimage', getObjectOrder('press') - 1)
end


function menuPosition(direction)

    if input ~= 0 then

    if direction == 'left' and menu == 0 then
        if menuPos > 1 and menuPos < 4 then
            menuPos = menuPos - 1
        elseif menuPos > 4 then
            menuPos = menuPos - 1
        end
    end

    if direction == 'right' and menu == 0 then
        if menuPos < 3 then
            menuPos = menuPos + 1
        elseif menuPos > 3 and menuPos < 9 then
            menuPos = menuPos + 1
        end
    end

    if direction == 'down' then
        if menuPos <= 3 and menu == 0 then
            menuPos = 4
        elseif menuPos > 6 and menu == 0 then
            menuPos = 10
        elseif menuPos < 5 and menu == 1 and popup ~= 'specials' then
            menuPos = menuPos + 1
        end
    end


    if direction == 'up' then
        if menuPos > 3 and menuPos < 7 and menu == 0 then
            menuPos = 3
        elseif menuPos == 10 and menu == 0 then
            menuPos = 9
        elseif menuPos > 0 and menu == 1 and popup ~= 'specials' then
            menuPos = menuPos - 1
        end
    end




    if menu == 0 then

    if menuPos == 1 then
        setProperty('cursor.x', getProperty('quit.x') + 5)
        setProperty('cursor.y', getProperty('quit.y') + 5)
    end

    if menuPos == 2 then
        setProperty('cursor.x', getProperty('manual.x') + 5)
        setProperty('cursor.y', getProperty('manual.y') + 5)
    end

    if menuPos == 3 then
        setProperty('cursor.x', getProperty('settings.x') + 5)
        setProperty('cursor.y', getProperty('settings.y') + 5)
    end

    if menuPos == 4 then
        setProperty('cursor.x', getProperty('shop.x') + 5)
        setProperty('cursor.y', getProperty('shop.y') + 5)
    end

    if menuPos == 5 then
        setProperty('cursor.x', getProperty('team.x') + 5)
        setProperty('cursor.y', getProperty('team.y') + 5)
    end

    if menuPos == 6 then
        setProperty('cursor.x', getProperty('gacha.x') + 5)
        setProperty('cursor.y', getProperty('gacha.y') + 5)
    end

    if menuPos == 7 then
        if not getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
            cancelTween(hover..'C1')
            setProperty('play_hover.alpha', 0)
        end
        setProperty('cursor.x', getProperty('prev.x') + 5)
        setProperty('cursor.y', getProperty('prev.y') + 5)
    end

    if menuPos == 8 then
        if not getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
            setProperty('cursor.x', getProperty('play.x') + 5)
            setProperty('cursor.y', getProperty('play.y') + 5)
        else
            setProperty('cursor.x', getProperty('unlock.x') + 5)
            setProperty('cursor.y', getProperty('unlock.y') + 5)
        end
    end

    if menuPos == 9 then
        if not getDataFromSave('TH2L', 'lock-'..string.lower(getTextString('name'))) then
            cancelTween(hover..'C1')
            setProperty('play_hover.alpha', 0)
        end
        setProperty('cursor.x', getProperty('next.x') + 10)
        setProperty('cursor.y', getProperty('next.y') + 5)
    end

    if menuPos == 10 then
        setProperty('cursor.x', getProperty('kofi.x') + 10)
        setProperty('cursor.y', getProperty('kofi.y') + 5)
    end

    elseif menu == 1 and popup ~= 'specials' then

        if menuPos > 5 then
            menuPos = 1
        end

        if menuPos == 1 then
            setProperty('cursor.x', getProperty('basics.x') + 5)
            setProperty('cursor.y', getProperty('basics.y') + 5)
        end

        if menuPos == 2 then
            setProperty('cursor.x', getProperty('combat.x') + 5)
            setProperty('cursor.y', getProperty('combat.y') + 5)
        end

        if menuPos == 3 then
            setProperty('cursor.x', getProperty('mechanics.x') + 5)
            setProperty('cursor.y', getProperty('mechanics.y') + 5)
        end

        if menuPos == 4 then
            setProperty('cursor.x', getProperty('practice.x') + 5)
            setProperty('cursor.y', getProperty('practice.y') + 5)
        end

        if menuPos == 5 then
            setProperty('cursor.x', getProperty('close.x') + 5)
            setProperty('cursor.y', getProperty('close.y') + 5)
        end

    elseif menu == 1 and popup == 'specials' then

        setProperty('cursor.x', getProperty('ok.x') + 5)
        setProperty('cursor.y', getProperty('ok.y') + 5)

    end

    end
end




function getValues(array)
  local i = 0
  return function() i = i + 1; return array[i] end
end

function getSortedCSV(path, lang) 
    local rawTextFile = stringSplit(getTextFromFile(path), '\n')
    local t = {}

    local headers = ''
    local refs = ''
    local dialogText = ''
    local delimiter = ';' --Default delimiter

    if strContains(rawTextFile[1], 'sep=') then
        delimiter = stringTrim( stringSplit(rawTextFile[1], 'sep=')[2] )  
        table.remove(rawTextFile, 1) --remove delimiter from the table
    end

    headers = stringSplit(rawTextFile[1], delimiter)
    for i = 1, #headers do
        headers[i] = stringTrim(headers[i])
    end
    
    table.remove(rawTextFile, 1)
    
    for line in getValues(rawTextFile) do
        local curText = stringSplit(line, delimiter)
        
        refs = stringTrim(curText[1])

        for i = 1, #headers do
            if headers[i] == lang then
                dialogText = stringTrim(curText[i])
                t[refs] = dialogText
            end
        end
    end

    return t
end
