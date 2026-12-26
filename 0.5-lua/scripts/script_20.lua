function onEndSong() return Function_Stop end
  
function onPause() return Function_Stop end
    
function onGameOver() return Function_Stop end

local ypos = 0
local xpos = 0

local musicVol = getDataFromSave('TH2L', 'music')
local sfxVol = getDataFromSave('TH2L', 'sound')

local select = 'main'

local saveName = ''

function onCreate() 
    setDataFromSave('TH2L', 'check_options', true)
    precacheMusic('ost/options')

    makeLuaSprite('bg'); addLuaSprite('bg')
    setObjectCamera('bg', 'other')
    makeGraphic('bg', 1280, 720, '303841')

    makeOption('0', 'Sing Left', 'singLeft')
    makeOption('1', 'Sing Down', 'singDown')
    makeOption('2', 'Sing Up', 'singUp')
    makeOption('3', 'Sing Right', 'singRight')

    makeOption('4', 'Basic', 'basicKey')
    makeOption('5', 'Secondary', 'secondaryKey')
    makeOption('6', 'Special', 'specialKey')

    makeOption('7', 'Block', 'blockKey')
    makeOption('8', 'Switch', 'switchKey')
    makeOption('9', 'Item #1', 'slot1Key')
    makeOption('10', 'Item #2', 'slot2Key')
    makeOption('11', 'Pet', 'petKey')
    makeOption('12', 'Pause', 'pauseKey')

    makeOption('13', 'Downscroll', 'downscroll')
    makeOption('14', 'Low HP Bleeding', 'blood')
    makeOption('15', 'Frames Per Second', 'fps')
    makeOption('16', 'Reduced Movements', 'reducedmove')
    makeOption('17', 'Reduced Visual Effects', 'reducedfx')

    makeOption('18', 'Music Volume', 'music')
    makeOption('19', 'Sound Effects Volume', 'sound')
    makeOption('20', 'Dialogs Volume', 'sound')
    makeOption('21', 'Fighter Grunts Volume', 'grunts')

    makeOption('22', 'Game Language', 'language')
    makeOption('23', 'Voices Language', 'voices-lang')

    makeOption('24', 'Gamepad Rumble', 'gamepad-rumble')

    makeOption('25', 'Show Controls', 'showctrl')

    makeLuaText('message', 'this should be more presentable, right? forgive me... -thwl', 0, 790, 680); addLuaText('message')
    setTextBorder('message', 0); setTextFont('message', 'onest.ttf')
    setObjectCamera('message', 'other'); setTextSize('message', 16); setProperty('message.alpha', 0.5)

    makeLuaSprite('select'); addLuaSprite('select', true)
    setObjectCamera('select', 'other'); makeGraphic('select', 640, 40, '660000')
    setBlendMode('select', 'subtract')

    makeLuaSprite('dark'); addLuaSprite('dark')
    setObjectCamera('dark', 'other'); setBlendMode('dark', 'multiply')
    makeGraphic('dark', 1280, 720, '303841')
    setProperty('dark.alpha', 0)

    makeLuaText('press', 'Press a key', 1280, 0, 260); addLuaText('press')
    setTextBorder('press', 0); setTextFont('press', 'onest.ttf')
    setObjectCamera('press', 'other'); setTextSize('press', 30)
    setProperty('press.alpha', 0)

    makeLuaText('cancel', 'Escape to cancel', 1280, 0, 500); addLuaText('cancel')
    setTextBorder('cancel', 0); setTextFont('cancel', 'onest.ttf')
    setObjectCamera('cancel', 'other'); setTextSize('cancel', 30)
    setProperty('cancel.alpha', 0)

    makeLuaText('input', '---', 1280, 0); addLuaText('input')
    setTextBorder('input', 0); setTextFont('input', 'onest.ttf'); screenCenter('input', 'y')
    setObjectCamera('input', 'other'); setTextSize('input', 70)
    setProperty('input.alpha', 0)

    makeLuaText('cursor', '°'); addLuaText('cursor')
    setTextBorder('cursor', 0); setTextFont('cursor', 'onest.ttf')
    setObjectCamera('cursor', 'other'); setTextSize('cursor', 19)
end

function onSongStart()
    playMusic('ost/options', 0.5 * musicVol, true)
end

function onUpdate()
    setProperty('cursor.x', getMouseX('other') - 6); setProperty('cursor.y', getMouseY('other') - 6)

    if keyboardJustPressed('ESCAPE') and select == 'main' then loadSong('main-menu') end

    for i = 0, 25 do
        if mouseOverlaps(tostring(i)) and select == 'main' then
            if hover ~= i then hover = i
                stopSound('scroll'); playSound('ui/select3', sfxVol, 'scroll')
                setProperty('select.x', getProperty(i..'.x'))
                setProperty('select.y', getProperty(i..'.y'))
            end

            if mouseClicked() then 
                if i == 0 then noteMap('singLeft', 'leftID') end
                if i == 1 then noteMap('singDown', 'downID') end
                if i == 2 then noteMap('singUp', 'upID') end
                if i == 3 then noteMap('singRight', 'rightID') end

                if i == 4 then keyBind('basicKey') end
                if i == 5 then keyBind('secondaryKey') end
                if i == 6 then keyBind('specialKey') end

                if i == 7 then keyBind('blockKey') end
                if i == 8 then keyBind('switchKey') end
                if i == 9 then keyBind('slot1Key') end
                if i == 10 then keyBind('slot2Key') end
                if i == 11 then keyBind('petKey') end
                if i == 12 then keyBind('pauseKey') end

                if i == 13 then boolSwitch('downscroll') end
                if i == 14 then boolSwitch('blood') end
                if i == 15 then otherSelect('fps', nil) end
                if i == 16 then boolSwitch('reducedmove') end
                if i == 17 then boolSwitch('reducedfx') end

                if i == 18 then otherSelect('music', nil) end
                if i == 19 then otherSelect('sound', nil) end
                if i == 20 then otherSelect('dialog', nil) end

                if i == 21 then boolSwitch('grunts') end
                if i == 22 then otherSelect('language', nil) end
                -- if i == 23 then otherSelect('voices-lang') end
                if i == 24 then boolSwitch('gamepad-rumble') end
                if i == 25 then boolSwitch('showctrl') end
            end
        end
    end

    if select == 'keybind' or select == 'notemap' then
        keyName = callMethodFromClass('backend.InputFormatter', 'getKeyName', {callMethodFromClass('flixel.FlxG', 'keys.firstJustPressed', {''})})
        noteID = callMethodFromClass('flixel.FlxG', 'keys.firstJustPressed', {''})

        if keyName ~= '---' and keyName ~= 'Windows' and keyName ~= 'Escape' then
            setTextString('input', keyName)
            setDataFromSave('TH2L', saveName, keyName)
            setTextString('save_'..hover, getDataFromSave('TH2L', saveName)..' ')

            if select == 'notemap' then
                setDataFromSave('TH2L', note, noteID)
            end

            select = 'main'
            stopSound('enter'); playSound('ui/enter', sfxVol, 'enter')

            doTweenAlpha('dark', 'dark', 0, 1, 'expoOut')
            doTweenAlpha('press', 'press', 0, 1, 'expoOut')
            doTweenAlpha('cancel', 'cancel', 0, 1, 'expoOut')
            doTweenAlpha('input', 'input', 0, 1, 'expoOut')
        end 
    end

            
    if getProperty('flixel.FlxG.mouse.wheel') ~= 0 and mouseOverlaps(tostring(hover)) then
        if hover == 15 then otherSelect('fps', getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
        if hover == 18 then otherSelect('music', getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
        if hover == 19 then otherSelect('sound', getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
        if hover == 20 then otherSelect('dialog', getPropertyFromClass('flixel.FlxG', 'mouse.wheel')) end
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

function boolSwitch(save)
    if getDataFromSave('TH2L', save) then
        stopSound('close'); playSound('ui/close', sfxVol, 'close')
        setDataFromSave('TH2L', save, false)
        setTextString('save_'..hover, tostring(getDataFromSave('TH2L', save))..' ')
    else
        stopSound('open'); playSound('ui/open', sfxVol, 'open')
        setDataFromSave('TH2L', save, true)
        setTextString('save_'..hover, tostring(getDataFromSave('TH2L', save))..' ')
    end
end

function otherSelect(save, amount)
    if save == 'fps' then
        if amount == nil then
            if getDataFromSave('TH2L', save) == 30  or getDataFromSave('TH2L', save) < 60 then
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
            local newfps = getDataFromSave('TH2L', save) + amount
            if newfps < 30 then newfps = 30 end
            if newfps > 240 then newfps = 240 end
            setDataFromSave('TH2L', save, newfps)
        end

        setPropertyFromClass('flixel.FlxG', 'drawFramerate', getDataFromSave('TH2L', save))
        setPropertyFromClass('flixel.FlxG', 'updateFramerate', getDataFromSave('TH2L', save))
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
    end

    if save == 'voices-lang' then
        if getDataFromSave('TH2L', save) == 'EN' then
            setDataFromSave('TH2L', save, 'ES')
        elseif getDataFromSave('TH2L', save) == 'ES' then
            setDataFromSave('TH2L', save, 'EN')
        end
    end

    if save == 'music' or save == 'sound' or save == 'dialog' then
        if amount == nil then
            if getDataFromSave('TH2L', save) == 0 or getDataFromSave('TH2L', save) < 0.25 then
                setDataFromSave('TH2L', save, 0.25)
            elseif getDataFromSave('TH2L', save) == 0.25 or getDataFromSave('TH2L', save) < 0.5 then
                setDataFromSave('TH2L', save, 0.5)
            elseif getDataFromSave('TH2L', save) == 0.5 or or getDataFromSave('TH2L', save) < 0.75 then
                setDataFromSave('TH2L', save, 0.75)
            elseif getDataFromSave('TH2L', save) == 0.75 or getDataFromSave('TH2L', save) < 1 then
                setDataFromSave('TH2L', save, 1)
            elseif getDataFromSave('TH2L', save) == 1 then
                setDataFromSave('TH2L', save, 0)
            end
        else
            local newVolume = getDataFromSave('TH2L', save) + amount * 0.01
            if newVolume < 0 then newVolume = 0 end
            if newVolume > 100 then newVolume = 100 end
            setDataFromSave('TH2L', save, newVolume)
        end

        musicVol = getDataFromSave('TH2L', 'music')
        sfxVol = getDataFromSave('TH2L', 'sound')

        setSoundVolume(_, 0.5 * musicVol)
    end

    setTextString('save_'..hover, tostring(getDataFromSave('TH2L', save))..' ')
    stopSound('accept'); playSound('ui/accept', sfxVol, 'accept')
end

function makeOption(tag, txt, save)
    if ypos > 17 then ypos = 0; xpos = 640 end

    makeLuaSprite(tag, '', xpos, ypos * 40); addLuaSprite(tag)
    setObjectCamera(tag, 'other')

    makeLuaText('txt_'..tag, ' '..txt, 640, xpos, (ypos * 40) + 6); addLuaText('txt_'..tag)
    setTextAlignment('txt_'..tag, 'left')
    setTextBorder('txt_'..tag, 0); setTextFont('txt_'..tag, 'onest.ttf')
    setObjectCamera('txt_'..tag, 'other'); setTextSize('txt_'..tag, 19)
    setObjectOrder('txt_'..tag, math.floor(getObjectOrder('txt_'..tag) - 3))

    makeLuaText('save_'..tag, tostring(getDataFromSave('TH2L', save))..' ', 640, xpos, (ypos * 40) + 6); addLuaText('save_'..tag)
    setTextAlignment('save_'..tag, 'right')
    setTextBorder('save_'..tag, 0); setTextFont('save_'..tag, 'onest.ttf')
    setObjectCamera('save_'..tag, 'other'); setTextSize('save_'..tag, 19)
    setObjectOrder('save_'..tag, math.floor(getObjectOrder('save_'..tag) - 3))

    if xpos == 0 then
        if ypos % 2 == 0 then makeGraphic(tag, 640, 40, '303841')
        elseif ypos % 2 ~= 0 then makeGraphic(tag, 640, 40, '3C4855') end
    elseif xpos == 640 then
        if ypos % 2 == 0 then makeGraphic(tag, 640, 40, '3C4855')
        elseif ypos % 2 ~= 0 then makeGraphic(tag, 640, 40, '303841') end
    end

    ypos = ypos + 1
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