function onEndSong() return Function_Stop end
  
function onPause() return Function_Stop end
    
function onGameOver() return Function_Stop end

gScale = 0.675

local data = {
    singer = getDataFromSave('TH2L', 'singer'),
    fighter = getDataFromSave('TH2L', 'fighter')
}

local info = {

    amount = 3,

    names = {'erazor', 'darken', 'overshadow'},
    colors = {'FFA46C', 'FF4848', 'BC48FF'},

    need = {0, 4, 5},
    prices = {0, 1700, 5000},

    duration = {
        bf = {'02:25', '02:32', '02:41'},
        gf = {'01:56', '02:07', '02:37'},
    },

    artist = {
        bf = {'rareblin ft. eden_essence', 'maiandraw ft. thwl', 'maiandraw'},
        gf = {'math ft. alwk, demonstep', 'alwk ft. math', 'speedz'},
    },

    ranks = {'?', 'C', 'B', 'A', 'S', 'SS', 'SSS', 'C+', 'O+'}

}


local menu = {
    select = 'main',
    hover = '',
    diff = getDataFromSave('TH2L', 'difficulty'),
    diffName = {'Harmless', 'Standard', 'Bloodmoon'},
}

local order = {
    x = {126, 479, 832, 126, 479, 832},
    y = {119, 119, 119, 391, 391, 391},
}

local soundvol = getDataFromSave('TH2L', 'sound')


function onCreate()

if getDataFromSave('TH2L', 'date') ~= os.date("%d") then
    setDataFromSave('TH2L', 'check_order', false)
    setDataFromSave('TH2L', 'date', os.date("%d"))


    local orderNames = {'weak', 'sing', 'fight', 'speedup', 'switch', 'nohit'}

    for i = 1, 6 do
        randomOrder = getRandomInt(1, #orderNames)
        setDataFromSave('TH2L', 'order'..i, info.names[getRandomInt(1, 3)] .. '-' .. orderNames[randomOrder])

        table.remove(orderNames, randomOrder)
    end

end


setDataFromSave('TH2L', 'cur_order', '---')
setDataFromSave('TH2L', 'id_order', 0)
setDataFromSave('TH2L', 'reward_order', 0)

dialogTable = getSortedCSV('dialogs/main.csv', getDataFromSave('TH2L', 'language'))
dialogFont = 'onest.ttf'

    if getDataFromSave('TH2L', 'language') == 'JP' then
        dialogFont = 'onest-jp.ttf'
    end


    precacheMusic('ost/main')

    -- configs

    setDataFromSave('TH2L', 'discs', math.floor(getDataFromSave('TH2L', 'discs')))
    setDataFromSave('TH2L', 'coins', math.floor(getDataFromSave('TH2L', 'coins')))
    setDataFromSave('TH2L', 'keys', math.floor(getDataFromSave('TH2L', 'keys')))

    if getDataFromSave('TH2L', 'discs') > 99999 then setDataFromSave('TH2L', 'discs', 99999) end
    if getDataFromSave('TH2L', 'coins') > 999 then setDataFromSave('TH2L', 'coins', 999) end
    if getDataFromSave('TH2L', 'keys') > 99 then setDataFromSave('TH2L', 'keys', 99) end

    setPropertyFromClass('backend.Difficulty', 'list', {'Menu'})

    -- BACKGROUND

    makeLuaSprite('firstbg'); addLuaSprite('firstbg')
    setObjectCamera('firstbg', 'other'); makeGraphic('firstbg', 1282, 722, '181821')

    makeLuaSprite('bg', 'main_bg'); addLuaSprite('bg')
    setObjectCamera('bg', 'other'); screenCenter('bg')
    setProperty('bg.alpha', 0); doTweenAlpha('bg', 'bg', 1, 2, 'circOut')

    makeLuaSprite('bg_sun', 'main_sun', 0, 0); addLuaSprite('bg_sun')
    setObjectCamera('bg_sun', 'other'); screenCenter('bg_sun'); setBlendMode('bg_sun', 'add')
    doTweenAngle('bg_sun', 'bg_sun', 90, 6)
    setProperty('bg_sun.alpha', 0); doTweenAlpha('bg_suna', 'bg_sun', 1, 2, 'circOut')
    setProperty('bg_sun.y', getProperty('bg_sun.y') + 300); doTweenY('bg_suny', 'bg_sun', getProperty('bg_sun.y') - 300, 3, 'circOut')

    makeTxt('anim_text1', 'DEFEND THE CITY FROM ATROCITY DEFEND THE CITY FROM ATROCITY ', 0, 64, 0, 55)
    setTextBorder('anim_text1', 0); setTextFont('anim_text1', 'rapid.otf')
    setProperty('anim_text1.alpha', 0.3)
    doTweenX('anim_text1', 'anim_text1', 0, 0.1)

    makeTxt('anim_text2', 'DEFEND THE CITY FROM ATROCITY DEFEND THE CITY FROM ATROCITY ', 0, 64, 0, 590)
    setTextBorder('anim_text2', 0); setTextFont('anim_text2', 'rapid.otf')
    setProperty('anim_text2.alpha', 0.3)
    doTweenX('anim_text2', 'anim_text2', 0, 0.1); setObjectOrder('anim_text1', getObjectOrder('bg_sun') + 2)

    createInstance('anim_sun1', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('anim_sun1', 'main_suns'); addInstance('anim_sun1')
    setProperty('anim_sun1.y', 119); setObjectCamera('anim_sun1', 'other')
    setProperty('anim_sun1.velocity.x', -50); setProperty('anim_sun1.alpha', 0.3)
    doTweenAngle('anim_sun1', 'anim_sun1', 0, 0.1)

    createInstance('anim_sun2', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('anim_sun2', 'main_suns'); addInstance('anim_sun2')
    setProperty('anim_sun2.y', 529); setObjectCamera('anim_sun2', 'other')
    setProperty('anim_sun2.velocity.x', -50); setProperty('anim_sun2.alpha', 0.3)
    doTweenAngle('anim_sun2', 'anim_sun2', 0, 0.1)

    makeTxt('anim_text3', 'SING THE SONG OF THE RISING SUN! SING THE SONG OF THE RISING SUN! SING THE SONG OF THE RISING SUN! ', 0, 32, 0, 204)
    setTextBorder('anim_text3', 0); setTextFont('anim_text3', 'rapid.otf')
    setProperty('anim_text3.alpha', 0.3)
    doTweenX('anim_text3', 'anim_text3', 0, 0.1); setObjectOrder('anim_text1', getObjectOrder('bg_sun') + 3)

    makeTxt('anim_text4', 'SING THE SONG OF THE RISING SUN! SING THE SONG OF THE RISING SUN! SING THE SONG OF THE RISING SUN! ', 0, 32, 0, 490)
    setTextBorder('anim_text4', 0); setTextFont('anim_text4', 'rapid.otf')
    setProperty('anim_text4.alpha', 0.3)
    doTweenX('anim_text4', 'anim_text4', 0, 0.1); setObjectOrder('anim_text1', getObjectOrder('bg_sun') + 4)

    makeLuaSprite('anim_bar1', '', 0, 246); addLuaSprite('anim_bar1')
    setObjectCamera('anim_bar1', 'other'); makeGraphic('anim_bar1', 1281, 4); setProperty('anim_bar1.alpha', 0.3)

    makeLuaSprite('anim_bar2', '', 0, 256); addLuaSprite('anim_bar2')
    setObjectCamera('anim_bar2', 'other'); makeGraphic('anim_bar2', 1281, 4); setProperty('anim_bar2.alpha', 0.3)

    makeLuaSprite('anim_bar3', '', 0, 473); addLuaSprite('anim_bar3')
    setObjectCamera('anim_bar3', 'other'); makeGraphic('anim_bar3', 1281, 4); setProperty('anim_bar3.alpha', 0.3)

    makeLuaSprite('anim_bar4', '', 0, 483); addLuaSprite('anim_bar4')
    setObjectCamera('anim_bar4', 'other'); makeGraphic('anim_bar4', 1281, 4); setProperty('anim_bar4.alpha', 0.3)

    makeUI('time', 'time', 25, 658)
    makeTxt('txt_time', '', 106, 20, 25, 655); setTextFont('txt_time', 'nabla.ttf')

    makeLuaSprite('mei', 'thecutestmei', -900, -20); addLuaSprite('mei') -- mei
    setObjectCamera('mei', 'other'); setProperty('mei.antialiasing', false)
    doTweenX('mei', 'mei', -80, 3, 'expoOut')

    doTweenX('mei_sx1', 'mei.scale', 0.99, 2, 'sineInOut')
    doTweenY('mei_sy1', 'mei.scale', 1.01, 3, 'sineInOut')
    doTweenY('mei_y1', 'mei', -5, 3, 'sineInOut')

    makeAnimatedLuaSprite('meieyes', 'meieyes', -900, -20); addLuaSprite('meieyes') -- meieyes anim
    addAnimationByPrefix('meieyes', 'idle', 'idle', 16, false)
    addAnimationByPrefix('meieyes', 'bad', 'bad', 12, false)
    setObjectCamera('meieyes', 'other'); setProperty('meieyes.antialiasing', false)
    doTweenX('meieyes', 'meieyes', -80, 3, 'expoOut')

    doTweenX('meieyes_sx1', 'meieyes.scale', 0.99, 2, 'sineInOut')
    doTweenY('meieyes_sy1', 'meieyes.scale', 1.01, 3, 'sineInOut')
    doTweenY('meieyes_y1', 'meieyes', -5, 3, 'sineInOut')

    runTimer('meieyes', 0.1)


    -- UPPER BUTTOMS

    makeUI('exit', 'bexit', 24, -20); makeUI('help', 'buttom', 74, -20); makeUI('options', 'buttom', 124, -20); makeUI('diff', 'buttom', 174, -20); makeUI('order', 'border', 224, -20)
    makeUI('icon_exit', 'exit_icon', 24, -20); makeUI('icon_help', 'help_icon', 74, -20); makeUI('icon_options', 'options_icon', 124, -20); makeUI('icon_diff', 'diff_icon', 174, -20); makeUI('icon_order', 'order_icon', 224, -20)

    doTweenY('exity', 'exit', 20, 3, 'expoOut'); doTweenY('icon_exity', 'icon_exit', 20, 3, 'expoOut');

    local uppernames = {'help', 'options', 'diff', 'order'}

    for i = 1, 4 do

        if not getDataFromSave('TH2L', 'check_'..uppernames[i]) then
            makeUI('check_'..uppernames[i], 'ping', getProperty(uppernames[i]..'.x') + 30, -20); doTweenY('check_'..uppernames[i]..'y', 'check_'..uppernames[i], 20, 3, 'expoOut')
        end

        doTweenY(uppernames[i]..'y', uppernames[i], 20, 3, 'expoOut'); doTweenY('icon_'..uppernames[i]..'y', 'icon_'..uppernames[i], 20, 3, 'expoOut');

    end

    -- CURRENCY

    makeUI('currency', 'currency', 805, 13 - 40)

    makeTxt('txt_cds', math.floor(getDataFromSave('TH2L', 'discs')), 0, 24, 1157, 31 - 40); setTextFont('txt_cds', 'righteous.ttf')
    makeTxt('txt_coins', math.floor(getDataFromSave('TH2L', 'coins')), 0, 24, 1011, 31 - 40); setTextFont('txt_coins', 'righteous.ttf')
    makeTxt('txt_keys', math.floor(getDataFromSave('TH2L', 'keys')), 0, 24, 877, 31 - 40); setTextFont('txt_keys', 'righteous.ttf')

    doTweenY('currencyy', 'currency', 13, 3, 'expoOut')
    doTweenY('txt_cdsy', 'txt_cds', 31, 3, 'expoOut'); doTweenY('txt_coinsy', 'txt_coins', 31, 3, 'expoOut'); doTweenY('txt_keysy', 'txt_keys', 31, 3, 'expoOut')

    setObjectOrder('anim_text1', getObjectOrder('mei') - 1); setObjectOrder('anim_text2', getObjectOrder('mei') - 1)
    setObjectOrder('anim_text3', getObjectOrder('mei') - 3); setObjectOrder('anim_text4', getObjectOrder('mei') - 4)

    -- LOWER BUTTOMS

    makeUI('rec_shop', 'rec', 195, 644 + 50); makeUI('rec_gacha', 'rec', 391, 644 + 50)
    makeUI('shop', 'bshop', 155, 634 + 50); makeUI('gacha', 'bgacha', 351, 634 + 50)
    makeUI('icon_shop', 'shop', 155, 634 + 50); makeUI('icon_gacha', 'gacha', 351, 634 + 50)

    local lowernames = {'shop', 'gacha'}

    for i = 1, 2 do

        if not getDataFromSave('TH2L', 'check_'..lowernames[i]) then
            makeUI('check_'..lowernames[i], 'ping', getProperty(lowernames[i]..'.x') + 170, 644 + 50); doTweenY('check_'..lowernames[i]..'y', 'check_'..lowernames[i], 644, 3, 'expoOut')
        end

    end

    doTweenY('rec_shopy', 'rec_shop', 644, 3, 'expoOut'); doTweenY('rec_gachay', 'rec_gacha', 644, 3, 'expoOut')
    doTweenY('shopy', 'shop', 634, 3, 'expoOut'); doTweenY('gachay', 'gacha', 634, 3, 'expoOut')
    doTweenY('icon_shopy', 'icon_shop', 634, 3, 'expoOut'); doTweenY('icon_gachay', 'icon_gacha', 634, 3, 'expoOut')
    

    makeUI('modules', 'modules', 547, 634 + 50); makeUI('novel', 'novel', 743, 634 + 50); makeUI('workday', 'workday', 939, 634 + 50)

    
    doTweenY('modulesy', 'modules', 634, 3, 'expoOut'); doTweenY('novely', 'novel', 634, 3, 'expoOut'); doTweenY('workdayy', 'workday', 634, 3, 'expoOut')

    makeLuaSprite('box_shop', '', 155, 614); makeGraphic('box_shop', 191, 300); setObjectCamera('box_shop', 'other')
    makeLuaSprite('box_gacha', '', 351, 614); makeGraphic('box_gacha', 191, 300); setObjectCamera('box_gacha', 'other')

    makeTxt('txt_shop', dialogTable['SHOP'], 0, 24, 227 , 651 + 50); setTextFont('txt_shop', 'righteous.ttf')
    makeTxt('txt_gacha', dialogTable['GACHA'], 0, 24, 423, 651 + 50); setTextFont('txt_gacha', 'righteous.ttf')
    makeTxt('txt_modules', dialogTable['MODULES'], 0, 24, 619, 651 + 50); setTextFont('txt_modules', 'righteous.ttf'); setProperty('txt_modules.alpha', 0.5)
    makeTxt('txt_novel', dialogTable['NOVEL'], 0, 24, 815, 651 + 50); setTextFont('txt_novel', 'righteous.ttf'); setProperty('txt_novel.alpha', 0.5)
    makeTxt('txt_workday', dialogTable['WORKDAY'], 0, 24, 1011, 651 + 50); setTextFont('txt_workday', 'righteous.ttf'); setProperty('txt_workday.alpha', 0.5)

    doTweenY('txt_shopy', 'txt_shop', 651, 3, 'expoOut'); doTweenY('txt_gachay', 'txt_gacha', 651, 3, 'expoOut')
    doTweenY('txt_modulesy', 'txt_modules', 651, 3, 'expoOut'); doTweenY('txt_novely', 'txt_novel', 651, 3, 'expoOut'); doTweenY('txt_workdayy', 'txt_workday', 651, 3, 'expoOut')

    -- SONGS

    makeUI('act', 'act', 817 + 200, 127)

    makeTxt('txt_act1', string.upper(dialogTable['ACT']) .. '1', 77, 18, 817 + 200, 130); setTextFont('txt_act1', 'nabla.ttf')
    makeTxt('txt_act1n', dialogTable['ACT_SAVING'], 0, 20, 912 + 200, 131); setTextFont('txt_act1n', 'onest.ttf'); setTextBorder('txt_act1n', 2.3, '181821')

    doTweenX('actx', 'act', 817, 3, 'expoOut'); doTweenX('txt_act1x', 'txt_act1', 817, 3, 'expoOut'); doTweenX('txt_act1nx', 'txt_act1n', 912, 3, 'expoOut')
    
    for i = 1, info.amount do makeSong(i, 50 + (i * 130)) end

    doSongX('x-', 1, 771, 3, 'expoOut')

    for i = 2, info.amount do doSongX('x-', i, 817, 3, 'expoOut') end

    doSongAlpha('a-', 2, 0.4, 0.4, 'expoOut')
    doSongAlpha('a-', 3, 0.4, 0.4, 'expoOut')

    makeTxt('txt_debugf', 'FIGHTER: '..string.upper(getDataFromSave('TH2L', 'fighter')), 0, 18, 36, 520); setTextFont('txt_debugf', 'righteous.ttf')
    setTextBorder('txt_debugf', 2.5, '000000')

    makeUI('singer', 'blue', 36, 557); addAnimationByPrefix('singer', 'red', 'red')
    makeUI('bf_singer', 'bf', 33, 565); makeUI('gf_singer', 'gf', 38, 563);
    setProperty('bf_singer.alpha', 0); setProperty('gf_singer.alpha', 0)
    makeUI('switch', 'switch', 25, 602)

    if not getDataFromSave('TH2L', 'gf_unlocked') then
        setProperty('switch.visible', false)
    end

    setProperty(data.singer..'_singer.alpha', 1)

    if getDataFromSave('TH2L', 'singer') == 'gf' then playAnim('singer', 'red') end

end

local difficulties = {
    harmless = {0, 0, 0, 0, 0},
    standard = {0, 0, 0, 0, 0},
    bloodmoon = {0, 0, 0, 0, 0},
}

function onCreatePost()

        if not getDataFromSave('TH2L', 'first') then
            menu.select = 'difficulty'
            playSound('ui/open', soundvol)
        end

        difficulties.harmless[1] = (
            getDataFromSave('TH2L', '0bf erazor') + getDataFromSave('TH2L', '0bf darken') + getDataFromSave('TH2L', '0bf overshadow') +
            getDataFromSave('TH2L', '0gf erazor') + getDataFromSave('TH2L', '0gf darken') + getDataFromSave('TH2L', '0gf overshadow')) / (info.amount * 2)
        difficulties.standard[1] = (
            getDataFromSave('TH2L', '1bf erazor') + getDataFromSave('TH2L', '1bf darken') + getDataFromSave('TH2L', '1bf overshadow') +
            getDataFromSave('TH2L', '1gf erazor') + getDataFromSave('TH2L', '1gf darken') + getDataFromSave('TH2L', '1gf overshadow')) / (info.amount * 2)

        for i = 1, info.amount do
            -- harmless
            if getDataFromSave('TH2L', '0bf ' .. info.names[i] .. '-crush') then difficulties.harmless[2] = difficulties.harmless[2] + 1 end
            if getDataFromSave('TH2L', '0gf ' .. info.names[i] .. '-crush') then difficulties.harmless[2] = difficulties.harmless[2] + 1 end

            if getDataFromSave('TH2L', '0bf ' .. info.names[i] .. '-crush') then difficulties.harmless[4] = difficulties.harmless[4] + 1 end
            if getDataFromSave('TH2L', '0gf ' .. info.names[i] .. '-crush') then difficulties.harmless[4] = difficulties.harmless[4] + 1 end

            difficulties.harmless[5] = difficulties.harmless[2] / (info.amount * 2)

            -- standard
            if getDataFromSave('TH2L', '1bf ' .. info.names[i] .. '-crush') then difficulties.standard[2] = difficulties.standard[2] + 1 end
            if getDataFromSave('TH2L', '1gf ' .. info.names[i] .. '-crush') then difficulties.standard[2] = difficulties.standard[2] + 1 end

            if getDataFromSave('TH2L', '1bf ' .. info.names[i] .. '-crush') then difficulties.standard[4] = difficulties.standard[4] + 1 end
            if getDataFromSave('TH2L', '1gf ' .. info.names[i] .. '-crush') then difficulties.standard[4] = difficulties.standard[4] + 1 end

            difficulties.standard[5] = difficulties.standard[2] / (info.amount * 2)
        end

        -- harmless total
        difficulties.harmless[3] = ((difficulties.harmless[1] / 8) + difficulties.harmless[5]) / 2
        difficulties.standard[3] = ((difficulties.standard[1] / 8) + difficulties.standard[5]) / 2


        createInstance('diff_square', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
        loadGraphic('diff_square', 'backdrop0'); addInstance('diff_square')
        setObjectCamera('diff_square', 'other'); setProperty('diff_square.velocity.y', 20); setProperty('diff_square.velocity.x', -20)
        setProperty('diff_square.alpha', 0.95)


        makeTxt('diff_info', string.upper(dialogTable['DIFF']), 0, 24, 194, 174); setTextFont('diff_info', 'righteous.ttf')

        makeUI('harmless', 'harmless', 194, 207)

        makeTxt('txt-h', string.upper(dialogTable['DIFF_HARMLESS']), 0, 24, getProperty('harmless.x') + 90, getProperty('harmless.y') + 30); setTextFont('txt-h', 'stalinist.ttf')
        setTextBorder('txt-h', 2.5); setTextColor('txt-h', '181821')

        makeTxt('sdw_rank-h', info.ranks[string.format("%.0f", difficulties.harmless[1]) + 1], 85, 44, getProperty('harmless.x') + 8, getProperty('harmless.y') + 18 + 4); setTextFont('sdw_rank-h', 'righteous.ttf')
        setTextColor('sdw_rank-h', '181821'); setTextBorder('sdw_rank-h', 3, '181821', 'outline')

        makeTxt('rank-h', getTextString('sdw_rank-h'), 85, 44, getProperty('harmless.x') + 8, getProperty('harmless.y') + 18); setTextFont('rank-h', 'righteous.ttf')
        setTextBorder('rank-h', 3, '181821', 'outline')

        makeTxt('level-h', difficulties.harmless[4] .. '-' .. (info.amount * 2), 46, 13, getProperty('harmless.x') + 75, getProperty('harmless.y') + 78); setTextFont('level-h', 'onest.ttf')
        setTextColor('level-h', '181821')

        makeTxt('percent-h', string.format("%.1f", (difficulties.harmless[3] * 100)) .. '%', 0, 13, getProperty('harmless.x') + 120, getProperty('harmless.y') + 78); setTextFont('percent-h', 'onest.ttf')
        if getTextString('percent-h') == '100.0%' then setTextString('percent-h', '100%') end

        makeLuaSprite('box_h', '', 194, 207); makeGraphic('box_h', 394, 107); setObjectCamera('box_h', 'other')


        makeUI('standard', 'standard', 194, 317)

        makeTxt('txt-s', string.upper(dialogTable['DIFF_STANDARD']), 0, 24, getProperty('standard.x') + 90, getProperty('standard.y') + 30); setTextFont('txt-s', 'stalinist.ttf')
        setTextBorder('txt-s', 2.5, '909090'); setTextColor('txt-s', '181821')

        makeTxt('sdw_rank-s', info.ranks[string.format("%.0f", difficulties.standard[1]) + 1], 85, 44, getProperty('standard.x') + 8, getProperty('standard.y') + 18 + 4); setTextFont('sdw_rank-s', 'righteous.ttf')
        setTextColor('sdw_rank-s', '181821'); setTextBorder('sdw_rank-s', 3, '181821', 'outline')

        makeTxt('rank-s', getTextString('sdw_rank-s'), 85, 44, getProperty('standard.x') + 8, getProperty('standard.y') + 18); setTextFont('rank-s', 'righteous.ttf')
        setTextBorder('rank-s', 3, '181821', 'outline')

        makeTxt('level-s', difficulties.standard[2] .. '-' .. (info.amount * 2), 46, 13, getProperty('standard.x') + 75, getProperty('standard.y') + 78); setTextFont('level-s', 'onest.ttf')
        setTextColor('level-s', '181821')

        makeTxt('percent-s', string.format("%.1f", (difficulties.standard[3] * 100)) .. '%', 0, 13, getProperty('standard.x') + 120, getProperty('standard.y') + 78); setTextFont('percent-s', 'onest.ttf')
        if getTextString('percent-s') == '100.0%' then setTextString('percent-s', '100%') end

        makeLuaSprite('box_s', '', 194, 317); makeGraphic('box_s', 394, 107); setObjectCamera('box_s', 'other')

        setProperty('standard.color', 0x909090); setProperty('rank-s.color', 0x909090); setProperty('percent-s.color', 0x909090)






        makeUI('bloodmoon', 'bloodmoon', 194, 427)

        makeTxt('txt-b', string.upper(dialogTable['DIFF_BLOODMOON']), 0, 24, getProperty('bloodmoon.x') + 90, getProperty('bloodmoon.y') + 30); setTextFont('txt-b', 'stalinist.ttf')
        setTextBorder('txt-b', 2.5, '303030'); setTextColor('txt-b', '000000')

        makeTxt('sdw_rank-b', info.ranks[string.format("%.0f", difficulties.bloodmoon[1]) + 1], 85, 44, getProperty('bloodmoon.x') + 8, getProperty('bloodmoon.y') + 18 + 4); setTextFont('sdw_rank-b', 'righteous.ttf')
        setTextColor('sdw_rank-b', '181821'); setTextBorder('sdw_rank-b', 3, '181821', 'outline')

        makeTxt('rank-b', getTextString('sdw_rank-b'), 85, 44, getProperty('bloodmoon.x') + 8, getProperty('bloodmoon.y') + 18); setTextFont('rank-b', 'righteous.ttf')
        setTextBorder('rank-b', 3, '181821', 'outline')

        makeTxt('level-b', '0-0', 46, 13, getProperty('bloodmoon.x') + 75, getProperty('bloodmoon.y') + 78); setTextFont('level-b', 'onest.ttf')
        setTextColor('level-b', '181821')

        makeTxt('percent-b', string.format("%.1f", (difficulties.bloodmoon[3] * 100)) .. '%', 0, 13, getProperty('bloodmoon.x') + 120, getProperty('bloodmoon.y') + 78); setTextFont('percent-b', 'onest.ttf')

        makeLuaSprite('box_b', '', 194, 427); makeGraphic('box_b', 394, 107); setObjectCamera('box_b', 'other')




        makeTxt('diff_name', string.upper(dialogTable['DIFF_HARMLESS']), 285, 24, 846, 174); setTextFont('diff_name', 'righteous.ttf'); setTextAlignment('diff_name', 'right')

        makeTxt('diff_desc', dialogTable['DIFF_DESC_H'], 344, 20, 787, 234); setTextFont('diff_desc', 'righteous.ttf'); setTextAlignment('diff_desc', 'right')
        screenCenter('diff_desc', 'y'); setProperty('diff_name.y', getProperty('diff_desc.y') - 40)

        setProperty('bloodmoon.color', 0x303030); setProperty('rank-b.color', 0x303030); setProperty('percent-b.color', 0x303030)

        menu.select = 'main'

        doTweenAlpha('diff_square', 'diff_square', 0, 0.5); setProperty('diff_info.alpha', 0)
        setProperty('harmless.alpha', 0); setProperty('standard.alpha', 0); setProperty('bloodmoon.alpha', 0)

        setProperty('txt-h.alpha', 0); setProperty('sdw_rank-h.alpha', 0); setProperty('rank-h.alpha', 0); setProperty('level-h.alpha', 0); setProperty('percent-h.alpha', 0)
        setProperty('txt-s.alpha', 0); setProperty('sdw_rank-s.alpha', 0); setProperty('rank-s.alpha', 0); setProperty('level-s.alpha', 0); setProperty('percent-s.alpha', 0)
        setProperty('txt-b.alpha', 0); setProperty('sdw_rank-b.alpha', 0); setProperty('rank-b.alpha', 0); setProperty('level-b.alpha', 0); setProperty('percent-b.alpha', 0)

        setProperty('diff_name.alpha', 0); setProperty('diff_desc.alpha', 0)

 -- popup things

    makeLuaSprite('popup0'); makeGraphic('popup0', 1280, 720, '181821'); setObjectCamera('popup0', 'other') addLuaSprite('popup0')
    setProperty('popup0.scale.y', 0);

    makeLuaSprite('popup1'); makeGraphic('popup1', 1280, 720); setObjectCamera('popup1', 'other') addLuaSprite('popup1')
    setProperty('popup1.scale.y', 0); 

    makeLuaSprite('popup2'); makeGraphic('popup2', 1280, 720, '181821'); setObjectCamera('popup2', 'other') addLuaSprite('popup2')
    setProperty('popup2.scale.y', 0);

    createInstance('popup_backdrop', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('popup_backdrop', 'backdrop4'); addInstance('popup_backdrop')
    setProperty('popup_backdrop.y', 218); setObjectCamera('popup_backdrop', 'other')
    setProperty('popup_backdrop.velocity.x', -50)
    callMethod('popup_backdrop.scale.set', {gScale, 0})

    createInstance('popup_backdrop2', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('popup_backdrop2', 'backdrop4'); addInstance('popup_backdrop2')
    setProperty('popup_backdrop2.x', 410)
    setProperty('popup_backdrop2.y', 218); setObjectCamera('popup_backdrop2', 'other')
    setProperty('popup_backdrop2.velocity.x', -50)
    callMethod('popup_backdrop2.scale.set', {gScale, 0})


-- daily orders

    local order = {
        x = {126, 479, 832, 126, 479, 832},
        y = {119, 119, 119, 391, 391, 391},
    }

    makeUI('order_back', 'buttom', 10, 119); makeUI('icon_back', 'back', 10, 119)
    

    makeUI('order_title', 'ordertitle', 0, 9); screenCenter('order_title', 'x')

    makeUI('order_select', 'orderselect', order.x[1] - 40, order.y[1])
    callMethod('order_select.scale.set', {1.05 * gScale, 1.05 * gScale})

    setProperty('order_back.alpha', 0); setProperty('icon_back.alpha', 0)
    setProperty('order_title.alpha', 0)
    setProperty('order_select.alpha', 0)

    for i = 1, 6 do
        if getDataFromSave('TH2L', 'order'..i) ~= '---' then

            orderID = stringSplit(getDataFromSave('TH2L', 'order'..i), '-')

            if orderID[1] == 'erazor' then enemyReward = 0;
            elseif orderID[1] == 'darken' then enemyReward = 3;
            elseif orderID[1] == 'overshadow' then enemyReward = 7; end

            if orderID[2] == 'weak' then orderReward = 1;
            elseif orderID[2] == 'sing' then orderReward = 4;
            elseif orderID[2] == 'fight' then orderReward = 2;
            elseif orderID[2] == 'nohit' then orderReward = 4;
            elseif orderID[2] == 'switch' then orderReward = 3;
            elseif orderID[2] == 'speedup' then orderReward = 6; end

            totalReward = enemyReward + orderReward


            makeUI('order'..i, 'orderbanner', order.x[i], order.y[i])

            makeUI('order_stage'..i, 'order'..orderID[1], order.x[i] + 100, order.y[i] + 170)

            makeTxt('order_n'..i, dialogTable['name_'..orderID[2]], 291, 16, order.x[i] + 22, order.y[i] + 21)
            setTextFont('order_n'..i, 'stalinist.ttf'); setTextColor('order_n'..i, 'C4CEED')

            makeTxt('order_inf'..i, dialogTable['order_info'], 0, 14, order.x[i] + 22, order.y[i] + 50)
            setTextFont('order_inf'..i, 'righteous.ttf'); setTextColor('order_inf'..i, '8F92C4')

            makeTxt('order_ene'..i, dialogTable['song_'..orderID[1]], 0, 19, order.x[i] + 22, order.y[i] + 66)
            setTextFont('order_ene'..i, 'righteous.ttf'); setTextColor('order_ene'..i, '181821')

            makeTxt('order_desc'..i, dialogTable['desc_'..orderID[2]], 274, 17, order.x[i] + 24, order.y[i] + 95)
            setTextFont('order_desc'..i, 'righteous.ttf'); setTextColor('order_desc'..i, '181821'); setTextAlignment('order_desc'..i, 'left')

            makeTxt('order_reward'..i, totalReward, 0, 28, order.x[i] + 60, order.y[i] + 200)
            setTextFont('order_reward'..i, 'righteous.ttf'); setTextBorder('order_reward'..i, 3, '181821')

            setProperty('order'..i..'.alpha', 0); setProperty('order_stage'..i..'.alpha', 0); setProperty('order_n'..i..'.alpha', 0)
            setProperty('order_inf'..i..'.alpha', 0); setProperty('order_ene'..i..'.alpha', 0); setProperty('order_desc'..i..'.alpha', 0)
            setProperty('order_reward'..i..'.alpha', 0)

            setProperty('order'..i..'.x', order.x[i] - 40)
            setProperty('order_stage'..i..'.x', order.x[i] + 100 - 40)
            setProperty('order_n'..i..'.x', order.x[i] + 22 - 40)
            setProperty('order_inf'..i..'.x', order.x[i] + 22 - 40)
            setProperty('order_ene'..i..'.x', order.x[i] + 22 - 40)
            setProperty('order_desc'..i..'.x', order.x[i] + 24 - 40)
            setProperty('order_reward'..i..'.x', order.x[i] + 60 - 40)

        else
            makeUI('order'..i, 'orderdone', order.x[i], order.y[i])

            setProperty('order'..i..'.alpha', 0)
        end
    end


    makeAnimatedLuaSprite('press', 'press', 0, 0); addLuaSprite('press', true)
    addAnimationByPrefix('press', 'anim', 'anim', 32, false); updateHitbox('press')
    setObjectCamera('press', 'other'); callMethod('press.scale.set', {0.7, 0.7})
    

    makeLuaSprite('cursor', 'cursor'); addLuaSprite('cursor', true)
    setObjectCamera('cursor', 'other'); setProperty('cursor.antialiasing', true)
    

    updateInfo()
    
    if not getDataFromSave('TH2L', 'first') then difficultySelect() end
end


function onSongStart()
    playMusic('ost/main', 0.4 * getDataFromSave('TH2L', 'music'), true)
    changeDiscordPresence('MAIN MENU', string.upper(menu.diffName[getDataFromSave('TH2L', 'difficulty') + 1]), '', false, false, 'main')
end



function onTimerCompleted(tag)

    if tag == 'meieyes' then
        if not getDataFromSave('TH2L', 'defeat') then
            playAnim('meieyes', 'idle', true)
        else playAnim('meieyes', 'bad', true) end
        runTimer('meieyes', getRandomFloat(0.4, 9))
    end

    if tag == 'close_popup' then
        menu.select = 'main'
    end


    if tag == 'closeGame' then exitGame() end

    if tag == 'music' then
        playMusic('ost/main', 1, true)
        changeDiscordPresence('MAIN MENU', string.upper(menu.diffName[getDataFromSave('TH2L', 'difficulty') + 1]), '', false, false, 'main')
    end

    if tag == 'entersong' then
        loadSong(entersong, 0)
    end

    if tag == 'dialogSfx' then
        if getRandomBool(80) then
            stopSound('dialogVoice')
            playSound('tick', 0.4 * soundvol, 'dialogVoice')
            setSoundPitch('dialogVoice', getRandomFloat(1.4, 1.5))
        end
    end
end





function onTweenCompleted(tag)

    if tag == 'mei_sx1' then
        doTweenX('mei_sx2', 'mei.scale', 1, 2, 'sineInOut')
        doTweenY('mei_sy', 'mei.scale', 1, 3, 'sineInOut')
        doTweenY('mei_y', 'mei', 0, 3, 'sineInOut')

        doTweenX('meieyes_sx2', 'meieyes.scale', 1, 2, 'sineInOut')
        doTweenY('meieyes_sy', 'meieyes.scale', 1, 3, 'sineInOut')
        doTweenY('meieyes_y', 'meieyes', 0, 3, 'sineInOut')
    end

    if tag == 'mei_sx2' then
        doTweenX('mei_sx1', 'mei.scale', 0.99, 3, 'sineInOut')
        doTweenY('mei_sy', 'mei.scale', 1.01, 2, 'sineInOut')
        doTweenY('mei_y', 'mei', -3, 3, 'sineInOut')

        doTweenX('meieyes_sx1', 'meieyes.scale', 0.99, 3, 'sineInOut')
        doTweenY('meieyes_sy', 'meieyes.scale', 1.01, 2, 'sineInOut')
        doTweenY('meieyes_y', 'meieyes', -3, 3, 'sineInOut')
    end


    if tag == 'bg_sun' then setProperty('bg_sun.angle', 0); doTweenAngle('bg_sun', 'bg_sun', 90, 12) end

    if tag == 'anim_text1' then setProperty('anim_text1.x', 0); doTweenX('anim_text1', 'anim_text1', -1515, 20) end
    if tag == 'anim_text2' then setProperty('anim_text2.x', 0); doTweenX('anim_text2', 'anim_text2', -1515, 20) end

    if tag == 'anim_text3' then setProperty('anim_text3.x', 0); doTweenX('anim_text3', 'anim_text3', -785, 24) end
    if tag == 'anim_text4' then setProperty('anim_text4.x', 0); doTweenX('anim_text4', 'anim_text4', -785, 24) end

    if tag == 'anim_sun1' then setProperty('anim_sun1.angle', 0); doTweenAngle('anim_sun1', 'anim_sun1', -90, 6) end
    if tag == 'anim_sun2' then setProperty('anim_sun2.angle', 0); doTweenAngle('anim_sun2', 'anim_sun2', -90, 6) end
end






function onUpdate(elapsed)

    setTextString('txt_time', os.date("%H:%M"))

    setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

    if mousePressed('left') and getProperty('cursor.scale.x') > 0.98 then
        startTween('cursor', 'cursor.scale', {x = 0.9, y = 0.9}, 0.1, {ease = 'backOut'})
    end

    if mouseReleased('left') and getProperty('cursor.scale.x') < 0.92 then
        playSound('MENUSOUNDS/click_Release', soundvol); playAnim('press', 'anim', true)
        startTween('cursor', 'cursor.scale', {x = 1, y = 1}, 0.1, {ease = 'backOut'})
        setProperty('press.x', getMouseX('other') - 54); setProperty('press.y', getMouseY('other') - 50)
    end



    if mouseClicked() and mouseOverlaps('txt_debugf') then
        if getDataFromSave('TH2L', 'fighter') == 'seiko' then
            setDataFromSave('TH2L', 'fighter', 'miku')
        elseif getDataFromSave('TH2L', 'fighter') == 'miku' then
            setDataFromSave('TH2L', 'fighter', 'mei')
        elseif getDataFromSave('TH2L', 'fighter') == 'mei' then
            setDataFromSave('TH2L', 'fighter', 'seiko')
        end

        stopSound('switch'); playSound('switch', 0.5 * soundvol, 'switch')
        setTextString('txt_debugf', 'FIGHTER: '..string.upper(getDataFromSave('TH2L', 'fighter')))
        callMethod('txt_debugf.scale.set', {1.1, 1.1})
        startTween('txt_debugf', 'txt_debugf.scale', {x = 1, y = 1}, 0.3, {ease = 'elasticInOut'})
    end

    if mouseClicked() and mouseOverlaps('singer') then
        if getDataFromSave('TH2L', 'gf_unlocked') then
            cancelTween('switch'); setProperty('switch.angle', -180)
            doTweenAngle('switch', 'switch', 0, 0.6, 'expoOut')

            cancelTween('singer'); setProperty('singer.angle', -90)
            doTweenAngle('singer', 'singer', 0, 0.6, 'expoOut')

            setProperty(data.singer..'_singer.alpha', 0)

            stopSound('switch'); playSound('switch', 0.5 * soundvol, 'switch')

            if getDataFromSave('TH2L', 'singer') == 'bf' then
                setDataFromSave('TH2L', 'singer', 'gf'); playAnim('singer', 'red')
                stopSound('open'); playSound('ui/open', soundvol, 'open')
            else
                setDataFromSave('TH2L', 'singer', 'bf'); playAnim('singer', 'blue')
                stopSound('close'); playSound('ui/close', soundvol, 'close')
            end

            data.singer = getDataFromSave('TH2L', 'singer')

            setProperty(data.singer..'_singer.alpha', 1)

            callMethod(data.singer..'_singer.scale.set', {1.4 * gScale, 1.4 * gScale})
            startTween('singertween', data.singer..'_singer.scale', {x = 1 * gScale, y = 1 * gScale}, 0.3, {ease = 'elasticInOut'})

            updateInfo()
        else
            playSound('ui/locked', 0.5 * soundvol, 'locked')
        end
    end

    if keyboardPressed('SHIFT') then
        if keyboardJustPressed('R') then
            if getDataFromSave('TH2L', 'fighter') ~= 'mei' then
                setPropertyFromClass('backend.Difficulty', 'list', {menu.diffName[2]})
                enterSong('bf-relevant')
            else
                setPropertyFromClass('backend.Difficulty', 'list', {'RIVALS'})
                enterSong('bf-relevant')
            end
        elseif keyboardJustPressed('A') then
            setPropertyFromClass('backend.Difficulty', 'list', {menu.diffName[2]})
            enterSong('arena')
        end
    end


    for i = 1, info.amount do
        if mouseOverlaps('box_song' .. i) and menu.select == 'main' then
            
            if hover ~= 'box_song' .. i then hover = 'box_song' .. i
                for j = 1, info.amount do
                    doSongX('x-', j, 817, 0.3, 'backOut'); doSongAlpha('a-', j, 0.4, 0.4, 'expoOut')
                end

                doSongX('x-', i, 771, 0.3, 'backOut'); doSongAlpha('a-', i, 1, 0.4, 'expoOut')
                stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
            end

            if mouseClicked() and not getDataFromSave('TH2L', 'lock-'..info.names[i]) then -- si lo tiene comprado entra a la song
                setPropertyFromClass('backend.Difficulty', 'list', {menu.diffName[getDataFromSave('TH2L', 'difficulty') + 1]})
                enterSong(data.singer .. '-' .. info.names[i])

            elseif mouseClicked() and getDataFromSave('TH2L', 'lock-'..info.names[i]) then -- si no ps no xdXDxD
                callMethod('song'..i..'.scale.set', {1.02 * gScale, 1.02 * gScale})
                startTween('song'..i..'sc', 'song'..i..'.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})

                if getDataFromSave('TH2L', 'lock-'..info.names[i - 1]) then
                    playSound('ui/locked', 0.5 * soundvol, 'locked');
                    return
                end

                onPopup('open', 'buy_song', i, 0)
                tobuy = i
            end
        end
    end





    if mouseOverlaps('box_h') and menu.select == 'difficulty' then
        if getProperty('harmless.color') ~= 0xFFFFFF then
            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

            setTextBorder('txt-h', 2.5, 'FFFFFF'); setProperty('harmless.color', 0xFFFFFF); setProperty('rank-h.color', 0xFFFFFF); setProperty('percent-h.color', 0xFFFFFF)
            setTextBorder('txt-s', 2.5, '909090'); setProperty('standard.color', 0x909090); setProperty('rank-s.color', 0x909090); setProperty('percent-s.color', 0x909090)
            setProperty('bloodmoon.color', 0x303030); setProperty('rank-b.color', 0x303030); setProperty('percent-b.color', 0x303030)

            setTextString('diff_name', string.upper(dialogTable['DIFF_HARMLESS']))
            setTextString('diff_desc', dialogTable['DIFF_DESC_H'])

            screenCenter('diff_desc', 'y')
            doTweenY('diff_name_y', 'diff_name', getProperty('diff_desc.y') - 40, 0.6, 'expoOut')
        end

        if mouseClicked() then
            setDataFromSave('TH2L', 'first', true)
            menu.select = 'main'; setDataFromSave('TH2L', 'difficulty', 0); updateInfo()
            stopSound('close'); playSound('ui/close', 1 * soundvol, 'close')

            doTweenAlpha('diff_square', 'diff_square', 0, 0.5); setProperty('diff_info.alpha', 0)
            setProperty('harmless.alpha', 0); setProperty('standard.alpha', 0); setProperty('bloodmoon.alpha', 0)

            setProperty('txt-h.alpha', 0); setProperty('sdw_rank-h.alpha', 0); setProperty('rank-h.alpha', 0); setProperty('level-h.alpha', 0); setProperty('percent-h.alpha', 0)
            setProperty('txt-s.alpha', 0); setProperty('sdw_rank-s.alpha', 0); setProperty('rank-s.alpha', 0); setProperty('level-s.alpha', 0); setProperty('percent-s.alpha', 0)
            setProperty('txt-b.alpha', 0); setProperty('sdw_rank-b.alpha', 0); setProperty('rank-b.alpha', 0); setProperty('level-b.alpha', 0); setProperty('percent-b.alpha', 0)

            setProperty('diff_name.alpha', 0); setProperty('diff_desc.alpha', 0)
        end
    end




    if mouseOverlaps('box_s') and menu.select == 'difficulty' then
        if getProperty('standard.color') ~= 0xFFFFFF then
            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

            setTextBorder('txt-h', 2.5, '909090'); setProperty('harmless.color', 0x909090); setProperty('rank-h.color', 0x909090); setProperty('percent-h.color', 0x909090)
            setTextBorder('txt-s', 2.5, 'FFFFFF'); setProperty('standard.color', 0xFFFFFF); setProperty('rank-s.color', 0xFFFFFF); setProperty('percent-s.color', 0xFFFFFF)
            setProperty('bloodmoon.color', 0x303030); setProperty('rank-b.color', 0x303030); setProperty('percent-b.color', 0x303030)

            setTextString('diff_name', string.upper(dialogTable['DIFF_STANDARD']))
            setTextString('diff_desc', dialogTable['DIFF_DESC_S'])

            screenCenter('diff_desc', 'y')
            doTweenY('diff_name_y', 'diff_name', getProperty('diff_desc.y') - 40, 0.6, 'expoOut')
        end

        if mouseClicked() then
            setDataFromSave('TH2L', 'first', true)
            menu.select = 'main'; setDataFromSave('TH2L', 'difficulty', 1); updateInfo()
            stopSound('close'); playSound('ui/close', 1 * soundvol, 'close')

            doTweenAlpha('diff_square', 'diff_square', 0, 0.5); setProperty('diff_info.alpha', 0)
            setProperty('harmless.alpha', 0); setProperty('standard.alpha', 0); setProperty('bloodmoon.alpha', 0)

            setProperty('txt-h.alpha', 0); setProperty('sdw_rank-h.alpha', 0); setProperty('rank-h.alpha', 0); setProperty('level-h.alpha', 0); setProperty('percent-h.alpha', 0)
            setProperty('txt-s.alpha', 0); setProperty('sdw_rank-s.alpha', 0); setProperty('rank-s.alpha', 0); setProperty('level-s.alpha', 0); setProperty('percent-s.alpha', 0)
            setProperty('txt-b.alpha', 0); setProperty('sdw_rank-b.alpha', 0); setProperty('rank-b.alpha', 0); setProperty('level-b.alpha', 0); setProperty('percent-b.alpha', 0)

            setProperty('diff_name.alpha', 0); setProperty('diff_desc.alpha', 0)
        end
    end



    if mouseOverlaps('box_b') and menu.select == 'difficulty' then
        if getProperty('bloodmoon.color') ~= 0x404040 then
            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

            setTextBorder('txt-h', 2.5, '909090'); setProperty('harmless.color', 0x909090); setProperty('rank-h.color', 0x909090); setProperty('percent-h.color', 0x909090)
            setTextBorder('txt-s', 2.5, '909090'); setProperty('standard.color', 0x909090); setProperty('rank-s.color', 0x909090); setProperty('percent-s.color', 0x909090)
            setProperty('bloodmoon.color', 0x404040); setProperty('rank-b.color', 0x404040); setProperty('percent-b.color', 0x404040)

            setTextString('diff_name', string.upper(dialogTable['DIFF_BLOODMOON']))
            setTextString('diff_desc', dialogTable['DIFF_DESC_B'])

            screenCenter('diff_desc', 'y')
            doTweenY('diff_name_y', 'diff_name', getProperty('diff_desc.y') - 40, 0.6, 'expoOut')
        end
    end





    if mouseOverlaps('exit') and menu.select == 'main' then
        if getProperty('exit.angle') < 1 then
            callMethod('exit.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_exit.color', 0xFF3456)

            doTweenAngle('exitang', 'exit', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then
            menu.select = 'disabled'
            runTimer('closeGame', 1)
            soundFadeOut(_, 1, 0)
            cameraFade('other', '000000', 0.9)
        end
    else
        if getProperty('exit.angle') > 89 then
            callMethod('exit.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_exit.color', 0xFFFFFF)

            doTweenAngle('exitang', 'exit', 0, 0.6, 'elasticOut')
        end
    end




    if mouseOverlaps('help') and menu.select == 'main' then
        if getProperty('help.angle') < 1 then
            callMethod('help.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_help.color', 0x181821)

            doTweenAngle('helpang', 'help', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then
            setPropertyFromClass('backend.Difficulty', 'list', {'Menu'})
            loadSong('manual')
        end
    else
        if getProperty('help.angle') > 89 then
            callMethod('help.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_help.color', 0xFFFFFF)

            doTweenAngle('helpang', 'help', 0, 0.6, 'elasticOut')
        end
    end




    if mouseOverlaps('options') and menu.select == 'main' then
        if getProperty('options.angle') < 1 then
            callMethod('options.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_options.color', 0x181821)

            doTweenAngle('optionsang', 'options', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then playSound('ui/accept', 0.5 * soundvol, 'accept'); loadSong('options') end
    else
        if getProperty('options.angle') > 89 then
            callMethod('options.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_options.color', 0xFFFFFF)

            doTweenAngle('optionsang', 'options', 0, 0.6, 'elasticOut')
        end
    end


    if mouseOverlaps('diff') and menu.select == 'main' then
        if getProperty('diff.angle') < 1 then
            callMethod('diff.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_diff.color', 0x181821)

            doTweenAngle('diffang', 'diff', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then difficultySelect() end
    else
        if getProperty('diff.angle') > 89 then
            callMethod('diff.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_diff.color', 0xFFFFFF)

            doTweenAngle('diffang', 'diff', 0, 0.6, 'elasticOut')
        end
    end




    if mouseOverlaps('order') and menu.select == 'main' then
        if getProperty('order.angle') < 1 then
            callMethod('order.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_order.color', 0x7B77FF)

            doTweenAngle('orderang', 'order', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then playSound('ui/open', 0.5 * soundvol, 'open'); onOrders('open') end
    else
        if getProperty('order.angle') > 89 then
            callMethod('order.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_order.color', 0xFFFFFF)

            doTweenAngle('orderang', 'order', 0, 0.6, 'elasticOut')
        end
    end







    if mouseOverlaps('order_back') and menu.select == 'orders' then
        if getProperty('order_back.angle') < 1 then
            callMethod('order_back.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_back.color', 0x181821)

            doTweenAngle('order_backang', 'order_back', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then playSound('ui/close', 0.5 * soundvol, 'close'); onOrders('close') end
    else
        if getProperty('order_back.angle') > 89 then
            callMethod('order_back.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_back.color', 0xFFFFFF)

            doTweenAngle('order_backang', 'order_back', 0, 0.6, 'elasticOut')
        end
    end



    for i = 1, 6 do
        if mouseOverlaps('order' .. i) and menu.select == 'orders' then
            
            if hover ~= 'order' .. i then hover = 'order' .. i
                doTweenX('xorder_select', 'order_select', order.x[i], 0.2, 'expoOut')
                doTweenY('yorder_select', 'order_select', order.y[i], 0.2, 'expoOut')
                stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
            end

            if mouseClicked() then

                if getDataFromSave('TH2L', 'order'..i) ~= '---' then
                
                    orderID = stringSplit(getDataFromSave('TH2L', 'order'..i), '-')

                    if orderID[1] == 'erazor' then enemyReward = 0;
                    elseif orderID[1] == 'darken' then enemyReward = 2;
                    elseif orderID[1] == 'overshadow' then enemyReward = 5; end

                    if orderID[2] == 'weak' then orderReward = 1;
                    elseif orderID[2] == 'sing' then orderReward = 3;
                    elseif orderID[2] == 'fight' then orderReward = 2;
                    elseif orderID[2] == 'nohit' then orderReward = 3;
                    elseif orderID[2] == 'switch' then orderReward = 3;
                    elseif orderID[2] == 'speedup' then orderReward = 5; end

                    totalReward = enemyReward + orderReward

                    onOrders('close'); soundFadeOut(_, 1, 0)
                    setDataFromSave('TH2L', 'cur_order', orderID[2])
                    setDataFromSave('TH2L', 'id_order', i)
                    setDataFromSave('TH2L', 'reward_order', totalReward)
                    playSound('ui/inventory', 0.5 * soundvol, 'inventory')

                    cameraFade('other', '000000', 1)

                    setPropertyFromClass('backend.Difficulty', 'list', {'Standard'})
                
                    entersong = data.singer .. '-' .. orderID[1]; runTimer('entersong', 1)
                    menu.select = 'disabled'
                else
                    playSound('ui/locked', 0.7 * soundvol)
                end
            end

        end
    end










    if mouseOverlaps('box_shop') and menu.select == 'main' then
        if getProperty('shop.angle') < 1 then
            callMethod('rec_shop.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setTextColor('txt_shop', '181821')

            startTween('shopsc', 'shop.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_shopsc', 'icon_shop.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('shopang', 'shop', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then loadSong('shop'); playSound('ui/accept', 0.5 * soundvol, 'accept') end
    else
        if getProperty('shop.angle') > 89 then
            callMethod('rec_shop.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setTextColor('txt_shop', 'FFFFFF')

            startTween('shopsc', 'shop.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_shopsc', 'icon_shop.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('shopang', 'shop', 0, 0.6, 'elasticOut')
        end
    end






    if mouseOverlaps('box_gacha') and menu.select == 'main' then
        if getProperty('gacha.angle') < 1 then
            callMethod('rec_gacha.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setTextColor('txt_gacha', '181821')

            startTween('gachasc', 'gacha.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_gachasc', 'icon_gacha.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('gachaang', 'gacha', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then loadSong('gacha'); playSound('ui/accept', 0.5 * soundvol, 'accept') end
    else
        if getProperty('gacha.angle') > 89 then
            callMethod('rec_gacha.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setTextColor('txt_gacha', 'FFFFFF')

            startTween('gachasc', 'gacha.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_gachasc', 'icon_gacha.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('gachaang', 'gacha', 0, 0.6, 'elasticOut')
        end
    end




end

function onUpdatePost()

    if menu.select == 'popup' or menu.select == 'warn' then

    if mouseOverlaps('box_accept') then
        if getProperty('accept.angle') < 1 then
            callMethod('rec_accept.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setTextColor('txt_accept', '181821')

            startTween('acceptsc', 'accept.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_acceptsc', 'icon_accept.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('acceptang', 'accept', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() and menu.select == 'warn' then
            enterSong(entersong)
        end

        if mouseClicked() and menu.select == 'popup' then
            if getDataFromSave('TH2L', 'discs') >= tonumber(getTextString('txt_price')) then
                setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') - tonumber(getTextString('txt_price')))
                setTextString('txt_cds', getDataFromSave('TH2L', 'discs'))
                
                onPopup('close', 'buy_song')
                playSound('ui/accept', 0.5 * soundvol, 'accept'); playSound('ui/buy', 0.5 * soundvol, 'buy')

                setDataFromSave('TH2L', 'lock-'..info.names[tobuy], false)


                removeLuaSprite('song'..tobuy)
                makeSong(tobuy, 50 + (tobuy * 130)); doSongX('x-', tobuy, 817, 3, 'expoOut')
            else
                playSound('ui/locked', 0.5 * soundvol, 'accept')
            end
        end

        

    else

        if getProperty('accept.angle') > 89 then
            callMethod('rec_accept.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setTextColor('txt_accept', 'FFFFFF')

            startTween('acceptsc', 'accept.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_acceptsc', 'icon_accept.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('acceptang', 'accept', 0, 0.6, 'elasticOut')
        end
    end

    if menu.select == 'warn' then return end

    if mouseOverlaps('box_denied') then
        if getProperty('denied.angle') < 1 then
            callMethod('rec_denied.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setTextColor('txt_denied', '181821')

            startTween('deniedsc', 'denied.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_deniedsc', 'icon_denied.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('deniedang', 'denied', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() and menu.select == 'popup' then
            onPopup('close', 'buy_song')
            playSound('ui/accept', 0.5 * soundvol, 'accept')
        end

    else

        if getProperty('denied.angle') > 89 then
            callMethod('rec_denied.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setTextColor('txt_denied', 'FFFFFF')

            startTween('deniedsc', 'denied.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            startTween('icon_deniedsc', 'icon_denied.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})
            doTweenAngle('deniedang', 'denied', 0, 0.6, 'elasticOut')
        end
    end

    end
end






function updateInfo()
    for i = 1, info.amount do
        if not getDataFromSave('TH2L', 'lock-'..info.names[i]) then

            setTextString('time_song' .. i, info.duration[data.singer][i])
            setTextString('art_song' .. i, info.artist[data.singer][i])

            callMethod('crush' .. i .. '.scale.set', {1.6 * gScale, 0}); startTween('crush' .. i, 'crush' .. i .. '.scale', {x = 1 * gScale, y = 1 * gScale}, 0.6, {ease = 'elasticOut'})

            callMethod('sdw_rank' .. i .. '.scale.set', {1.6, 0}); startTween('sdw_scale' .. i, 'sdw_rank' .. i .. '.scale', {x = 1, y = 1}, 0.6, {ease = 'elasticOut'})
            callMethod('rank_song' .. i .. '.scale.set', {1.6, 0}); startTween('rank_scale' .. i, 'rank_song' .. i .. '.scale', {x = 1, y = 1}, 0.6, {ease = 'elasticOut'})

            setTextString('sdw_rank' .. i, info.ranks[getDataFromSave('TH2L', getDataFromSave('TH2L', 'difficulty') .. '' .. data.singer..' '..info.names[i]) + 1])
            setTextString('rank_song' .. i, info.ranks[getDataFromSave('TH2L', getDataFromSave('TH2L', 'difficulty') .. '' .. data.singer..' '..info.names[i]) + 1])

            if not getDataFromSave('TH2L', getDataFromSave('TH2L', 'difficulty') .. '' .. getDataFromSave('TH2L', 'singer') .. ' ' .. info.names[i] .. '-crush') then
                playAnim('crush' .. i, 'nocrush')
            else
                playAnim('crush' .. i, 'crush')
            end

        end
    end
end






function buttomAnim(tag, anim, type)
    if type == 'upper' then
        if anim == 1 then
            if getProperty(tag .. '.y') < 20.1 then cancelTween(tag .. 'y')
                doTweenY(tag .. '-y', tag, 34, 0.15, 'backOut')

                stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
            end
        else
            if getProperty(tag .. '.y') > 33.9 then
                doTweenY(tag .. '-y', tag, 20, 0.15, 'backOut')
                stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.75, 0.85))
            end
        end
    end

    if type == 'lower' then
        if anim == 1 then
            if getProperty(tag .. '.y') > 633.9 then cancelTween(tag .. 'y'); cancelTween('txt_' .. tag .. 'y')
                doTweenY(tag .. '-y', tag, 615, 0.15, 'backOut')
                doTweenY('txt_' .. tag .. '-y', 'txt_' .. tag, 615 + 17, 0.15, 'backOut')

                stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
            end
        else
            if getProperty(tag .. '.y') < 615.1 then
                doTweenY(tag .. '-y', tag, 634, 0.15, 'backOut')
                doTweenY('txt_' .. tag .. '-y', 'txt_' .. tag, 634 + 17, 0.15, 'backOut')
                stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.75, 0.85))
            end
        end
    end
end








function enterSong(song)

    entersong = song

    if (song == 'bf-overshadow' or song == 'gf-overshadow') and not getDataFromSave('TH2L', 'warn_overshadow') then
        menu.select = 'warn'; setDataFromSave('TH2L', 'warn_overshadow', true)
        soundFadeOut(_, 0.5, 0)
        onWarnScreen('overshadow')
    else

    soundFadeOut(_, 1, 0)
    playSound('ui/enter', 0.7 * soundvol, 'enter')
    menu.select = 'disabled'

    -- upper

    doTweenY('exity', 'exit', -60, 1, 'expoOut')
    doTweenY('helpy', 'help', -60, 1, 'expoOut')
    doTweenY('optionsy', 'options', -60, 1, 'expoOut')
    doTweenY('diffy', 'diff', -60, 1, 'expoOut')
    doTweenY('ordery', 'order', -60, 1, 'expoOut') 

    doTweenY('icon_exity', 'icon_exit', -60, 1, 'expoOut')
    doTweenY('icon_helpy', 'icon_help', -60, 1, 'expoOut')
    doTweenY('icon_optionsy', 'icon_options', -60, 1, 'expoOut')
    doTweenY('icon_diffy', 'icon_diff', -60, 1, 'expoOut')
    doTweenY('icon_ordery', 'icon_order', -60, 1, 'expoOut')

    -- currency

    doTweenY('currencyy', 'currency', -60, 1, 'expoOut');
    doTweenY('txt_cdsy', 'txt_cds', -60, 1, 'expoOut')
    doTweenY('txt_coinsy', 'txt_coins', -60, 1, 'expoOut')
    doTweenY('txt_keysy', 'txt_keys', -60, 1, 'expoOut')

    -- lower

    doTweenY('rec_shopy', 'rec_shop', 710, 1, 'expoOut')
    doTweenY('shop', 'shop', 710, 1, 'expoOut')
    doTweenY('icon_shopy', 'icon_shop', 710, 1, 'expoOut')
    doTweenY('txt_shopy', 'txt_shop', 720, 1, 'expoOut')

    doTweenY('rec_gachay', 'rec_gacha', 710, 1, 'expoOut')
    doTweenY('gacha', 'gacha', 710, 1, 'expoOut')
    doTweenY('icon_gachay', 'icon_gacha', 710, 1, 'expoOut')
    doTweenY('txt_gachay', 'txt_gacha', 720, 1, 'expoOut')

    doTweenY('modulesy', 'modules', 720, 1, 'expoOut'); doTweenY('novely', 'novel', 720, 1, 'expoOut'); doTweenY('workdayy', 'workday', 720, 1, 'expoOut') -- lower
    doTweenY('txt_modulesy', 'txt_modules', 720, 1, 'expoOut'); doTweenY('txt_novely', 'txt_novel', 720, 1, 'expoOut'); doTweenY('txt_workdayy', 'txt_workday', 720, 1, 'expoOut')

    -- other

    doTweenX('actx', 'act', 1280, 1, 'expoOut'); doTweenX('txt_act1x', 'txt_act1', 1280, 1, 'expoOut'); doTweenX('txt_act1nx', 'txt_act1n', 1280, 1, 'expoOut') -- act

    doTweenX('mei', 'mei', 1280, 1, 'expoIn') -- mei
    doTweenX('meieyes', 'meieyes', 1280, 1, 'expoIn')

    doTweenX('bf_singerx', 'bf_singer', -200, 1, 'expoOut')
    doTweenX('gf_singerx', 'gf_singer', -200, 1, 'expoOut')
    doTweenX('singerx', 'singer', -200, 1, 'expoOut')
    doTweenX('switchx', 'switch', -200, 1, 'expoOut')

    doSongX('x-', 1, -500, 1, 'expoOut') -- songs
    doSongX('x-', 2, -500, 1, 'expoOut')
    doSongX('x-', 3, -500, 1, 'expoOut')

    doTweenZoom('other', 'camOther', 1.4, 1, 'expoIn')

    cameraFade('other', '000000', 1)

    

    runTimer('entersong', 1.1); 
    end
end




function onWarnScreen(name)
    cameraShake('other', 0.01, 0.05)

    createInstance('warn_bg', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    loadGraphic('warn_bg', 'backdrop0'); addInstance('warn_bg'); setProperty('warn_bg.color', 0xFF0000); setBlendMode('warn_bg', 'multiply')
    setObjectCamera('warn_bg', 'other'); setProperty('warn_bg.velocity.y', 20); setProperty('warn_bg.velocity.x', -20)

    createInstance('warn1', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('warn1', 'backdrop1'); addInstance('warn1')
    setProperty('warn1.y', 236); setObjectCamera('warn1', 'other')
    setProperty('warn1.velocity.x', 250)

    createInstance('warn2', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('warn2', 'backdrop1'); addInstance('warn2')
    setProperty('warn2.y', 414); setObjectCamera('warn2', 'other')
    setProperty('warn2.velocity.x', -250)

    makeUI('rec_accept', 'rec', 520 + 40, 410 + 11 +50)
    makeUI('accept', 'baccept', 520, 410 +50)
    makeUI('icon_accept', 'accept', 520, 410 +50)
    makeTxt('txt_accept', dialogTable['OKAY'], 74, 24, 520 + 60, 410 + 18 +50); setTextFont('txt_accept', 'righteous.ttf')
    makeLuaSprite('box_accept', '', 520, 410); makeGraphic('box_accept', 190, 60)

    doTweenY('rec_accepty', 'rec_accept', 410 + 11, 0.7, 'expoOut')
    doTweenY('accepty', 'accept', 410, 0.7, 'expoOut')
    doTweenY('icon_accepty', 'icon_accept', 410, 0.7, 'expoOut')
    doTweenY('txt_accepty', 'txt_accept', 410 + 18, 0.7, 'expoOut')

    makeTxt('warn_sdw', string.upper(dialogTable['WARNING']), 1280, 40, 0, 233 + 6); setTextFont('warn_sdw', 'stalinist.ttf'); setTextBorder('warn_sdw', 3, '181821'); setTextColor('warn_sdw', '181821')
    makeTxt('warn_title', string.upper(dialogTable['WARNING']), 1280, 40, 0, 233); setTextFont('warn_title', 'stalinist.ttf'); setTextBorder('warn_title', 3, '181821')

    createInstance('warn_desc', 'flixel.addons.text.FlxTypeText', {0, 306, 592, dialogTable['WARN_' .. name], 22}); addInstance('warn_desc')
    setObjectCamera('warn_desc', 'other'); setTextAlignment('warn_desc', 'center')
    setTextFont('warn_desc', 'onest.ttf'); setProperty('warn_desc.antialiasing', true)
    callMethod('warn_desc.start', {0.01}); runTimer('dialogSfx', 0.01, string.len(dialogTable['WARN_' .. name]))

    setTextBorder('warn_desc', 3, '181821'); screenCenter('warn_desc', 'x')

    setProperty('warn_bg.alpha', 0); doTweenAlpha('warn_bg', 'warn_bg', 1, 0.4, 'expoOut')
    setProperty('warn1.scale.y', 0); doTweenY('warn1', 'warn1.scale', 1, 0.4, 'expoOut')
    setProperty('warn2.scale.y', 0); doTweenY('warn2', 'warn2.scale', 1, 0.4, 'expoOut')
    setProperty('warn_sdw.scale.y', 0); doTweenY('warn_sdw', 'warn_sdw.scale', 1, 0.4, 'expoOut')
    setProperty('warn_title.scale.y', 0); doTweenY('warn_title', 'warn_title.scale', 1, 0.4, 'expoOut')


end




function onOrders(anim)

    if not getDataFromSave('TH2L', 'check_order') then
        setDataFromSave('TH2L', 'check_order', true); removeLuaSprite('check_order')
    end

    if anim == 'open' then
        menu.select = 'orders'

        doTweenAlpha('diff_square', 'diff_square', 0.95, 0.5, 'expoOut')
        doTweenAlpha('order_backa', 'order_back', 1, 0.5, 'expoOut')
        doTweenAlpha('icon_backa', 'icon_back', 1, 0.5, 'expoOut')
        doTweenAlpha('ordertitlea', 'order_title', 1, 0.5, 'expoOut')
        doTweenAlpha('orderselecta', 'order_select', 1, 0.5, 'expoOut')

        doTweenX('icon_backx', 'icon_back', 50, 0.5, 'expoOut')
        doTweenX('order_backx', 'order_back', 50, 0.5, 'expoOut')
        doTweenX('orderselectx', 'order_select', order.x[1], 0.5, 'expoOut')

        for i = 1, 6 do

            doTweenAlpha('ordera'..i, 'order'..i, 1, 0.5, 'expoOut')
            doTweenX('orderx'..i, 'order'..i, order.x[i], 0.5, 'expoOut')

            if getDataFromSave('TH2L', 'order'..i) ~= '---' then

                doTweenAlpha('order_stagea'..i, 'order_stage'..i, 1, 0.5, 'expoOut')
                doTweenAlpha('order_na'..i, 'order_n'..i, 1, 0.5, 'expoOut')
                doTweenAlpha('order_infa'..i, 'order_inf'..i, 1, 0.5, 'expoOut')
                doTweenAlpha('order_enea'..i, 'order_ene'..i, 1, 0.5, 'expoOut')
                doTweenAlpha('order_desca'..i, 'order_desc'..i, 1, 0.5, 'expoOut')
                doTweenAlpha('order_rewarda'..i, 'order_reward'..i, 1, 0.5, 'expoOut')

                doTweenX('order_stagex'..i, 'order_stage'..i, order.x[i] + 100, 0.5, 'expoOut')
                doTweenX('order_nx'..i, 'order_n'..i, order.x[i] + 22, 0.5, 'expoOut')
                doTweenX('order_infx'..i, 'order_inf'..i, order.x[i] + 22, 0.5, 'expoOut')
                doTweenX('order_enex'..i, 'order_ene'..i, order.x[i] + 22, 0.5, 'expoOut')
                doTweenX('order_descx'..i, 'order_desc'..i, order.x[i] + 24, 0.5, 'expoOut')
                doTweenX('order_rewardx'..i, 'order_reward'..i, order.x[i] + 60, 0.5, 'expoOut')
            end
        end


    else -- on close orders menu

        menu.select = 'main'

        doTweenAlpha('diff_square', 'diff_square', 0, 0.5, 'expoIn')
        doTweenAlpha('order_backa', 'order_back', 0, 0.5, 'expoIn')
        doTweenAlpha('icon_backa', 'icon_back', 0, 0.5, 'expoIn')
        doTweenAlpha('ordertitlea', 'order_title', 0, 0.5, 'expoIn')
        doTweenAlpha('orderselecta', 'order_select', 0, 0.5, 'expoIn')

        doTweenX('icon_backx', 'icon_back', 10, 0.5, 'expoIn')
        doTweenX('order_backx', 'order_back', 10, 0.5, 'expoIn')

        for i = 1, 6 do

            doTweenAlpha('ordera'..i, 'order'..i, 0, 0.5, 'expoIn')
            doTweenX('orderx'..i, 'order'..i, order.x[i] - 40, 0.5, 'expoIn')

            if getDataFromSave('TH2L', 'order'..i) ~= '---' then

                doTweenAlpha('order_stagea'..i, 'order_stage'..i, 0, 0.5, 'expoIn')
                doTweenAlpha('order_na'..i, 'order_n'..i, 0, 0.5, 'expoIn')
                doTweenAlpha('order_infa'..i, 'order_inf'..i, 0, 0.5, 'expoIn')
                doTweenAlpha('order_enea'..i, 'order_ene'..i, 0, 0.5, 'expoIn')
                doTweenAlpha('order_desca'..i, 'order_desc'..i, 0, 0.5, 'expoIn')
                doTweenAlpha('order_rewarda'..i, 'order_reward'..i, 0, 0.5, 'expoIn')

                doTweenX('order_stagex'..i, 'order_stage'..i, order.x[i] + 100 - 40, 0.5, 'expoIn')
                doTweenX('order_nx'..i, 'order_n'..i, order.x[i] + 22 - 40, 0.5, 'expoIn')
                doTweenX('order_infx'..i, 'order_inf'..i, order.x[i] + 22 - 40, 0.5, 'expoIn')
                doTweenX('order_enex'..i, 'order_ene'..i, order.x[i] + 22 - 40, 0.5, 'expoIn')
                doTweenX('order_descx'..i, 'order_desc'..i, order.x[i] + 24 - 40, 0.5, 'expoIn')
                doTweenX('order_rewardx'..i, 'order_reward'..i, order.x[i] + 60 - 40, 0.5, 'expoIn')
            end
        end

    end
end





function onPopup(anim, name, v1, v2)

    if anim == 'open' then

        menu.select = 'popup'

        doTweenAlpha('diff_square', 'diff_square', 0.9, 1, 'expoOut')

        -- rectangulos 


        doTweenY('popup0', 'popup0.scale', 0.3, 0.5, 'elasticOut')
        doTweenY('popup1', 'popup1.scale', 0.285, 0.5, 'elasticOut')
        doTweenY('popup2', 'popup2.scale', 0.2735, 0.7, 'expoOut')

        doTweenY('popup_backdrop', 'popup_backdrop.scale', gScale, 0.7, 'expoOut')
        doTweenY('popup_backdrop2', 'popup_backdrop2.scale', gScale, 0.7, 'expoOut')

        -- texto
        makeTxt('popup_title', dialogTable['UNLOCK_SONG'], 1280, 30, 0, 275 + 50); setTextFont('popup_title', 'onest.ttf'); setTextBorder('popup_title', 4, '181821')

        makeTxt('popup_desc', dialogTable['BUY_SONG_1']..''..string.upper(info.names[v1])..''..dialogTable['BUY_SONG_2'], 540, 18, 0, 320 + 50)
        setTextFont('popup_desc', 'onest.ttf'); setTextBorder('popup_title', 3, '181821'); screenCenter('popup_desc')

        setProperty('popup_desc.y', getProperty('popup_desc.y') + 50); setProperty('popup_title.y', getProperty('popup_desc.y') - 50); 
        doTweenY('popup_desc', 'popup_desc', getProperty('popup_desc.y') - 50, 0.7, 'expoOut'); doTweenY('popup_title', 'popup_title', getProperty('popup_desc.y') - 100, 0.7, 'expoOut')

        -- botones
        makeUI('rec_accept', 'rec', 445 + 40, 430 + 11 +50); makeUI('rec_denied', 'rec', 641 + 40, 430 + 11 +50)
        makeUI('accept', 'baccept', 445, 430 +50); makeUI('denied', 'bdenied', 641, 430 +50)
        makeUI('icon_accept', 'accept', 445, 430 +50); makeUI('icon_denied', 'denied', 641, 430 +50)
        makeTxt('txt_accept', 'Oke!', 74, 24, 445 + 60, 430 + 18 +50); setTextFont('txt_accept', 'righteous.ttf')
        makeTxt('txt_denied', 'Nah.', 74, 24, 641 + 60, 430 + 18 +50); setTextFont('txt_denied', 'righteous.ttf')
        makeLuaSprite('box_accept', '', 445, 430); makeGraphic('box_accept', 190, 60)
        makeLuaSprite('box_denied', '', 641, 430); makeGraphic('box_denied', 190, 60)

        doTweenY('rec_accepty', 'rec_accept', 430 + 11, 0.7, 'expoOut'); doTweenY('rec_deniedy', 'rec_denied', 430 + 11, 0.7, 'expoOut')
        doTweenY('accepty', 'accept', 430, 0.7, 'expoOut'); doTweenY('deniedy', 'denied', 430, 0.7, 'expoOut')
        doTweenY('icon_accepty', 'icon_accept', 430, 0.7, 'expoOut'); doTweenY('icon_deniedy', 'icon_denied', 430, 0.7, 'expoOut')
        doTweenY('txt_accepty', 'txt_accept', 430 + 18, 0.7, 'expoOut'); doTweenY('txt_deniedy', 'txt_denied', 430 + 18, 0.7, 'expoOut')

        if name == 'buy_song' then
            makeUI('icon_price', 'disc', 584, 390 + 50)
            makeTxt('txt_price', info.prices[v1], 74, 24, 623, 391 + 50); setTextFont('txt_price', 'righteous.ttf'); setTextAlignment('txt_price', 'left')

            if getDataFromSave('TH2L', 'discs') < info.prices[v1] then setTextColor('txt_price', 'FF7575') -- texto rojo
            else setTextColor('txt_price', 'FFFFFF') end

            doTweenY('icon_price', 'icon_price', 390, 0.7, 'expoOut'); doTweenY('txt_price', 'txt_price', 391, 0.7, 'expoOut')
        end

    else

        menu.select = 'disabled'

        runTimer('close_popup', 1)
        doTweenAlpha('diff_square', 'diff_square', 0, 1, 'expoOut')
        doTweenY('popup0', 'popup0.scale', 0, 0.5, 'expoOut')
        doTweenY('popup1', 'popup1.scale', 0, 0.5, 'expoOut')
        doTweenY('popup2', 'popup2.scale', 0, 0.5, 'expoOut')
        doTweenY('popup_backdrop', 'popup_backdrop.scale', 0, 0.5, 'expoOut')
        doTweenY('popup_backdrop2', 'popup_backdrop2.scale', 0, 0.5, 'expoOut')

        setProperty('popup_title.alpha', 0); setProperty('popup_desc.alpha', 0)

        setProperty('rec_accept.alpha', 0); setProperty('accept.alpha', 0); setProperty('icon_accept.alpha', 0); setProperty('txt_accept.alpha', 0);
        setProperty('rec_denied.alpha', 0); setProperty('denied.alpha', 0); setProperty('icon_denied.alpha', 0); setProperty('txt_denied.alpha', 0);

        if name == 'buy_song' then
            setProperty('icon_price.alpha', 0); setProperty('txt_price.alpha', 0);
        end

    end
end



function difficultySelect()
    if not getDataFromSave('TH2L', 'check_diff') then
        setDataFromSave('TH2L', 'check_diff', true); removeLuaSprite('check_diff')
    end

    menu.select = 'difficulty'
    playSound('ui/open')

    doTweenAlpha('diff_square', 'diff_square', 0.95, 0.5, 'expoOut'); setProperty('diff_info.alpha', 1)
    setProperty('harmless.alpha', 1); setProperty('standard.alpha', 1); setProperty('bloodmoon.alpha', 1)

    setProperty('txt-h.alpha', 1); setProperty('sdw_rank-h.alpha', 1); setProperty('rank-h.alpha', 1); setProperty('level-h.alpha', 1); setProperty('percent-h.alpha', 1)
    setProperty('txt-s.alpha', 1); setProperty('sdw_rank-s.alpha', 1); setProperty('rank-s.alpha', 1); setProperty('level-s.alpha', 1); setProperty('percent-s.alpha', 1)
    setProperty('txt-b.alpha', 1); setProperty('sdw_rank-b.alpha', 1); setProperty('rank-b.alpha', 1); setProperty('level-b.alpha', 1); setProperty('percent-b.alpha', 1)

    setProperty('diff_name.alpha', 1); setProperty('diff_desc.alpha', 1)
end














-- song functions

function makeSong(id, y)

    if not getDataFromSave('TH2L', 'lock-'..info.names[id]) then

        makeUI('song' .. id, 'song', 817 + 300, y)

        makeSongColor('color_song' .. id, getProperty('song' .. id .. '.x') + 30, y + 22, info.colors[id])

        makeTxt('sdw_song' .. id, string.upper(info.names[id]), 0, 24, getProperty('song' .. id .. '.x') + 40, y + 31); setTextFont('sdw_song' .. id, 'stalinist.ttf')
        setTextBorder('sdw_song' .. id, 2.5, '181821'); setTextColor('sdw_song' .. id, '181821')

        makeTxt('txt_song' .. id, string.upper(info.names[id]), 0, 24, getProperty('song' .. id .. '.x') + 40, y + 27); setTextFont('txt_song' .. id, 'stalinist.ttf')
        setTextBorder('txt_song' .. id, 2.5, '181821')

        makeTxt('time_song' .. id, info.duration.bf[id], 46, 13, getProperty('song' .. id .. '.x') + 95, y + 76); setTextFont('time_song' .. id, 'onest.ttf')
        setTextColor('time_song' .. id, '181821')

        makeTxt('art_song' .. id, info.artist.bf[id], 0, 13, getProperty('song' .. id .. '.x') + 145, y + 76); setTextFont('art_song' .. id, 'onest.ttf')

        makeTxt('sdw_rank' .. id, info.ranks[getDataFromSave('TH2L', getDataFromSave('TH2L', 'difficulty') .. '' .. data.singer..' '..info.names[id]) + 1], 95, 44, getProperty('song' .. id .. '.x') + 378, y + 12); setTextFont('sdw_rank' .. id, 'righteous.ttf')
        setTextColor('sdw_rank' .. id, '181821'); setTextBorder('sdw_rank' .. id, 3, '181821', 'outline')

        makeTxt('rank_song' .. id, info.ranks[getDataFromSave('TH2L', getDataFromSave('TH2L', 'difficulty') .. '' .. data.singer..' '..info.names[id]) + 1], 95, 44, getProperty('song' .. id .. '.x') + 378, y + 8); setTextFont('rank_song' .. id, 'righteous.ttf')
        setTextBorder('rank_song' .. id, 3, '181821', 'outline')

        makeUI('crush' .. id, 'crush', getProperty('song' .. id .. '.x') + 300, y)
        addAnimationByPrefix('crush' .. id, 'nocrush', 'nocrush')

        if id > 1 then
            setObjectOrder('song'..id, getObjectOrder('crush'..id - 1) + 1)
            setObjectOrder('color_song'..id, getObjectOrder('crush'..id - 1) + 2)
            setObjectOrder('sdw_song'..id, getObjectOrder('crush'..id - 1) + 3)
            setObjectOrder('txt_song'..id, getObjectOrder('crush'..id - 1) + 4)
            setObjectOrder('time_song'..id, getObjectOrder('crush'..id - 1) + 5)
            setObjectOrder('art_song'..id, getObjectOrder('crush'..id - 1) + 6)
            setObjectOrder('sdw_rank'..id, getObjectOrder('crush'..id - 1) + 7)
            setObjectOrder('rank_song'..id, getObjectOrder('crush'..id - 1) + 8)
            setObjectOrder('crush'..id, getObjectOrder('crush'..id - 1) + 9)
        end

        if not getDataFromSave('TH2L', menu.diff .. '' .. getDataFromSave('TH2L', 'singer') .. ' ' .. info.names[id] .. '-crush') then
            playAnim('crush' .. id, 'nocrush')
        end

    else

        makeUI('song' .. id, 'locked', 817 + 300, y)

    end

    makeLuaSprite('box_song' .. id, '', 817, y); makeGraphic('box_song' .. id, 462, 121, 'FFFFFF'); setObjectCamera('box_song' .. id, 'other')
end

function setXToSong(tag, x)
    setProperty('song' .. tag .. '.x', x)
    setProperty('box_song' .. tag .. '.x', x)

    if not getDataFromSave('TH2L', 'lock-'..info.names[id]) then
    setProperty('color_song' .. tag .. '.x', x + 30)
    setProperty('sdw_song' .. tag .. '.x', x + 40)
    setProperty('txt_song' .. tag .. '.x', x + 40)
    setProperty('time_song' .. tag .. '.x', x + 95)
    setProperty('art_song' .. tag .. '.x', x + 145)
    setProperty('sdw_rank' .. tag .. '.x', x + 378)
    setProperty('rank_song' .. tag .. '.x', x + 378)
    setProperty('crush' .. tag .. '.x', x + 300)
    end
end

function doSongX(tag, id, x, duration, ease)
    doTweenX(tag .. 'song' .. id, 'song' .. id, x, duration, ease) -- song banner
    doTweenX(tag .. 'box_song' .. id, 'box_song' .. id, x, duration, ease) -- song hitbox

    if not getDataFromSave('TH2L', 'lock-'..info.names[id]) then
    doTweenX(tag .. 'color_song' .. id, 'color_song' .. id, x + 30, duration, ease) -- song banner
    doTweenX(tag .. 'sdw_song' .. id, 'sdw_song' .. id, x + 40, duration, ease) -- song shadow txt
    doTweenX(tag .. 'txt_song' .. id, 'txt_song' .. id, x + 40, duration, ease) -- song txt
    doTweenX(tag .. 'time_song' .. id, 'time_song' .. id, x + 95, duration, ease) -- song time
    doTweenX(tag .. 'art_song' .. id, 'art_song' .. id, x + 145, duration, ease) -- song artist
    doTweenX(tag .. 'sdw_rank' .. id, 'sdw_rank' .. id, x + 378, duration, ease) -- song shadow rank
    doTweenX(tag .. 'rank_song' .. id, 'rank_song' .. id, x + 378, duration, ease) -- song rank
    doTweenX(tag .. 'crush' .. id, 'crush' .. id, x + 300, duration, ease) -- song crush
    end
end

function songythingthatisunnecesaryandithinkitskindabuggylmao(tag, id, y, duration, ease)



    doTweenY(tag .. 'song' .. id, 'song' .. id, y, duration, ease) -- song banner
    doTweenX(tag .. 'box_song' .. id, 'box_song' .. id, y, duration, ease) -- song hitbox

    if not getDataFromSave('TH2L', 'lock-'..info.names[id]) then
    doTweenY(tag .. 'color_song' .. id, 'color_song' .. id, y + 22, duration, ease) -- song banner
    doTweenY(tag .. 'sdw_song' .. id, 'sdw_song' .. id, y + 31, duration, ease) -- song shadow txt
    doTweenY(tag .. 'txt_song' .. id, 'txt_song' .. id, y + 27, duration, ease) -- song txt
    doTweenY(tag .. 'time_song' .. id, 'time_song' .. id, y + 76, duration, ease) -- song time
    doTweenY(tag .. 'art_song' .. id, 'art_song' .. id, y + 76, duration, ease) -- song artist
    doTweenY(tag .. 'sdw_rank' .. id, 'sdw_rank' .. id, y + 12, duration, ease) -- song shadow rank
    doTweenY(tag .. 'rank_song' .. id, 'rank_song' .. id, y + 8, duration, ease) -- song rank
    doTweenY(tag .. 'crush' .. id, 'crush' .. id, y, duration, ease) -- song crush
    end
end

function doSongAlpha(tag, id, alpha, duration, ease)
    doTweenAlpha(tag .. 'song' .. id, 'song' .. id, alpha, duration, ease) -- song banner
    if not getDataFromSave('TH2L', 'lock-'..info.names[id]) then
    doTweenAlpha(tag .. 'color_song' .. id, 'color_song' .. id, math.floor(alpha), duration, ease) -- song banner
    doTweenAlpha(tag .. 'sdw_song' .. id, 'sdw_song' .. id, math.floor(alpha), duration, ease) -- song shadow txt
    doTweenAlpha(tag .. 'txt_song' .. id, 'txt_song' .. id, alpha, duration, ease) -- song txt
    doTweenAlpha(tag .. 'time_song' .. id, 'time_song' .. id, alpha, duration, ease) -- song time
    doTweenAlpha(tag .. 'art_song' .. id, 'art_song' .. id, alpha, duration, ease) -- song artist
    doTweenAlpha(tag .. 'sdw_rank' .. id, 'sdw_rank' .. id, math.floor(alpha), duration, ease) -- song shadow rank
    doTweenAlpha(tag .. 'crush' .. id, 'crush' .. id, alpha, duration, ease) -- song crush
    doTweenAlpha(tag .. 'rank_song' .. id, 'rank_song' .. id, alpha, duration, ease) -- song rank
    end
end




function makeUI(tag, name, x, y)
    makeAnimatedLuaSprite(tag, 'main', x, y); addLuaSprite(tag)
    addAnimationByPrefix(tag, name, name); setObjectCamera(tag, 'other')
    callMethod(tag .. '.scale.set', {gScale, gScale})
    setProperty(tag .. '.antialiasing', true)
    updateHitbox(tag)
end

function makeSongColor(tag, x, y, color)
    makeLuaSprite(tag, '', x, y); addLuaSprite(tag)
    makeGraphic(tag, 320, 49, color); setObjectCamera(tag, 'other')
    setBlendMode(tag, 'add')
end

function makeTxt(tag, text, width, size, x, y)
    makeLuaText(tag, text, width, x, y); addLuaText(tag); setProperty(tag .. '.antialiasing', true)
    setObjectCamera(tag, 'other'); setTextSize(tag, size); setTextBorder(tag, 0); setObjectOrder(tag, math.floor(getObjectOrder(tag) - 3))
end



function mouseOverlaps(obj)
    mX = getMouseX('other')
    mY = getMouseY('other')
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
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
