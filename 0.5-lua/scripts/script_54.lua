function onEndSong() return Function_Stop end
  
function onPause() return Function_Stop end
    
function onGameOver() return Function_Stop end

local musicVol = getDataFromSave('TH2L', 'music')
local sfxVol = getDataFromSave('TH2L', 'sound')

local category = 0

local select = 'main'

local saveName = ''

local allmenus = {
    num = {3, 1, 1, 1, 1},
    names = {'prefs'},
}


local inputsave = {
    'key_left', 'key_basic', 'key_item1',
    'key_down', 'key_sec', 'key_item2',
    'key_up', 'key_special', 'key_pet',
    'key_right', 'key_block', 'key_switch',
}

local inputdefault = {
    keyboard = {
    'LEFT', 'Z', 'ONE',
    'DOWN', 'X', 'TWO',
    'UP', 'C', 'E',
    'RIGHT', 'CONTROL', 'SPACE',
    },
    gamepad = {
    'LEFT', 'Z', 'ONE',
    'DOWN', 'X', 'TWO',
    'UP', 'C', 'E',
    'RIGHT', 'CONTROL', 'SPACE',
    },
}

local disabledKeys = {'WINDOWS', 'CAPSLOCK', 'SCROLL_LOCK', 'BREAK', }

inputhover = -1

gScale = 0.675


function onCreate()
    precacheMusic('ost/options')

    dialogTable = getSortedCSV('dialogs/options.csv', getDataFromSave('TH2L', 'language'))
    dialogFont = 'onest.ttf'

    createInstance('bg', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    loadGraphic('bg', 'backdrop-1'); addInstance('bg')
    setObjectCamera('bg', 'other'); setProperty('bg.velocity.y', 30); setProperty('bg.velocity.x', -30)

    makeUI('icon', 'icon', 65, 21); makeTxt('txttitle', dialogTable['TITLE'], 0, 32, 125, 21); makeTxt('txtcateg', '// '..dialogTable['CAT_0'], 0, 20, 0, 32)
    setProperty('txtcateg.x', getProperty('txttitle.x') + getProperty('txttitle.width') + 12); setProperty('txtcateg.alpha', 0.5)
    makeUI('line', 'line', 54, 81)

    makeTxt('keypress', '', 200, 20, 1030, 32); setTextAlignment('keypress', 'right')

    makeUI('line2', 'line', 54, 635)
    makeUI('back', 'back', 60, 662); makeTxt('txtback', dialogTable['BACK'], 0, 24, 111, 663)

    makeTxt('txtver', 'v0.5', 1280, 24, -40, 663); setTextAlignment('txtver', 'right')


    makeUI('catrec', '2rec', 65, 134); setBlendMode('catrec', 'add')
    makeTxt('txtcat', dialogTable['CATEGORIES'], 373, 20, 65, 143); setProperty('txtcat.alpha', 0.5)

    for i = 0, 4 do
        makeUI('cat'..i, 'category', 83, 181 + (74 * i)); setBlendMode('cat'..i, 'add')
        makeTxt('txtcat'..i, dialogTable['CAT_'..i], 337, 24, 83, 195 + (74 * i))
        setProperty('txtcat'..i..'.alpha', 0.7)
    end

    setProperty('txtcat0.alpha', 1)

    makeUI('catselect', 'select', 83, 181); setBlendMode('catselect', 'add')

    makeUI('optrec', 'rec', 470, 134); setBlendMode('optrec', 'add')
    makeTxt('txtopt', dialogTable['CAT_0'], 757, 20, 470, 143); setProperty('txtopt.alpha', 0.5)

    makeTxt('txtopt', dialogTable['CAT_0'], 757, 20, 470, 143); setProperty('txtopt.alpha', 0.5)
    makeTxt('txtfight', dialogTable['CAT_FIGHT'], 757, 20, 470, 265); setProperty('txtfight.alpha', 0.5)
    makeTxt('txtother', dialogTable['CAT_OTHER'], 757, 20, 470, 378); setProperty('txtother.alpha', 0.5)

    setProperty('txtfight.visible', false); setProperty('txtother.visible', false)

    for i = 0, 4 do
        makeUI('option'..i, 'option', 508, 181 + (74 * i)); setBlendMode('option'..i, 'add')
        makeTxt('txtbut'..i, dialogTable['PREFS_'..i], 0, 24, 540, 194 + (74 * i))
        setProperty('txtbut'..i..'.alpha', 0.7)

        makeTxt('value'..i, '99', 89, 24, 1089, 193 + (74 * i))
        makeUI('bool'..i, 'true', 1088, 188 + (74 * i))
        addAnimationByPrefix('bool'..i, 'true', 'true')
        addAnimationByPrefix('bool'..i, 'false', 'false')
    end

    makeUI('optselect', '2select', 508, 181); setBlendMode('optselect', 'add')


    -- controls cat

    inputid = 0

    makeUI('input_select', 'inselect', 500, 181); setBlendMode('input_select', 'add')

    for h = 0, 3 do
        for v = 0, 2 do
            makeUI('input'..inputid, 'input', 500 + (177 * h), 181 + (119 * v)); setBlendMode('input'..inputid, 'add')
            makeUI('name'..inputid, 'name', 539 + (177 * h), 226 + (119 * v))

            makeTxt('txtinput'..inputid, dialogTable['INPUT_'..inputid], 166, 24, 500 + (177 * h), 192 + (119 * v))
            makeTxt('txtname'..inputid, getDataFromSave('TH2L', inputsave[inputid + 1]) or inputdefault.keyboard[inputid+1], 89, 16, 539 + (177 * h), 230 + (119 * v))
            inputid = inputid + 1
        end
    end

    makeUI('keyb', 'device', 500, 522); setBlendMode('keyb', 'add')
    makeTxt('txtkeyb', dialogTable['KEYBOARD'], 343, 24, 500, 527)

    makeUI('gamep', 'device', 854, 522); setBlendMode('gamep', 'add')
    makeTxt('txtgamep', dialogTable['GAMEPAD'], 343, 24, 854, 527)

    makeUI('device_select', 'deselect', 500, 522); setBlendMode('device_select', 'add')


    -- controls cat alpha

    setProperty('txtfight.visible', false); setProperty('txtother.visible', false)

    setProperty('input_select.visible', false)

    for i = 0, 11 do
        setProperty('input'..i..'.visible', false)
        setProperty('name'..i..'.visible', false)
        setProperty('txtinput'..i..'.visible', false)
        setProperty('txtname'..i..'.visible', false)
    end

    setProperty('keyb.visible', false); setProperty('gamep.visible', false); setProperty('device_select.visible', false)
    setProperty('txtkeyb.visible', false); setProperty('txtgamep.visible', false)

    --

    setProperty('value0.visible', false);
    setProperty('value1.visible', false);
    setProperty('value2.visible', false);
    setProperty('bool3.visible', false); 
    setProperty('bool4.visible', false);

    playAnim('bool0', tostring(getPropertyFromClass('openfl.Lib', 'application.window.fullscreen')))
    playAnim('bool1', tostring(getDataFromSave('TH2L', 'downscroll')))
    playAnim('bool2', tostring(getDataFromSave('TH2L', 'showctrl')))
    setTextString('value3', getDataFromSave('TH2L', 'language'))
    setTextString('value4', getDataFromSave('TH2L', 'voices-lang'))


end

function onCreatePost()

    makeLuaSprite('dark'); addLuaSprite('dark')
    setObjectCamera('dark', 'other'); setBlendMode('dark', 'multiply')
    makeGraphic('dark', 1280, 720, '303841')
    setProperty('dark.alpha', 0)

    makeLuaText('press', dialogTable['PRESS'], 1280, 0, 260); addLuaText('press')
    setTextBorder('press', 0); setTextFont('press', 'righteous.ttf')
    setObjectCamera('press', 'other'); setTextSize('press', 30)
    setProperty('press.alpha', 0)

    makeLuaText('cancel', dialogTable['CANCEL'], 1280, 0, 500); addLuaText('cancel')
    setTextBorder('cancel', 0); setTextFont('cancel', 'righteous.ttf')
    setObjectCamera('cancel', 'other'); setTextSize('cancel', 30)
    setProperty('cancel.alpha', 0)

    makeLuaText('input', '---', 1280, 0); addLuaText('input')
    setTextBorder('input', 0); setTextFont('input', 'righteous.ttf'); screenCenter('input', 'y')
    setObjectCamera('input', 'other'); setTextSize('input', 70)
    setProperty('input.alpha', 0)

    makeLuaSprite('cursor', 'game_interface/cursor_p'); addLuaSprite('cursor')
    callMethod('cursor.scale.set', {0.667,0.667}); updateHitbox('cursor')
    setObjectCamera('cursor', 'other'); setProperty('cursor.antialiasing', true)
end




function onSongStart()
    playMusic('ost/options', 0.8 * musicVol, true)
end



function changeCat(id)

    stopSound('accept'); playSound('ui/select3', 0.75 * getDataFromSave('TH2L', 'sound'), 'accept')
    setSoundPitch('accept', getRandomFloat(1.1, 1.2))
    
    for i = 0, 4 do
        setProperty('option'..i..'.x', 508 + 20)
        doTweenX('option'..i, 'option'..i, 508, 0.6, 'expoOut')

        setProperty('txtbut'..i..'.x', 540 + 20)
        doTweenX('txtbut'..i, 'txtbut'..i, 540, 0.6, 'expoOut')

        setProperty('value'..i..'.x', 1089 + 20)
        doTweenX('value'..i, 'value'..i, 1089, 0.6, 'expoOut')

        setProperty('bool'..i..'.x', 1088 + 20)
        doTweenX('bool'..i, 'bool'..i, 1088, 0.6, 'expoOut')

        setProperty('optselect.x', 508 + 20)
        doTweenX('xoptselect', 'optselect', 508, 0.6, 'expoOut')

        setProperty('value'..i..'.visible', false)
        setProperty('bool'..i..'.visible', false)
        setProperty('option'..i..'.visible', false)
        setProperty('txtbut'..i..'.visible', false)
    end


    if id == 0 then
        for i = 0, 4 do
            setProperty('option'..i..'.visible', true); setProperty('txtbut'..i..'.visible', true);
            setTextString('txtbut'..i, dialogTable['PREFS_'..i])
        end

        setProperty('bool0.visible', true)
        setProperty('bool1.visible', true)
        setProperty('bool2.visible', true)
        setProperty('value3.visible', true)
        setProperty('value4.visible', true)

        playAnim('bool0', tostring(getPropertyFromClass('openfl.Lib', 'application.window.fullscreen')))
        playAnim('bool1', tostring(getDataFromSave('TH2L', 'downscroll')))
        playAnim('bool2', tostring(getDataFromSave('TH2L', 'showctrl')))
        setTextString('value3', getDataFromSave('TH2L', 'language'))
        setTextString('value4', getDataFromSave('TH2L', 'voices-lang'))




    elseif id == 1 then
        for i = 0, 4 do
            setProperty('option'..i..'.visible', true); setProperty('txtbut'..i..'.visible', true);
            setTextString('txtbut'..i, dialogTable['VISUALS_'..i])
        end

        setProperty('bool0.visible', true)
        setProperty('bool1.visible', true)
        setProperty('value2.visible', true)
        setProperty('value3.visible', true)
        setProperty('bool4.visible', true)

        playAnim('bool0', tostring(getDataFromSave('TH2L', 'reducedfx')))
        playAnim('bool1', tostring(getDataFromSave('TH2L', 'reducedmove')))
        setTextString('value2', getDataFromSave('TH2L', 'fps'))
        setTextString('value3', getDataFromSave('TH2L', 'offset') or 0)
        playAnim('bool4', tostring(getDataFromSave('TH2L', 'blood')))




    elseif id == 2 then
        for i = 0, 4 do
            setProperty('option'..i..'.visible', true); setProperty('txtbut'..i..'.visible', true);
            setTextString('txtbut'..i, dialogTable['SOUND_'..i])
        end

        setProperty('value0.visible', true)
        setProperty('value1.visible', true)
        setProperty('value2.visible', true)
        setProperty('value3.visible', true)
        setProperty('bool4.visible', true);

        setTextString('value0', getPropertyFromClass("flixel.FlxG","sound.volume") * 100 .. '%')
        setTextString('value1', getDataFromSave('TH2L', 'music') * 100 .. '%')
        setTextString('value2', getDataFromSave('TH2L', 'sound') * 100 .. '%')
        setTextString('value3', getDataFromSave('TH2L', 'dialog') * 100 .. '%')
        playAnim('bool4', tostring(getDataFromSave('TH2L', 'grunts')))



    elseif id == 4 then
        for i = 0, 1 do
            setProperty('option'..i..'.visible', true); setProperty('txtbut'..i..'.visible', true);
            setTextString('txtbut'..i, dialogTable['OTHER_'..i])
        end

        setProperty('bool0.visible', true)
        setProperty('value1.visible', true)

        for k = 2, 4 do
            setProperty('option'..k..'.visible', false); setProperty('txtbut'..k..'.visible', false)
            setProperty('bool'..k..'.visible', false); setProperty('value'..k..'.visible', false)
        end

        playAnim('bool0', tostring(getDataFromSave('TH2L', 'gamepad-rumble')))
        setTextString('value1', '^_^')

    end



    setTextString('txtcateg', '// '..dialogTable['CAT_'..id])
    setTextString('txtopt', dialogTable['CAT_'..id])
    category = id



    if id ~= 3 then
        setProperty('optselect.visible', true)
        setProperty('txtfight.visible', false); setProperty('txtother.visible', false)

        setProperty('input_select.visible', false)

        for i = 0, 11 do
            setProperty('input'..i..'.visible', false)
            setProperty('name'..i..'.visible', false)
            setProperty('txtinput'..i..'.visible', false)
            setProperty('txtname'..i..'.visible', false)
        end

        setProperty('keyb.visible', false); setProperty('gamep.visible', false); setProperty('device_select.visible', false)
        setProperty('txtkeyb.visible', false); setProperty('txtgamep.visible', false)

        inputhover = -1


    else
        setProperty('optselect.visible', false)
        for k = 0, 4 do
            setProperty('option'..k..'.visible', false); setProperty('txtbut'..k..'.visible', false)
            setProperty('bool'..k..'.visible', false); setProperty('value'..k..'.visible', false)
        end

        setProperty('input_select.visible', true)

        setTextString('txtopt', dialogTable['CAT_SING'])
        setProperty('txtfight.visible', true); setProperty('txtother.visible', true)


        for i = 0, 11 do
            setProperty('input'..i..'.visible', true)
            setProperty('name'..i..'.visible', true)
            setProperty('txtinput'..i..'.visible', true)
            setProperty('txtname'..i..'.visible', true)
        end

        setProperty('keyb.visible', true); setProperty('gamep.visible', true); setProperty('device_select.visible', true)
        setProperty('txtkeyb.visible', true); setProperty('txtgamep.visible', true)
    end


end




function onUpdate(elapsed)

    if keyboardJustPressed('ESCAPE') and select == 'main' then loadSong('main-menu') end -- exit options


    if mouseOverlaps('back') or mouseOverlaps('txtback') then
        if mouseClicked() and select == 'main' then
            loadSong('main-menu')
        end

        setProperty('back.alpha', 1); setProperty('txtback.alpha', 1)
    else
        setProperty('back.alpha', 0.5); setProperty('txtback.alpha', 0.5)
    end


    if mouseOverlaps('catrec') then

        for i = 0, 4 do -- select category
            if mouseOverlaps('cat'..i) then
                if getProperty('cat'..i..'.alpha') ~= 1 then
                    setProperty('cat'..i..'.alpha', 1)
                    doTweenY('catselect', 'catselect', getProperty('cat'..i..'.y'), 0.3, 'expoOut')
                    --setProperty('catselect.y', getProperty('cat'..i..'.y'))

                    stopSound('scroll'); playSound('ui/select3', 0.75 * getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(0.90, 1.05))
                end

                if mouseClicked() and category ~= i then
                    for j = 0, 4 do setProperty('txtcat'..j..'.alpha', 0.7) end
                    setProperty('txtcat'..i..'.alpha', 1)
                    callMethod('txtcat'..i..'.scale.set', {0.9,0.9})
                    startTween('txtcat'..i, 'txtcat'..i..'.scale', {x = 1, y = 1}, 0.7, {ease = 'elasticOut'})

                    callMethod('catselect.scale.set', {gScale*1.1,gScale*1.1})
                    startTween('catselect', 'catselect.scale', {x = gScale, y = gScale}, 0.7, {ease = 'elasticOut'})

                    changeCat(i)
                end
            else
                setProperty('cat'..i..'.alpha', 0.9)
            end
        end

        if getProperty('catselect.alpha') < 1 then
            doTweenAlpha('acatselect', 'catselect', 1, 0.5, 'expoOut')
        end

    else
        if getProperty('catselect.alpha') > 0 then
            doTweenAlpha('acatselect', 'catselect', 0, 0.5, 'expoOut')
        end
    end






    if mouseOverlaps('optrec') then
        for i = 0, 4 do -- select option
            if mouseOverlaps('option'..i) and getProperty('option'..i..'.visible') then
                if getProperty('option'..i..'.alpha') ~= 1 then
                    setProperty('option'..i..'.alpha', 1)
                    setProperty('txtbut'..i..'.alpha', 1)

                    doTweenY('optselect', 'optselect', getProperty('option'..i..'.y'), 0.4, 'expoOut')

                    playSound('ui/select3', 0.75 * getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(0.90, 1.05))
                end

                if mouseClicked() then 
                    if category == 0 then
                        if i == 0 then otherSelect('fullscreen', i, nil) end
                        if i == 1 then boolSwitch('downscroll', i) end
                        if i == 2 then boolSwitch('showctrl', i) end
                        if i == 3 then otherSelect('language', i, nil) end
                        if i == 4 then otherSelect('voices-lang', i, nil) end
                    elseif category == 1 then
                        if i == 0 then boolSwitch('reducedfx', i) end
                        if i == 1 then boolSwitch('reducedmove', i) end
                        if i == 2 then otherSelect('fps', i, nil) end
                        if i == 3 then otherSelect('offset', i, nil) end
                        if i == 4 then boolSwitch('blood', i) end
                    elseif category == 2 then
                        if i == 0 then otherSelect('mastervolume', i, nil) end
                        if i == 1 then otherSelect('music', i, nil) end
                        if i == 2 then otherSelect('sound', i, nil) end
                        if i == 3 then otherSelect('dialog', i, nil) end
                        if i == 4 then boolSwitch('grunts', i, nil) end
                    elseif category == 4 then 
                        if i == 0 then boolSwitch('gamepad-rumble', i) end
                        if i == 1 then otherSelect('credits', i, nil) end
                    end
                end

                if getPropertyFromClass('flixel.FlxG', 'mouse.wheel') ~= 0 then
                    if category == 1 and i == 2 then otherSelect('fps', i, getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
                    if category == 1 and i == 3 then otherSelect('offset', i, getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
                    if category == 2 then
                        if i == 0 then otherSelect('mastervolume', i, getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
                        if i == 1 then otherSelect('music', i, getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
                        if i == 2 then otherSelect('sound', i, getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
                        if i == 3 then otherSelect('dialog', i, getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
                    end
                end
            else
                setProperty('option'..i..'.alpha', 0.9)
                setProperty('txtbut'..i..'.alpha', 0.7)
            end
        end

        doTweenAlpha('aoptselect', 'optselect', 1, 0.3, 'expoOut')
    else
        if getProperty('optselect.alpha') > 0 then
            doTweenAlpha('aoptselect', 'optselect', 0, 0.3, 'expoOut')
        end
    end

    for i = 0, 11 do -- select input
        if mouseOverlaps('input'..i) and category == 3 then
            if inputhover ~= i then
                inputhover = i
                setProperty('input_select.y', getProperty('input'..i..'.y'))
                setProperty('input_select.x', getProperty('input'..i..'.x'))
                setProperty('input_select.alpha', 1)

                stopSound('scroll'); playSound('ui/select3', 0.75 * getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.90, 1.05))
            end

            if mouseClicked() and i == 0 then noteMap(inputsave[1], 'key_left') end
            if mouseClicked() and i == 1 then keyBind(inputsave[2]) end
            if mouseClicked() and i == 2 then keyBind(inputsave[3]) end

            if mouseClicked() and i == 3 then noteMap(inputsave[4], 'key_down') end
            if mouseClicked() and i == 4 then keyBind(inputsave[5]) end
            if mouseClicked() and i == 5 then keyBind(inputsave[6]) end

            if mouseClicked() and i == 6 then noteMap(inputsave[7], 'key_up') end
            if mouseClicked() and i == 7 then keyBind(inputsave[8]) end
            if mouseClicked() and i == 8 then keyBind(inputsave[9]) end


            if mouseClicked() and i == 9 then noteMap(inputsave[10], 'key_right') end
            if mouseClicked() and i == 10 then keyBind(inputsave[11]) end
            if mouseClicked() and i == 11 then keyBind(inputsave[12]) end

        end
    end

end




function onUpdatePost()
    doTweenAngle('cursor', 'cursor', (getMouseX('other') - getProperty('cursor.x')) * 1.4, 0.5, 'expoOut')
    setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

    local keyID = callMethodFromClass('flixel.FlxG', 'keys.firstJustPressed', {''})
    local keyName = callMethodFromClass('flixel.input.keyboard._FlxKey.FlxKey_Impl_', 'toString', {keyID});

    --local gamepadID = callMethodFromClass('flixel.FlxG', 'gamepad.firstJustPressed', {''})
    --local gamepadName = callMethodFromClass('flixel.input.gamepad._FlxKey.FlxKey_Impl_', 'toString', {gamepadID});


    if keyName ~= nil then
        setProperty('keypress.alpha', 0.5); doTweenAlpha('kpa', 'keypress', 0, 0.3, 'circIn')
        scaleObject('keypress', 1.05,1.05,false); startTween('kps', 'keypress.scale', {x = 1, y = 1}, 0.2, {ease = 'expoOut'})
        setTextString('keypress', keyName..' ('..keyID..')')
    end



    if select == 'keybind' or select == 'notemap' then

        if keyName == nil then return end
        for i = 1, #disabledKeys do if keyName == disabledKeys[i] then return end end
        
        setTextString('input', keyName)
        setDataFromSave('TH2L', saveName, keyName)
        setTextString('txtname'..inputhover, getDataFromSave('TH2L', saveName))

        if select == 'notemap' then
            setDataFromSave('TH2L', note, keyID)
        end

        select = 'main'
        stopSound('enter'); playSound('ui/enter', sfxVol, 'enter')

        doTweenAlpha('dark', 'dark', 0, 1, 'expoOut')
        doTweenAlpha('press', 'press', 0, 1, 'expoOut')
        doTweenAlpha('cancel', 'cancel', 0, 1, 'expoOut')
        doTweenAlpha('input', 'input', 0, 1, 'expoOut')

        if keyName == 'Escape' then
            select = 'main'
            note = id
            saveName = save
            doTweenAlpha('dark', 'dark', 0, 1, 'expoOut')
            doTweenAlpha('press', 'press', 0, 1, 'expoOut')
            doTweenAlpha('cancel', 'cancel', 0, 1, 'expoOut')
            doTweenAlpha('input', 'input', 0, 1, 'expoOut')
            setTextString('input', '?')
        end
        
    end
end

function noteMap(save, id)
    select = 'notemap'
    note = id
    saveName = save
    doTweenAlpha('dark', 'dark', 1, 1, 'expoOut')
    doTweenAlpha('press', 'press', 1, 1, 'expoOut')
    doTweenAlpha('cancel', 'cancel', 1, 1, 'expoOut')
    doTweenAlpha('input', 'input', 1, 1, 'expoOut')
    setTextString('input', '?')
    stopSound('accept'); playSound('ui/accept', sfxVol, 'accept')
end

function keyBind(save)
    select = 'keybind'
    saveName = save
    doTweenAlpha('dark', 'dark', 1, 1, 'expoOut')
    doTweenAlpha('press', 'press', 1, 1, 'expoOut')
    doTweenAlpha('cancel', 'cancel', 1, 1, 'expoOut')
    doTweenAlpha('input', 'input', 1, 1, 'expoOut')
    setTextString('input', '?')
    stopSound('accept'); playSound('ui/accept', sfxVol, 'accept')
end

function boolSwitch(save, id)
    if getDataFromSave('TH2L', save) then
        setDataFromSave('TH2L', save, false)
    else
        setDataFromSave('TH2L', save, true)
    end

    playAnim('bool'..id, tostring(getDataFromSave('TH2L', save)))
    stopSound('accept'); playSound('ui/select3', 0.75 * getDataFromSave('TH2L', 'sound'), 'accept')
    setSoundPitch('accept', getRandomFloat(1.1, 1.2))
end

-- A la verga
function round(num)
    local dec = num * 10
    while dec >= 10 do dec = dec - 10 end
    if dec > 5 then return math.ceil(num) else return math.floor(num) end
end

function otherSelect(save, id, amount)
    if save == 'credits' then
        flushSaveData('TH2L')
        loadSong('credits')
    end

    if save == 'mastervolume' then
        if amount == nil then
            if getPropertyFromClass("flixel.FlxG","sound.volume") == 0 or getPropertyFromClass("flixel.FlxG","sound.volume") < 0.25 then
                setPropertyFromClass("flixel.FlxG","sound.volume", 0.25)
            elseif getPropertyFromClass("flixel.FlxG","sound.volume") == 0.25 or getPropertyFromClass("flixel.FlxG","sound.volume") < 0.5 then
                setPropertyFromClass("flixel.FlxG","sound.volume", 0.5)
            elseif getPropertyFromClass("flixel.FlxG","sound.volume") == 0.5 or getPropertyFromClass("flixel.FlxG","sound.volume") < 0.75 then
                setPropertyFromClass("flixel.FlxG","sound.volume", 0.75)
            elseif getPropertyFromClass("flixel.FlxG","sound.volume") == 0.75 or getPropertyFromClass("flixel.FlxG","sound.volume") < 1 then
                setPropertyFromClass("flixel.FlxG","sound.volume", 1)
            elseif getPropertyFromClass("flixel.FlxG","sound.volume") == 1 then
                setPropertyFromClass("flixel.FlxG","sound.volume", 0)
            end
        else
            setPropertyFromClass('flixel.FlxG', 'sound.volume', math.max(0, math.min(1, getPropertyFromClass("flixel.FlxG","sound.volume", 0) + amount * 0.02)))
        end

        setTextString('value'..id, round(getPropertyFromClass("flixel.FlxG", "sound.volume") * 100) .. '%')
    end

    if save == 'music' or save == 'sound' or save == 'dialog' then
        if amount == nil then
            if getDataFromSave('TH2L', save) == 0 or getDataFromSave('TH2L', save) < 0.25 then
                setDataFromSave('TH2L', save, 0.25)
            elseif getDataFromSave('TH2L', save) == 0.25 or getDataFromSave('TH2L', save) < 0.5 then
                setDataFromSave('TH2L', save, 0.5)
            elseif getDataFromSave('TH2L', save) == 0.5 or getDataFromSave('TH2L', save) < 0.75 then
                setDataFromSave('TH2L', save, 0.75)
            elseif getDataFromSave('TH2L', save) == 0.75 or getDataFromSave('TH2L', save) < 1 then
                setDataFromSave('TH2L', save, 1)
            elseif getDataFromSave('TH2L', save) == 1 then
                setDataFromSave('TH2L', save, 0)
            end
        else
            setDataFromSave('TH2L', save, math.max(0, math.min(1, getDataFromSave('TH2L', save) + amount * 0.02)))
        end

        setTextString('value'..id, round(getDataFromSave('TH2L', save) * 100)  .. '%')
    end

    if save == 'music' then setSoundVolume(_, 0.8 * getDataFromSave('TH2L', 'music')) end

    if save == 'fullscreen' then
        if getPropertyFromClass('openfl.Lib', 'application.window.fullscreen') then
            setPropertyFromClass('openfl.Lib', 'application.window.fullscreen', false)
        else
            setPropertyFromClass('openfl.Lib', 'application.window.fullscreen', true)
        end

        playAnim('bool'..id, tostring(getPropertyFromClass('openfl.Lib', 'application.window.fullscreen')))
    end

    if save == 'fps' then
        if amount == nil then
            if getDataFromSave('TH2L', save) == 30 or getDataFromSave('TH2L', save) < 60 then
                setDataFromSave('TH2L', save, 60)
            elseif getDataFromSave('TH2L', save) == 60 or getDataFromSave('TH2L', save) < 120 then
                setDataFromSave('TH2L', save, 120)
            elseif getDataFromSave('TH2L', save) == 120 or getDataFromSave('TH2L', save) < 180 then
                setDataFromSave('TH2L', save, 180)
            elseif getDataFromSave('TH2L', save) == 180 or getDataFromSave('TH2L', save) < 240 then
                setDataFromSave('TH2L', save, 240)
            elseif getDataFromSave('TH2L', save) == 240 then
                setDataFromSave('TH2L', save, 30)
            end
        else
           setDataFromSave('TH2L', save, math.max(30, math.min(240, getDataFromSave('TH2L', save) + amount * 5)))
        end

        setPropertyFromClass('flixel.FlxG', 'drawFramerate', getDataFromSave('TH2L', save))
        setPropertyFromClass('flixel.FlxG', 'updateFramerate', getDataFromSave('TH2L', save))

        setTextString('value'..id, tostring(getDataFromSave('TH2L', save)))

    elseif save == 'offset' then
        if amount == nil then
            if getDataFromSave('TH2L', save) == nil then
                setDataFromSave('TH2L', save, 0)
            end

            if getDataFromSave('TH2L', save) < 300 then
                setDataFromSave('TH2L', save, getDataFromSave('TH2L', save) + 10)
            else
                setDataFromSave('TH2L', save, -300)
            end
        else
            setDataFromSave('TH2L', save, math.max(-300, math.min(300, getDataFromSave('TH2L', save) + amount * 5)))
        end

        setTextString('value'..id, tostring(getDataFromSave('TH2L', save)))
    end

    if save == 'language' then
        if getDataFromSave('TH2L', save) == 'EN' then
            setDataFromSave('TH2L', save, 'ES')
        elseif getDataFromSave('TH2L', save) == 'ES' then
            setDataFromSave('TH2L', save, 'IT')
        elseif getDataFromSave('TH2L', save) == 'IT' then
            setDataFromSave('TH2L', save, 'PT-BR')
        elseif getDataFromSave('TH2L', save) == 'PT-BR' then
            setDataFromSave('TH2L', save, 'EN')
        end

        restartLanguage()

        setTextString('value'..id, tostring(getDataFromSave('TH2L', save)))
    end

    if save == 'voices-lang' then
        if getDataFromSave('TH2L', save) == 'EN' then
            setDataFromSave('TH2L', save, 'ES')
        elseif getDataFromSave('TH2L', save) == 'ES' then
            setDataFromSave('TH2L', save, 'EN')
        end

        setTextString('value'..id, tostring(getDataFromSave('TH2L', save)))
    end

    

    stopSound('accept'); playSound('ui/select3', 0.75 * getDataFromSave('TH2L', 'sound'), 'accept')
    setSoundPitch('accept', getRandomFloat(1.1, 1.2))
end





function restartLanguage()
    dialogTable = getSortedCSV('dialogs/options.csv', getDataFromSave('TH2L', 'language'))

    setTextString('txttitle', dialogTable['TITLE'])
    setTextString('txtcateg', '// '..dialogTable['CAT_0'])
    setTextString('txtback', dialogTable['BACK'])
    setTextString('txtcat', dialogTable['CATEGORIES'])
    setTextString('txtopt', dialogTable['CAT_0'])

    setProperty('txtcateg.x', getProperty('txttitle.x') + getProperty('txttitle.width') + 12)


    setTextString('txtfight', dialogTable['CAT_FIGHT'])
    setTextString('txtother', dialogTable['CAT_OTHER'])

    setTextString('txtkeyb', dialogTable['KEYBOARD'])
    setTextString('txtgamep', dialogTable['GAMEPAD'])

    for i = 0, 11 do
        setTextString('txtinput'..i, dialogTable['INPUT_'..i])
    end

    for i = 0, 4 do
        setTextString('txtcat'..i, dialogTable['CAT_'..i])
    end

    for i = 0, 4 do
        setTextString('txtbut'..i, dialogTable['PREFS_'..i])
    end
end


function makeUI(tag, name, x, y)
    makeAnimatedLuaSprite(tag, 'options', x, y); addLuaSprite(tag)
    addAnimationByPrefix(tag, name, name); setObjectCamera(tag, 'other')
    scaleObject(tag, gScale, gScale, true)
    setProperty(tag .. '.antialiasing', true)
end


function makeTxt(tag, text, width, size, x, y)
    makeLuaText(tag, text, width, x, y); addLuaText(tag); setProperty(tag .. '.antialiasing', true)
    setObjectCamera(tag, 'other'); setTextSize(tag, size); setTextBorder(tag, 0); setObjectOrder(tag, math.floor(getObjectOrder(tag) - 3))
    setTextFont(tag, dialogFont)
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
