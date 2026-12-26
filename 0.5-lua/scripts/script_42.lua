function onEndSong() return Function_Stop end

function onPause() return Function_Stop end

function onGameOver() return Function_Stop end

gs = 0.667
txtorder = 0
menuid = 0
butanim = 0
cancheck = false
pagename = ''

function onSongStart()
    playMusic('ost/solarwishes', 0.8 * getDataFromSave('TH2L', 'music'), true)
end

function onCreate()

    precacheMusic('ost/solarwishes')
    --setProperty('loopSong', true)

    dialogTable = getSortedCSV('dialogs/gacha.csv', getDataFromSave('TH2L', 'language'))
    dialogFont = 'onest.ttf'
    ----  BACKGROUND
    makeLuaSprite('_', ''); addLuaSprite('_')
    makeGraphic('_', 1280, 720, '181821')
    setObjectCamera('_', 'other')

    makeSprite('bg', 'game_interface/gacha/bg', 0, 0)
    screenCenter('bg')

    makeSprite('bg2', 'game_interface/gacha/bg', 0, 0)
    screenCenter('bg2'); setBlendMode('bg2', 'add')

    makeSprite('sun', 'game_interface/gacha/sun', 0, 0)
    screenCenter('sun'); setBlendMode('sun', 'add')
    

    makeSprite('deco0', 'game_interface/gacha/stars', 10, 581 - 200)
    makeSprite('deco1', 'game_interface/gacha/stars', 1188, 62 + 200)
    setProperty('deco1.flipX', true); setProperty('deco1.flipY', true)

    -- anim

    callMethod('sun.scale.set', {0,0})
    startTween('sun_s', 'sun.scale', {x = gs, y = gs}, 2, {ease = 'expoOut'})
    doTweenAngle('sun', 'sun', 0, 0.01)
    cansun = false; runTimer('cansun', 2)

    callMethod('bg.scale.set', {gs,0}); callMethod('bg2.scale.set', {gs,0})
    doTweenY('bg', 'bg.scale', gs, 1, 'expoOut')
    doTweenY('bg2', 'bg2.scale', gs, 1, 'expoOut')
    doTweenAlpha('bg2a', 'bg2', 0, 2, 'expoOut')

    doTweenY('deco0', 'deco0', 581, 1, 'expoOut')
    doTweenY('deco1', 'deco1', 62, 1, 'expoOut')



    ----  UPPER
    makeSprite('back', 'game_interface/exit', 24, 22 - 60)
    makeSprite('iback', 'game_interface/back', 24, 22 - 60)

    makeSprite('help', 'game_interface/buttom', 77, 22 - 60)
    makeSprite('ihelp', 'game_interface/help', 77, 22 - 60)

    makeSprite('cd', 'game_interface/cds', 1084, 13 - 60)
    makeText('cdt', getDataFromSave('TH2L', 'discs'), 0, 1151, 29 - 60, 24)
    setTextFont('cdt', 'righteous.ttf')

    makeSprite('key', 'game_interface/keys', 804 + 145, 13 - 60)
    makeText('keyt', getDataFromSave('TH2L', 'keys'), 0, 870 + 145, 29 - 60, 24)
    setTextFont('keyt', 'righteous.ttf')

    -- anim

    doTweenY('back', 'back', 22, 1.2, 'expoOut')
    doTweenY('iback', 'iback', 22, 1.2, 'expoOut')

    doTweenY('help', 'help', 22, 1.2, 'expoOut')
    doTweenY('ihelp', 'ihelp', 22, 1.2, 'expoOut')

    doTweenY('cd', 'cd', 13, 1.2, 'expoOut')
    doTweenY('cdt', 'cdt', 29, 1.2, 'expoOut')

    doTweenY('key', 'key', 13, 1.2, 'expoOut')
    doTweenY('keyt', 'keyt', 29, 1.2, 'expoOut')




    ----  BOARDS

    makeSprite('board0', 'game_interface/gacha/board', 0, 127)
    makeSprite('board1', 'game_interface/gacha/board', 924, 127)

    makeText('invt0', dialogTable['inventory'], getProperty('board0.width'), getProperty('board0.x'), getProperty('board0.y') + 22, 24)
    setTextColor('invt0', '6E3839')

    makeText('invt1', dialogTable['inventory'], getProperty('board0.width'), getProperty('board0.x'), getProperty('board0.y') + 410, 24)
    setTextColor('invt1', '6E3839')

    makeText('rwdt0', dialogTable['reward'], getProperty('board1.width'), getProperty('board1.x'), getProperty('board1.y') + 22, 24)
    setTextColor('rwdt0', '6E3839')

    makeText('rwdt1', dialogTable['reward'], getProperty('board1.width'), getProperty('board1.x'), getProperty('board1.y') + 410, 24)
    setTextColor('rwdt1', '6E3839')

    -- anim

    doTweenX('board0', 'board0', 98, 1.2, 'expoOut'); doTweenX('board1', 'board1', 824, 1.2, 'expoOut')
    doTweenX('invt0', 'invt0', 98, 1.2, 'expoOut'); doTweenX('invt1', 'invt1', 98, 1.2, 'expoOut')
    doTweenX('rwdt0', 'rwdt0', 824, 1.2, 'expoOut'); doTweenX('rwdt1', 'rwdt1', 824, 1.2, 'expoOut')



    ----     INV BUTTOMS
    butname = {'chars', 'pets', 'singerskins', 'noteskins', 'extrasongs', '?', '?'}
    
    for i = 0, 6 do
        makeSprite('but'..i, 'game_interface/gacha/buttom', 0, 192 + (50 * i))
        makeSprite('sbut'..i, 'game_interface/gacha/select', 0, 192 + (50 * i)); setProperty('sbut'..i..'.visible', false)

        makeText('butt'..i, dialogTable[butname[i+1]], getProperty('but'..i..'.width'), getProperty('but'..i..'.x'), getProperty('but'..i..'.y') + 4, 24)
        setTextColor('butt'..i, '6E3839')

        runTimer('but'..i, 0.04 * i)
    end

    

    setProperty('butt5.alpha', 0.5); setProperty('but5.alpha', 0.5)
    setProperty('butt6.alpha', 0.5); setProperty('but6.alpha', 0.5)

    ----     LOCKER
    makeAnim('light', 'game_interface/gacha/light', 963, 0)
    addAnimationByPrefix('light', '_', 'idle', 24, true)
    screenCenter('light', 'y')

    makeAnim('light2', 'game_interface/gacha/light', 963, 0)
    addAnimationByPrefix('light2', '_', 'idle', 17, true)
    screenCenter('light2', 'y'); setBlendMode('light2', 'add')

    callMethod('light2.scale.set', {gs + 0.1, gs + 0.1})
    setProperty('light2.alpha', 0.1)

    makeSprite('base', 'game_interface/gacha/base', 978, 127)
    screenCenter('base', 'y'); --setProperty('base.y', getProperty('base.y') - 6)

    makeAnim('lock', 'game_interface/gacha/lock', 1034, 0)
    addAnimationByPrefix('lock', '_', 'idle', 17, true)
    screenCenter('lock', 'y'); setProperty('lock.y', getProperty('lock.y') - 12)

    makeText('rewardt', '', 300, 850, 320, 26); setTextBorder('rewardt', 3, '6E3839')
    makeText('rewardtw', '', 300, 850, 320, 26); setTextBorder('rewardtw', 6, 'FFFFFF'); setBlendMode('rewardtw', 'add')
    setProperty('rewardt.alpha', 0); setProperty('rewardtw.alpha', 0)

    makeSprite('baseli', 'game_interface/gacha/baselight', 978 - 30, 127)
    screenCenter('baseli', 'y'); setProperty('baseli.y', getProperty('baseli.y') - 6)
    setBlendMode('baseli', 'add'); setProperty('baseli.alpha', 0)
    doTweenAlpha('baseli', 'baseli', 0, 0.01)

    makeSprite('baseli2', 'game_interface/gacha/baselight', 978 - 120, 127)
    screenCenter('baseli2', 'y'); setProperty('baseli2.y', getProperty('baseli2.y') - 6)
    setBlendMode('baseli2', 'add'); setProperty('baseli2.alpha', 0)

    makeAnim('baseanim', 'game_interface/press', 965, 315)
    addAnimationByPrefix('baseanim', '_', 'press idle', 18, false)
    callMethod('baseanim.scale.set', {3.3, 3.3}); setBlendMode('baseanim', 'add')
    setProperty('baseanim.antialiasing', false); setProperty('baseanim.color', 0xFFDE8A)

    -- anim

    doTweenX('xlight', 'light', 863, 1, 'expoOut'); doTweenX('xlight2', 'light2', 863, 1, 'expoOut')
    doTweenX('xbase', 'base', 878, 1, 'expoOut'); doTweenX('xlock', 'lock', 934, 1, 'expoOut')
    doTweenX('xbaseli', 'baseli', 878 - 30, 1, 'expoOut')




    --------------------------------------------------------------------------------------------------

    createInstance('backdrop', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    loadGraphic('backdrop', 'backdrop0'); addInstance('backdrop')
    setObjectCamera('backdrop', 'other'); setProperty('backdrop.velocity.y', 20); setProperty('backdrop.velocity.x', -20)
    setProperty('backdrop.alpha', 0); setBlendMode('backdrop', 'add')

    ----     DECO

    makeSprite('bar0', 'game_interface/gacha/bar', 0, 0 - 60)
    makeSprite('bar1', 'game_interface/gacha/bar', 0, 671 + 60); setProperty('bar1.flipY', true)

    ----     UPPER

    makeSprite('upper0', 'game_interface/gacha/upper1', 90, 32 -70)
    makeSprite('upper1', 'game_interface/gacha/upper2', 193, 32 -80)
    makeSprite('upper2', 'game_interface/gacha/upper3', 440, 32 -100)
    makeSprite('upper3', 'game_interface/gacha/upper2', 853, 32 -80)
    makeSprite('upper4', 'game_interface/gacha/upper1', 1100, 32 -70)

    makeText('upper1t', '12', getProperty('upper1.width'), getProperty('upper1.x'), -60, 24)
    setTextColor('upper1t', '6E3839')

    makeText('upper2t', '1234', getProperty('upper2.width'), getProperty('upper2.x'), -60, 36)
    setTextBorder('upper2t', 2.5, '6E3839')

    makeText('upper3t', '12', getProperty('upper3.width'), getProperty('upper3.x'), -60, 24)
    setTextColor('upper3t', '6E3839')



    ----     MENU

    makeSprite('menu', 'game_interface/gacha/menu', 0, 0); screenCenter('menu', 'xy')
    callMethod('menu.scale.set', {gs + 0.2,0})

    makeSprite('mback', 'game_interface/gacha/exit', 177, 120 - 15); setProperty('mback.alpha', 0)
    makeSprite('miback', 'game_interface/gacha/x', 177, 120 - 15); setProperty('miback.alpha', 0)

    
end

function onCreatePost()
    makeSprite('cursor', 'game_interface/cursor_g', 0, 0)

    makeLuaSprite('flash', ''); addLuaSprite('flash')
    makeGraphic('flash', 1280, 720, 'FFFFFF'); setBlendMode('flash', 'add')
    setObjectCamera('flash', 'other'); setProperty('flash.alpha', 0)
end


function subMenu(type, cat)
    if type == 1 then
        -- anim
        playSound('ui/open', 0.5 * getDataFromSave('TH2L', 'sound'), 'open')
        menuid = 1
        doTweenAlpha('backdrop', 'backdrop', .9, .5, 'expoOut')
        startTween('menu', 'menu.scale', {x = gs, y = gs}, 0.5, {ease = 'elasticOut'})
        doTweenY('bar0', 'bar0', 0, 1, 'expoOut'); doTweenY('bar1', 'bar1', 671, 1, 'expoOut')

        cancelTween('amback'); cancelTween('amiback')
        setProperty('mback.alpha', 1); setProperty('miback.alpha', 1)
        doTweenY('mback', 'mback', 120, 1, 'expoOut'); doTweenY('miback', 'miback', 120, 1, 'expoOut')

        for i = 0, 4 do
            doTweenY('upper'..i, 'upper'..i, 32, 1, 'elasticOut')
        end

        doTweenY('upper1t', 'upper1t', 36, 1, 'elasticOut')
        doTweenY('upper2t', 'upper2t', 41, 1, 'elasticOut')
        doTweenY('upper3t', 'upper3t', 36, 1, 'elasticOut')

        makeSprite('squareselect', 'game_interface/gacha/squareselect', 296, 198)
        setProperty('squareselect.visible', false); setProperty('squareselect.angle', -5)
        doTweenX('ssx', 'squareselect.scale', gs + 0.03, 0.5, 'elasticOut')
        doTweenY('ssy', 'squareselect.scale', gs + 0.03, 0.5, 'elasticOut')

        -- category

        if cat == 0 then -- CHARACTERS
            setTextString('upper1t', dialogTable['extrasongs'])
            setTextString('upper2t', string.upper(dialogTable['chars']))
            setTextString('upper3t', dialogTable['pets'])

            pagename = 'char'; save = 'char'
            catlist = {'gf', 'miku', 'mei'}

        elseif cat == 1 then -- PETS
            setTextString('upper1t', dialogTable['chars'])
            setTextString('upper2t', string.upper(dialogTable['pets']))
            setTextString('upper3t', dialogTable['singerskins'])

            pagename = 'pet'; save = 'pet'
            cancheck = true
            catlist = {'chaos', 'bonzer', 'silverine', 'maia', 'speedz', 'erazor', 'kanxz', 'neru'}

            for p = 1, #catlist do
                if getDataFromSave('TH2L', 'pet_'..catlist[p]) == true then
                    setDataFromSave('TH2L', catlist[p]..'_unlock', true)
                end
            end


        elseif cat == 2 then -- SINGER SKINS
            setTextString('upper1t', dialogTable['pets'])
            setTextString('upper2t', string.upper(dialogTable['singerskins']))
            setTextString('upper3t', dialogTable['noteskins'])

            pagename = 'singer'; save = 'bfskin'
            cancheck = true
            catlist = {'death', 'witch'}

        elseif cat == 3 then -- NOTE SKINS
            setTextString('upper1t', dialogTable['singerskins'])
            setTextString('upper2t', string.upper(dialogTable['noteskins']))
            setTextString('upper3t', dialogTable['extrasongs'])

            pagename = 'note'; save = 'note'
            cancheck = true
            catlist = {'circle', 'line', 'heart', 'diamond', 'moon', 'sun'}

        elseif cat == 4 then -- EXTRA SONGS
            setTextString('upper1t', dialogTable['noteskins'])
            setTextString('upper2t', string.upper(dialogTable['extrasongs']))
            setTextString('upper3t', dialogTable['chars'])

            pagename = 'song'; save = 'song'
            catlist = {'stayed', 'drained'}
            catprice = {7, 7}

        end

        for i = 0, (#catlist - 1) do

            caty = 198
            if i > 3 then caty = 368 end

            if not getDataFromSave('TH2L', catlist[i+1]..'_unlock') then -- if locked
                makeSprite('item'..i, 'game_interface/gacha/itemlock', 296 + (187 * (i % 4)), caty - 15)
                setProperty('item'..i..'.alpha', 0)
                doTweenY('yitem'..i, 'item'..i, caty, 0.5, 'elasticOut')
                doTweenAlpha('aitem'..i, 'item'..i, 1, 0.5, 'expoOut')

                if pagename == 'song' then
                    makeSprite('itempb'..i, 'game_interface/gacha/cd', 296 + 26 + (187 * (i % 4)), caty + 120 - 15)
                    setProperty('itempb'..i..'.alpha', 0)
                    doTweenY('yitempb'..i, 'itempb'..i, caty + 120, 0.5, 'elasticOut')
                    doTweenAlpha('aitempb'..i, 'itempb'..i, 1, 0.5, 'expoOut')

                    makeText('itemt'..i, catprice[i+1]..'K', getProperty('itempb'..i..'.width') - 22, getProperty('itempb'..i..'.x') + 24, caty + 125 - 15, 24)
                    setTextBorder('itemt'..i, 0)
                    setProperty('itemt'..i..'.alpha', 0)
                    doTweenY('yitemt'..i, 'itemt'..i, caty + 125, 0.5, 'elasticOut')
                    doTweenAlpha('aitemt'..i, 'itemt'..i, 1, 0.5, 'expoOut')
                end
            else

                makeSprite('item'..i, 'game_interface/gacha/'..pagename..''..catlist[i+1], 296 + (187 * (i % 4)), caty - 15)
                setProperty('item'..i..'.alpha', 0)
                doTweenY('yitem'..i, 'item'..i, caty, 0.5, 'elasticOut')
                doTweenAlpha('aitem'..i, 'item'..i, 1, 0.5, 'expoOut')

                if pagename == 'singer' or pagename == 'note' then
                    itemt = dialogTable[catlist[i+1]..'n']
                elseif pagename == 'pet' or pagename == 'song' or pagename == 'char' then
                    local f = string.upper(string.sub(catlist[i+1], 1, 1))
                    local r = string.sub(catlist[i+1], 2)
                    itemt = f .. r
                end

                if catlist[i+1] == 'gf' then
                    itemt = dialogTable['gfn']
                end

                makeText('itemt'..i, itemt, getProperty('item'..i..'.width'), getProperty('item'..i..'.x'), caty + 130 - 15, 24)
                setTextBorder('itemt'..i, 3, '6E3839')

                setProperty('itemt'..i..'.alpha', 0)
                doTweenY('yitemt'..i, 'itemt'..i, caty + 130, 0.5, 'elasticOut')
                doTweenAlpha('aitemt'..i, 'itemt'..i, 1, 0.5, 'expoOut')
            end
        end


        if cancheck then
            makeSprite('check', 'game_interface/gacha/check', 0, 0)
            setProperty('check.visible', false)

            makeSprite('check2', 'game_interface/gacha/check', 0, 0)
            setProperty('check2.visible', false)

            for i = 0, (#catlist - 1) do
                if getDataFromSave('TH2L', save) == catlist[i+1] then
                    setProperty('check.visible', true)
                    setProperty('check.x', getProperty('item'..i..'.x') - 5)
                    setProperty('check.y', getProperty('item'..i..'.y') + 10)
                end
            end

            for i = 0, (#catlist - 1) do
                if getDataFromSave('TH2L', 'gfskin') == catlist[i+1] then
                    setProperty('check2.visible', true)
                    setProperty('check2.x', getProperty('item'..i..'.x') - 5)
                    setProperty('check2.y', getProperty('item'..i..'.y') + 10)
                end
            end
        end


    else
        playSound('ui/close', .5 * getDataFromSave('TH2L', 'sound'), 'close')

        cancheck = false
        menuid = 0
        doTweenAlpha('backdrop', 'backdrop', 0, 0.5, 'expoOut')
        startTween('menu', 'menu.scale', {x = gs + 0.2, y = 0}, 0.2, {ease = 'backIn'})
        doTweenY('bar0', 'bar0', -60, 1, 'expoOut'); doTweenY('bar1', 'bar1', 671 + 60, 1, 'expoOut')
        doTweenY('mback', 'mback', 120 - 15, 1, 'expoOut'); doTweenY('miback', 'miback', 120 - 15, 1, 'expoOut')
        doTweenAlpha('amback', 'mback', 0, 1, 'expoOut'); doTweenAlpha('amiback', 'miback', 0, 1, 'expoOut')

        for i = 0, 4 do
            doTweenY('upper'..i, 'upper'..i, 32 - 100, 0.6, 'elasticOut')
            doTweenY('upper'..i..'t', 'upper'..i..'t', -60, 0.6, 'elasticOut')
        end

        for i = 0, 7 do
            doTweenY('yitem'..i, 'item'..i, getProperty('item'..i..'.y') - 15, 0.5, 'elasticOut')
            doTweenAlpha('aitem'..i, 'item'..i, 0, 0.5, 'expoOut')

            if luaSpriteExists('itemt'..i) then
                doTweenY('yitemt'..i, 'itemt'..i, getProperty('itemt'..i..'.y') - 15, 0.5, 'elasticOut')
                doTweenAlpha('aitemt'..i, 'itemt'..i, 0, 0.5, 'expoOut')
            end

            if luaSpriteExists('itempb'..i) then
                doTweenY('yitempb'..i, 'itempb'..i, getProperty('itempb'..i..'.y') - 15, 0.5, 'elasticOut')
                doTweenAlpha('aitempb'..i, 'itempb'..i, 0, 0.5, 'expoOut')
            end
        end

        cancelTween('ssx'); cancelTween('1ssx')
        cancelTween('ssy'); cancelTween('1ssy')
        removeLuaSprite('squareselect')
    end
end









local catsunlocked = {false,false,false,false}

function checkUnlocks()
    -- characters
    local name = {'gf','miku', 'mei'}
    local num = 0
    for i = 1,#name do
        if getDataFromSave('TH2L', name[i]..'_unlock') then
            num = num + 1
        end
    end

    if num == #name then catsunlocked[1] = true end

    -- pets
    local name = {'chaos','bonzer','silverine','maia','speedz','erazor','kanxz','neru'}
    local num = 0
    for i = 1,#name do
        if getDataFromSave('TH2L', name[i]..'_unlock') then
            num = num + 1
        end
    end

    if num == #name then catsunlocked[2] = true end

    -- singer skins
    local name = {'death','witch'}
    local num = 0
    for i = 1,#name do
        if getDataFromSave('TH2L', name[i]..'_unlock') then
            num = num + 1
        end
    end

    if num == #name then catsunlocked[3] = true end

    -- note skins
    local name = {'circle','line','heart','diamond','moon','sun'}
    local num = 0
    for i = 1,#name do
        if getDataFromSave('TH2L', name[i]..'_unlock') then
            num = num + 1
        end
    end

    if num == #name then catsunlocked[4] = true end
end

function randomReward()
    checkUnlocks()

    setProperty('key.x', getProperty('key.x') + getRandomFloat(-5,5))
    setProperty('key.y', getProperty('key.y') + getRandomFloat(-5,5))
    startTween('key', 'key', {x = 804 + 145, y = 13}, 0.4, {ease = 'elasticOut'})

    if catsunlocked[1] == true and catsunlocked[2] == true and catsunlocked[3] == true and catsunlocked[4] == true then
        setTextString('rewardt', string.upper(dialogTable['allunlocked'])); setTextString('rewardtw', string.upper(dialogTable['allunlocked']))

        cancelTween('arewardt'); cancelTween('nrewardt'); cancelTween('srewardt')
        cancelTween('arewardtw'); cancelTween('nrewardtw'); cancelTween('srewardtw')

        setProperty('rewardt.alpha', 1); setProperty('rewardtw.alpha', 1)
        setProperty('rewardt.angle', -25); setProperty('rewardtw.angle', -25)
        callMethod('rewardt.scale.set', {2, 2}); callMethod('rewardtw.scale.set', {1.5, 1.5})

        startTween('srewardt', 'rewardt.scale', {x = 1.1, y = 1.1}, 0.5, {ease = 'elasticInOut'})
        startTween('srewardtw', 'rewardtw.scale', {x = 2, y = 2}, 0.7, {ease = 'circOut'})
        doTweenAlpha('arewardt', 'rewardt', 0, 2, 'expoIn'); doTweenAlpha('arewardtw', 'rewardtw', 0, 2, 'expoOut')
        doTweenAngle('nrewardt', 'rewardt', 0, 0.5, 'elasticOut'); doTweenAngle('nrewardtw', 'rewardtw', 0, 0.5, 'elasticOut')

        setProperty('camOther.zoom', 1.01)
        doTweenZoom('camOther', 'camOther', 1, 0.5, 'elasticOut')

        playSound('rankup', getDataFromSave('TH2L', 'sound'), 'rankup')
        playSound('gem', getDataFromSave('TH2L', 'sound'), 'gem')
        playSound('confirmMenu', getDataFromSave('TH2L', 'sound'), 'confirmMenu')
        playSound('gem2', getDataFromSave('TH2L', 'sound'), 'gem2')
        return
    end

    if getDataFromSave('TH2L', 'gf_unlock') then
        cat = getRandomInt(1,5) -- selects a random category

        if cat == 1 and not catsunlocked[1] then
            item = getRandomInt(1,2)
            name = {'miku', 'mei'}
        elseif cat == 2 and not catsunlocked[2] then
            item = getRandomInt(1,8)
            name = {'chaos','bonzer','silverine','maia','speedz','erazor','kanxz','neru'}
        elseif cat == 3 and not catsunlocked[3] then
            item = getRandomInt(1,2)
            name = {'death','witch'}
        elseif cat == 4 and not catsunlocked[4] then
            item = getRandomInt(1,6)
            name = {'circle','line','heart','diamond','moon','sun'}
        end
    else
        item = 1
        name = {'gf'}
    end

    if not getDataFromSave('TH2L', name[item]..'_unlock') then
        setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') - 1)
        setTextString('keyt', getDataFromSave('TH2L', 'keys'))

        setDataFromSave('TH2L', name[item]..'_unlock', true)
        setTextString('rewardt', string.upper(dialogTable[name[item]])); setTextString('rewardtw', string.upper(dialogTable[name[item]]))

        cancelTween('arewardt'); cancelTween('nrewardt'); cancelTween('srewardt')
        cancelTween('arewardtw'); cancelTween('nrewardtw'); cancelTween('srewardtw')

        setProperty('rewardt.alpha', 1); setProperty('rewardtw.alpha', 1)
        setProperty('rewardt.angle', -25); setProperty('rewardtw.angle', -25)
        scaleObject('rewardt', 2, 2, false); scaleObject('rewardtw', 1.5, 1.5, false)

        startTween('srewardt', 'rewardt.scale', {x = 1.1, y = 1.1}, 0.5, {ease = 'elasticInOut'})
        startTween('srewardtw', 'rewardtw.scale', {x = 2, y = 2}, 0.7, {ease = 'circOut'})
        doTweenAlpha('arewardt', 'rewardt', 0, 2, 'expoIn'); doTweenAlpha('arewardtw', 'rewardtw', 0, 2, 'expoOut')
        doTweenAngle('nrewardt', 'rewardt', 0, 0.5, 'elasticOut'); doTweenAngle('nrewardtw', 'rewardtw', 0, 0.5, 'elasticOut')

        setProperty('camOther.zoom', 1.01)
        doTweenZoom('camOther', 'camOther', 1, 0.5, 'elasticOut')

        playSound('rankup', getDataFromSave('TH2L', 'sound'), 'rankup')
        playSound('gem', getDataFromSave('TH2L', 'sound'), 'gem')
        playSound('confirmMenu', getDataFromSave('TH2L', 'sound'), 'confirmMenu')
        playSound('gem2', getDataFromSave('TH2L', 'sound'), 'gem2')

    else
        randomReward()
    end


    
    
end


function onTimerCompleted(tag)
    for i = 0, 6 do
        if tag == 'but'..i then
            doTweenX('but'..i, 'but'..i, 161, 1, 'expoOut')
            doTweenX('xsbut'..i, 'sbut'..i, 161, 1, 'expoOut')
            doTweenX('butt'..i, 'butt'..i, 161, 1, 'expoOut')
        end
    end

    if tag == 'whitelock' then
        callMethod('lock.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
    end
end


function onTweenCompleted(tag)
    if tag == 'sun' then
        setProperty('sun.angle', 0)
        doTweenAngle('sun', 'sun', 90, 7)
    end

    if tag == 'baseli' then
        if getProperty('baseli.alpha') == 0 then
            doTweenAlpha('baseli', 'baseli', 1, 1, 'sineInOut')
        else
            doTweenAlpha('baseli', 'baseli', 0, 1, 'sineInOut')
        end
    end

    if tag == 'bg2a' then removeLuaSprite('bg2') end

    if tag == 'ssx' then
        doTweenX('1ssx', 'squareselect.scale', gs + 0.06, 0.5, 'elasticOut')
        doTweenY('1ssy', 'squareselect.scale', gs + 0.06, 0.5, 'elasticOut')
    end

    if tag == '1ssx' then
        doTweenX('ssx', 'squareselect.scale', gs + 0.03, 0.3, 'elasticOut')
        doTweenY('ssy', 'squareselect.scale', gs + 0.03, 0.3, 'elasticOut')
    end
end






function onUpdate(elapsed)
    doTweenAngle('cursor', 'cursor', (getMouseX('other') - getProperty('cursor.x')) * 1.4, 0.5, 'expoOut')
    setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

    setProperty('lock.flipX', getRandomBool(50))

    if (getProperty('check.visible') or getProperty('check2.visible')) and menuid == 0 then
        setProperty('check.visible', false)
        setProperty('check2.visible', false)
    end
end


function onUpdatePost()
    -- upper
    if mouseOverlaps('back') then
        if mouseClicked() then
            loadSong('main-menu')
        end

        if getProperty('iback.color') ~= 0xFF3456 then
            playSound('ui/scroll', 0.5 * getDataFromSave('TH2L', 'sound'), 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

            doTweenAngle('back', 'back', 90, 0.5, 'elasticOut')
            callMethod('back.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('iback.color', 0xFF3456)
        end
    else
        if getProperty('iback.color') == 0xFF3456 then
            doTweenAngle('back', 'back', 0, 0.5, 'elasticOut')
            callMethod('back.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('iback.color', 0xFFFFFF)
        end
    end

    if mouseOverlaps('help') then
        if mouseClicked() then
            loadSong('manual')
        end

        if getProperty('ihelp.color') ~= 0x181821 then
            playSound('ui/scroll', 0.5 * getDataFromSave('TH2L', 'sound'), 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

            doTweenAngle('help', 'help', 90, 0.5, 'elasticOut')
            callMethod('help.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('ihelp.color', 0x181821)
        end
    else
        if getProperty('ihelp.color') == 0x181821 then
            doTweenAngle('help', 'help', 0, 0.5, 'elasticOut')
            callMethod('help.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('ihelp.color', 0xFFFFFF)
        end
    end

    -- buttoms

    for i = 0, 4 do
        if mouseOverlaps('but'..i) and menuid == 0 then
            if mouseClicked() then
                subMenu(1, i)
            end

            if not getProperty('sbut'..i..'.visible') then
                playSound('ui/scroll', 0.5 * getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

                startTween('sbut'..i, 'sbut'..i..'.scale', {x = gs + 0.02, y = gs + 0.02}, 0.4, {ease = 'elasticOut'})
                setProperty('sbut'..i..'.visible', true)
                setTextColor('butt'..i, 'FFFFFF')
            end
        else
            if getProperty('sbut'..i..'.visible') then
                startTween('sbut'..i, 'sbut'..i..'.scale', {x = gs, y = gs}, 0.5, {ease = 'elasticOut'})
                setProperty('sbut'..i..'.visible', false)
                setTextColor('butt'..i, '6E3839')
            end
        end
    end

    -- locker
    if mouseOverlaps('base') and menuid == 0 then
        if mouseClicked() and getDataFromSave('TH2L', 'keys') > 0 then
            playAnim('baseanim', '_', true)

            if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.8, 500) end

            cancelTween('bases'); cancelTween('basea')
            callMethod('base.scale.set', {gs + 0.2, gs + 0.2})
            startTween('bases', 'base.scale', {x = gs + 0.03, y = gs + 0.03}, 0.3, {ease = 'elasticInOut'})
            setProperty('base.angle', -5)
            doTweenAngle('basea', 'base', 0, 0.2, 'elasticOut')


            cancelTween('baseli2a'); cancelTween('baseli2')
            callMethod('baseli2.scale.set', {gs, gs}); setProperty('baseli2.alpha', 1)
            startTween('baseli2', 'baseli2.scale', {x = gs + 0.7, y = gs + 0.7}, 1, {ease = 'expoOut'})
            doTweenAlpha('baseli2a', 'baseli2', 0, 1)

            cancelTimer('whitelock'); runTimer('whitelock', 0.1)
            callMethod('lock.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})

            cancelTween('lock')
            callMethod('lock.scale.set', {gs + 0.8, gs + 0.8})
            startTween('lock', 'lock.scale', {x = gs + 0.03, y = gs + 0.03}, 0.7, {ease = 'expoOut'})

            setProperty('flash.alpha', 0.2); doTweenAlpha('flash', 'flash', 0, 0.2)

            randomReward()
        end


        if getProperty('base.scale.x') == gs then

            startTween('light', 'light.scale', {x = gs + 0.05, y = gs + 0.05}, 1.5, {ease = 'expoOut'})
            startTween('base', 'base.scale', {x = gs + 0.03, y = gs + 0.03}, 0.3, {ease = 'elasticOut'})
            startTween('lock', 'lock.scale', {x = gs + 0.07, y = gs + 0.07}, 1, {ease = 'expoOut'})
        end
    else
        if getProperty('base.scale.x') == gs + 0.03 then
            startTween('light', 'light.scale', {x = gs, y = gs}, 1.5, {ease = 'expoOut'})
            startTween('base', 'base.scale', {x = gs, y = gs}, 0.3, {ease = 'elasticOut'})
            startTween('lock', 'lock.scale', {x = gs, y = gs}, 1, {ease = 'expoOut'})
        end
    end





    ----------------------------------------------------------------

    if menuid == 1 then

        for i = 0,7 do
            if luaSpriteExists('item'..i) and getProperty('item'..i..'.angle') < -2 then
                setProperty('squareselect.visible', true)
                setProperty('squareselect.x', getProperty('item'..i..'.x') - 4)
                setProperty('squareselect.y', getProperty('item'..i..'.y') - 4)
            end
        end

        if mouseOverlaps('mback') then
            if mouseClicked() then
                subMenu(0)
            end

            if getProperty('miback.color') ~= 0x6E3839 then
                playSound('ui/scroll', 0.5 * getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

                doTweenAngle('nmback', 'mback', 90, 0.5, 'elasticOut')
                callMethod('mback.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
                setProperty('miback.color', 0x6E3839)
            end
        else
            if getProperty('miback.color') == 0x6E3839 then
                doTweenAngle('nmback', 'mback', 0, 0.5, 'elasticOut')
                callMethod('mback.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                setProperty('miback.color', 0xFFFFFF)
            end
        end

        for i = 0, (#catlist - 1) do
            if mouseOverlaps('item'..i) and getProperty('item'..i..'.alpha') == 1 then

                if getProperty('item'..i..'.angle') ~= -5 then
                    playSound('ui/select3', 0.5 * getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

                    startTween('sitem'..i, 'item'..i..'.scale', {x = gs + 0.03, y = gs + 0.03}, 0.3, {ease = 'elasticOut'})
                    setProperty('item'..i..'.angle', -5)
                end

                if cancheck and mouseClicked() then

                    if (i+1) % 2 == 1 and pagename == 'singer' then save = 'bfskin' end
                    if (i+1) % 2 == 0 and pagename == 'singer' then save = 'gfskin' end

                    if getDataFromSave('TH2L', save) == catlist[i+1] then
                        playSound('ui/_back', 0.5 * getDataFromSave('TH2L', 'sound'), 'uncheck')

                        setDataFromSave('TH2L', save, '')

                        if save ~= 'gfskin' then
                            setProperty('check.visible', false)
                        else
                            setProperty('check2.visible', false)
                        end
                    else
                        if getDataFromSave('TH2L', catlist[i+1]..'_unlock') then
                            playSound('ui/_accept', 0.5 * getDataFromSave('TH2L', 'sound'), 'check')

                            setDataFromSave('TH2L', save, catlist[i+1])

                            if save ~= 'gfskin' then
                                setProperty('check.visible', true)
                                setProperty('check.x', getProperty('item'..i..'.x') - 5)
                                setProperty('check.y', getProperty('item'..i..'.y') - 5)
                                callMethod('check.scale.set', {gs + 0.2, gs + 0.2})
                                startTween('check', 'check.scale', {x = gs, y = gs}, 0.3, {ease = 'elasticInOut'})
                            else
                                setProperty('check2.visible', true)
                                setProperty('check2.x', getProperty('item'..i..'.x') - 5)
                                setProperty('check2.y', getProperty('item'..i..'.y') - 5)
                                callMethod('check2.scale.set', {gs + 0.2, gs + 0.2})
                                startTween('check2', 'check2.scale', {x = gs, y = gs}, 0.3, {ease = 'elasticInOut'})
                            end
                        else
                            playSound('ui/locked', .5 * getDataFromSave('TH2L', 'sound'), 'locked')
                        end
                    end

                    callMethod('item'..i..'.scale.set', {gs - .02, gs - .02})
                    startTween('sitem'..i, 'item'..i..'.scale', {x = gs + .03, y = gs + .03}, .2, {ease = 'expoOut'})
                end
            else
                if getProperty('item'..i..'.angle') == -5 then
                    setProperty('squareselect.visible', false)
                    startTween('sitem'..i, 'item'..i..'.scale', {x = gs, y = gs}, .3, {ease = 'expoOut'})
                    setProperty('item'..i..'.angle', 0)
                end
            end
        end

    end

end












--   CUSTOM FUNC

function makeSprite(tag, dir, x, y)
    makeLuaSprite(tag, dir, x, y);
    setObjectCamera(tag, 'other'); callMethod(tag .. '.scale.set', {gs, gs})
    updateHitbox(tag)
    setProperty(tag .. '.antialiasing', true)
    if tag == 'cursor' then
        addLuaSprite(tag, true)
    else
        addLuaSprite(tag)
    end

    txtorder = getObjectOrder(tag)
end

function makeAnim(tag, dir, x, y)
    makeAnimatedLuaSprite(tag, dir, x, y); addLuaSprite(tag)
    setObjectCamera(tag, 'other'); callMethod(tag .. '.scale.set', {gs, gs})
    updateHitbox(tag)
    setProperty(tag .. '.antialiasing', true)

    txtorder = getObjectOrder(tag)
end

function makeText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag)
    setObjectCamera(tag, 'other'); setTextSize(tag, s)
    setTextFont(tag, 'righteous.ttf'); setTextBorder(tag, 0)
    setProperty(tag .. '.antialiasing', true)

    setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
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
