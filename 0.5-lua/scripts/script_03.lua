card = 0
selection = 0
gScale = 0.675
userChoice = -1

local menu = {
    select = 'main',
    shop = '',
}

petList = {
    names = {'chaos', 'bonzer', 'silverine', 'maia', 'erazor', 'speedz'},
    prices = {700, 700, 1600, 1050, 700, 1050},
    colors = {'B6D6FF', '907878', 'A6E9F7', 'BCA2C2', '9C4A81', 'C6A893'},
}

teamList = {
    names = {'gf'},
    prices = {3000},
    colors = {'FF598B'},
}

itemList = {
    names = {'2mic', '2poison', '2shield'},
    prices = {8000, 6850, 7400},
    colors = {'DCDBA6', 'F676A8', 'FF867F'},
}


local rewardsByRange = { --Setea esto para configurar cuanto gana dependiendo de lo lejos que este
    hit = 250,
    tooClose = 170,
    common = 100,
    tooFar = 75
}

local pullamount = 1

local soundvol = getDataFromSave('TH2L', 'sound')

function onSongStart()
    playMusic('ost/gacha', getDataFromSave('TH2L', 'music'), true)
    changeDiscordPresence('SOLAR WISHES', math.floor(getDataFromSave('TH2L', 'wishpoints')) ..'P', '', false, false, 'wish')
end

function onCreate()
    ------------- Data Setters -------------
    dialogTable = getSortedCSV('dialogs/gacha.csv', getDataFromSave('TH2L', 'language'))
    dialogFont = 'onest.ttf'

    if getDataFromSave('TH2L', 'language') == 'JP' then
        dialogFont = 'onest-jp.ttf'
    end

    setDataFromSave('TH2L', 'check_gacha', true)
    precacheMusic('ost/gacha')

    setDataFromSave('TH2L', 'keys', math.floor(getDataFromSave('TH2L', 'keys')))

    if getDataFromSave('TH2L', 'keys') > 99 then
        setDataFromSave('TH2L', 'keys', 99)
    end

    if getDataFromSave('TH2L', 'wishpoints') > 99999 then
        setDataFromSave('TH2L', 'wishpoints', 99999)
    end

    ------------- Background -------------
    createInstance('bricks', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    setProperty('bricks.velocity.x', 30); setProperty('bricks.velocity.y', 30)
    loadGraphic('bricks', 'backdrop3')
    setObjectCamera('bricks', 'other'); addInstance('bricks')

    makeUI('bg', 'bg', 0, 0); screenCenter('bg')

    makeUI('pillar2', 'pillar', -20 - 150, -12); setProperty('pillar2.alpha', 0.5) doTweenX('pillar2', 'pillar2', 120, 2, 'expoOut')
    makeUI('pillar1', 'pillar', -20 - 150, -12); doTweenX('pillar1', 'pillar1', -20, 2, 'expoOut')

    makeUI('pillar3', 'pillar', 1085 + 150, -12); setProperty('pillar3.alpha', 0.5) doTweenX('pillar3', 'pillar3', 952, 2, 'expoOut')
    makeUI('pillar4', 'pillar', 1085 + 150, -12); doTweenX('pillar4', 'pillar4', 1085, 2, 'expoOut')

    makeUI('table', 'table', 0, 130 + 200); doTweenY('table', 'table', 130, 2, 'expoOut'); screenCenter('table', 'x')

    ------------- Cards -------------

    makeUI('pull', 'pull', 0, 315 + 200); doTweenY('pull', 'pull', 315, 2, 'expoOut'); screenCenter('pull', 'x')
    setProperty('pull.alpha', 0.3)

    makeTxt('xpull', 'x1', 0, 24, 0, 400 + 200); setTextFont('xpull', 'righteous.ttf'); setTextBorder('xpull', 2.5, '181821')
    doTweenY('xpull', 'xpull', 400, 2, 'expoOut'); screenCenter('xpull', 'x')

    makeUI('select', 'select', 0, 0); setProperty('select.alpha', 0)
    makeUI('card1', 'sun', 0, 161 + 200); doTweenY('card1', 'card1', 161, 2, 'expoOut'); screenCenter('card1', 'x')
    makeUI('card2', 'heart', 0, 216 + 200); doTweenY('card2', 'card2', 216, 2, 'expoOut'); setProperty('card2.x', getProperty('card1.x') + 140)
    makeUI('card3', 'heart', 0, 385 + 200); doTweenY('card3', 'card3', 385, 2, 'expoOut'); setProperty('card3.x', getProperty('card1.x') + 140)
    makeUI('card4', 'sun', 0, 440 + 200); doTweenY('card4', 'card4', 440, 2, 'expoOut'); screenCenter('card4', 'x')
    makeUI('card5', 'heart', 0, 385 + 200); doTweenY('card5', 'card5', 385, 2, 'expoOut'); setProperty('card5.x', getProperty('card1.x') - 140)
    makeUI('card6', 'heart', 0, 216 + 200); doTweenY('card6', 'card6', 216, 2, 'expoOut'); setProperty('card6.x', getProperty('card1.x') - 140)

    makeLuaText('sa')
    makeLuaSprite('sa0', 'select_area', 15, 406); setObjectCamera('sa0', 'other'); addLuaSprite('sa0')
    makeLuaSprite('sa1', 'select_area', 77, 406); setObjectCamera('sa1', 'other'); addLuaSprite('sa1'); setProperty('sa1.angle', 90)
    makeLuaSprite('sa2', 'select_area', 15, 466); setObjectCamera('sa2', 'other'); addLuaSprite('sa2'); setProperty('sa2.angle', -90)
    makeLuaSprite('sa3', 'select_area', 77, 466); setObjectCamera('sa3', 'other'); addLuaSprite('sa3'); setProperty('sa3.angle', 180)
    for i = 0, 3 do setProperty('sa'..i..'.alpha', 0); setProperty('sa'..i..'.antialiasing', true) end

    makeUI('currency', 'currency', 941, 13 - 40); doTweenY('currency', 'currency', 13, 2, 'expoOut')

    makeTxt('txt_wish', math.floor(getDataFromSave('TH2L', 'wishpoints')), 0, 24, 1010, 31 - 40); setTextFont('txt_wish', 'righteous.ttf')

    makeTxt('txt_gain', '', 0, 24, 1000, 67); setTextFont('txt_gain', 'righteous.ttf')
    setTextBorder('txt_gain', 2.5, '181821'); setProperty('txt_gain.alpha', 0)

    makeTxt('txt_keys', math.floor(getDataFromSave('TH2L', 'keys')), 0, 24, 1203, 31 - 40); setTextFont('txt_keys', 'righteous.ttf')
    doTweenY('txt_wishy', 'txt_wish', 31, 2, 'expoOut'); doTweenY('txt_keysy', 'txt_keys', 31, 2, 'expoOut')

    ------------- Misc -------------

    makeUI('title', 'title', 0, 13 - 100); doTweenY('title', 'title', 13, 2, 'expoOut'); screenCenter('title', 'x')

    makeUI('exit', 'bexit', 24, -20)
    makeUI('icon_exit', 'exit', 24, -20)

    makeLuaSprite('box_exit', '', 24, 0); makeGraphic('box_exit', 50, 100); setObjectCamera('box_exit', 'other')

    doTweenY('exity', 'exit', 20, 3, 'expoOut')
    doTweenY('icon_exity', 'icon_exit', 20, 3, 'expoOut');

    ------------- POPUP -------------

    createInstance('diff_square', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    loadGraphic('diff_square', 'backdrop0'); addInstance('diff_square')
    setObjectCamera('diff_square', 'other'); setProperty('diff_square.velocity.y', 20); setProperty('diff_square.velocity.x', -20)
    setProperty('diff_square.alpha', 0)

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

    makeUI('glow', 'glow', -50, 264); setBlendMode('glow', 'add'); setProperty('glow.alpha', 0)

    makeTxt('popup_title', 'PLACEHOLDER', 285, 30, 657, 275 + 50); setTextFont('popup_title', 'onest.ttf')

    makeTxt('popup_desc', 'placeholder', 285, 19, 657, 320 + 50)
    setTextFont('popup_desc', 'onest.ttf'); screenCenter('popup_desc', 'y')

    setProperty('popup_title.alpha', 0); setProperty('popup_desc.alpha', 0)
    

    for i = 1, #petList.names do
        makeUI('pet_'..petList.names[i], 'pet_'..petList.names[i], 250, 0); screenCenter('pet_'..petList.names[i], 'y')
        setProperty('pet_'..petList.names[i]..'.alpha', 0)
    end

    for i = 1, #itemList.names do
        makeUI('item_'..itemList.names[i], 'item_'..itemList.names[i], 250, 0); screenCenter('item_'..itemList.names[i], 'y')
        setProperty('item_'..itemList.names[i]..'.alpha', 0)
    end

    makeUI('team_gf', 'gf', 250, 60)
    setProperty('team_gf.alpha', 0)


    ------------- UI -------------

    makeUI('lower', 'lower', 0, 627 + 200); doTweenY('lower', 'lower', 627, 2, 'expoOut'); screenCenter('lower', 'x')

    makeUI('team', 'team', 0, 648 + 200); doTweenY('team', 'team', 648, 2, 'expoOut'); screenCenter('team', 'x')
    makeUI('items', 'items', 0, 648 + 200); doTweenY('items', 'items', 648, 2, 'expoOut'); setProperty('items.x', getProperty('team.x') + 150)
    setProperty('items.alpha', 0.5)
    makeUI('outfits', 'outfits', 0, 648 + 200); doTweenY('outfits', 'outfits', 648, 2, 'expoOut'); setProperty('outfits.x', getProperty('items.x') + 150)
    makeUI('pets', 'pets', 0, 648 + 200); doTweenY('pets', 'pets', 648, 2, 'expoOut'); setProperty('pets.x', getProperty('team.x') - 150)
    makeUI('modules', 'modules', 0, 648 + 200); doTweenY('modules', 'modules', 648, 2, 'expoOut'); setProperty('modules.x', getProperty('pets.x') - 150)

    makeTxt('txt_team', dialogTable['TEAMS'], 138, 24, getProperty('team.x') + 4, 657 + 200); setTextFont('txt_team', 'righteous.ttf'); setTextColor('txt_team', '442C7C')
    doTweenY('txt_team', 'txt_team', 657, 2, 'expoOut')

    makeTxt('txt_items', dialogTable['ITEMS'], 138, 24, getProperty('items.x') + 4, 657 + 200); setTextFont('txt_items', 'righteous.ttf'); setTextColor('txt_items', '66483B')
    setProperty('txt_items.alpha', 0.5)
    doTweenY('txt_items', 'txt_items', 657, 2, 'expoOut')

    makeTxt('txt_outfits', dialogTable['OUTFITS'], 138, 24, getProperty('outfits.x') + 4, 657 + 200); setTextFont('txt_outfits', 'righteous.ttf'); setTextColor('txt_outfits', 'D19B9B')
    doTweenY('txt_outfits', 'txt_outfits', 657, 2, 'expoOut')

    makeTxt('txt_pets', dialogTable['PETS'], 138, 24, getProperty('pets.x') + 4, 657 + 200); setTextFont('txt_pets', 'righteous.ttf'); setTextColor('txt_pets', '32594E')
    doTweenY('txt_pets', 'txt_pets', 657, 2, 'expoOut')

    makeTxt('txt_modules', dialogTable['MODULES'], 138, 24, getProperty('modules.x') + 4, 657 + 200); setTextFont('txt_modules', 'righteous.ttf'); setTextColor('txt_modules', 'D19B8F')
    doTweenY('txt_modules', 'txt_modules', 657, 2, 'expoOut')

    makeUI('back', 'buttom', 24, 20)
    makeUI('icon_back', 'quit', 24, 20)

    setProperty('back.alpha', 0); setProperty('icon_back.alpha', 0)

    makeLuaSprite('box_back', '', 24, 0); makeGraphic('box_back', 50, 100); setObjectCamera('box_back', 'other')

    makeUI('buy', 'buy', 718, 480)
    makeUI('icon_buy', 'gp', 718, 480)
    makeTxt('txt_buy', '9999', 94, 24, 767, 490); setTextFont('txt_buy', 'righteous.ttf')

    makeUI('petselect', 'buy', 313, 516)
    makeTxt('txt_select', 'Selected', getProperty('petselect.width'), 24, 313, 526); setTextFont('txt_select', 'righteous.ttf')
    setProperty('petselect.alpha', 0); setProperty('txt_select.alpha', 0)


    makeUI('left', 'buttom', 641, 480)
    makeUI('icon_left', 'arrow', 641, 480)

    makeUI('right', 'buttom', 903, 480)
    makeUI('icon_right', 'arrow', 903, 480); setProperty('icon_right.flipX', true)

    setProperty('buy.alpha', 0); setProperty('icon_buy.alpha', 0); setProperty('txt_buy.alpha', 0)
    setProperty('left.alpha', 0); setProperty('icon_left.alpha', 0)
    setProperty('right.alpha', 0); setProperty('icon_right.alpha', 0)

end








function onCreatePost()


    -- cursor things
    makeAnimatedLuaSprite('press', 'press', 0, 0); addLuaSprite('press', true)
    addAnimationByPrefix('press', 'anim', 'anim', 32, false); updateHitbox('press')
    setObjectCamera('press', 'other'); callMethod('press.scale.set', {0.7, 0.7})
    setProperty('press.antialiasing', true)

    makeLuaSprite('cursor', 'cursor'); setProperty('cursor.antialiasing', true)
    setObjectCamera('cursor', 'other')
    addLuaSprite('cursor', true)

    makeLuaSprite('effect_vignette', 'game_interface/colored_vignette', 0, 0); addLuaSprite('effect_vignette')
    setObjectCamera('effect_vignette', 'other'); scaleObject('effect_vignette', 4, 4)
    setProperty('effect_vignette.alpha', 0)
end












function onUpdate(elapsed)
    setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

    if mousePressed('left') and getProperty('cursor.scale.x') > 0.98 then
        startTween('cursor', 'cursor.scale', {x = 0.9, y = 0.9}, 0.1, {ease = 'backOut'})
    end

    if mouseReleased('left') and getProperty('cursor.scale.x') < 0.92 then
        playSound('MENUSOUNDS/click_Release', soundvol); playAnim('press', 'anim', true)
        startTween('cursor', 'cursor.scale', {x = 1, y = 1}, 0.1, {ease = 'backOut'})
        setProperty('press.x', getMouseX('other') - 54); setProperty('press.y', getMouseY('other') - 50)
    end

    if mouseOverlaps('exit') and menu.select == 'main' then
        if getProperty('exit.angle') < 1 then
            callMethod('exit.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_exit.color', 0xFF3456)

            doTweenAngle('exitang', 'exit', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then loadSong('main-menu'); playSound('ui/accept', 0.5 * soundvol, 'accept') end
    else
        if getProperty('exit.angle') > 89 then
            callMethod('exit.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_exit.color', 0xFFFFFF)

            doTweenAngle('exitang', 'exit', 0, 0.6, 'elasticOut')
        end
    end




    if mouseOverlaps('buy') and menu.select == 'popup' and getProperty('buy.alpha') == 1 then
        if getProperty('buy.scale.x') < (1.01 * gScale) then
           startTween('buysc', 'buy.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.4, {ease = 'elasticOut'})

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then checkBuy() end
    else
        if getProperty('buy.scale.x') > (1.09 * gScale) then
           startTween('buysc', 'buy.scale', {x = 1 * gScale, y = 1 * gScale}, 0.4, {ease = 'elasticOut'})
        end
    end


    if mouseOverlaps('petselect') and menu.select == 'popup' and getProperty('petselect.alpha') == 1 then
        if getProperty('petselect.scale.x') < (1.01 * gScale) then
           startTween('petselectsc', 'petselect.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.4, {ease = 'elasticOut'})

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then
            setDataFromSave('TH2L', 'pet', petList.names[actual_pet])

            setProperty('petselect.alpha', 0.7); setProperty('txt_select.alpha', 0.7)
            setTextString('txt_select', dialogTable['SELECTED'])
        end
    else
        if getProperty('petselect.scale.x') > (1.09 * gScale) then
           startTween('petselectsc', 'petselect.scale', {x = 1 * gScale, y = 1 * gScale}, 0.4, {ease = 'elasticOut'})
        end
    end




    if mouseOverlaps('back') and menu.select == 'popup' then
        if getProperty('back.angle') < 1 then
            callMethod('back.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_back.color', 0x181821)

            doTweenAngle('backang', 'back', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then onPopup('close') end
    else
        if getProperty('back.angle') > 89 then
            callMethod('back.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_back.color', 0xFFFFFF)

            doTweenAngle('backang', 'back', 0, 0.6, 'elasticOut')
        end
    end


    if keyboardJustPressed('ESCAPE') and menu.select == 'main' then loadSong('main-menu'); playSound('ui/accept', 0.5 * soundvol, 'accept') end







    for i = 1, 6 do
        if mouseOverlaps('card' .. i) and menu.select == 'main' then

            if getProperty('card'..i..'.angle') < 1 then
                doTweenAngle('card'..i..'ang', 'card'..i, 10, 0.6, 'elasticOut')
                startTween('card'..i..'sc', 'card'..i..'.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.3, {ease = 'elasticOut'})

                stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
            end

            if mouseClicked() then
                playSound('ui/accept', 0.5 * soundvol, 'accept')

                setProperty('sa.x', getProperty('card'..i..'.x')); setProperty('sa.y', getProperty('card'..i..'.y'))

                for j = 0, 3 do cancelTween('sa'..j); setProperty('sa'..j..'.alpha', 1) end
                cancelTween('color_sa0'); cancelTween('white_sa0')

                selectArea()

                card = i
                if getDataFromSave('TH2L', 'keys') >= pullamount then
                    setProperty('pull.alpha', 1)
                end
            end
        else
            if getProperty('card'..i..'.angle') > 9 then
                doTweenAngle('card'..i..'ang', 'card'..i, 0, 0.6, 'elasticOut')
                startTween('card'..i..'sc', 'card'..i..'.scale', {x = 1 * gScale, y = 1 * gScale}, 0.3, {ease = 'elasticOut'})
            end
        end
    end


    if mouseOverlaps('xpull') and menu.select == 'main' then
        if getProperty('xpull.scale.x') == 1 then
            startTween('xpullsc', 'xpull.scale', {x = 1.1, y = 1.1}, 0.3, {ease = 'elasticOut'})

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then
            if pullamount == 1 then
                pullamount = 5
            elseif pullamount == 5 then
                pullamount = 10
            elseif pullamount == 10 then
                pullamount = 20
            elseif pullamount == 20 then
                pullamount = 1
            end

            setTextString('xpull', 'x'..pullamount)
            screenCenter('xpull', 'x')

            if getDataFromSave('TH2L', 'keys') < pullamount then
                setProperty('pull.alpha', 0.3)
            else
                if card ~= 0 then
                    setProperty('pull.alpha', 1)
                end
            end
        end

    else
        if getProperty('xpull.scale.x') == 1.1 then
            startTween('xpullsc', 'xpull.scale', {x = 1, y = 1}, 0.3, {ease = 'elasticOut'})
        end
    end




    if mouseOverlaps('pull') and menu.select == 'main' and getProperty('pull.alpha') == 1 then
        if getProperty('pull.scale.x') == (gScale) then
            startTween('pullsc', 'pull.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.3, {ease = 'elasticOut'})

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() and math.floor(getDataFromSave('TH2L', 'keys')) >= pullamount then
            setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') - pullamount)
            playSound('ui/accept', 0.5 * soundvol, 'accept'); playSound('ui/buy', soundvol, 'buy')

            doTweenZoom('camOther', 'camOther', 1.2, 2, 'expoOut')
            setProperty('pull.alpha', 0.3)
            menu.select = 'pull'; 
            selection = card
            userChoice = card

            soundFadeOut(_, 7, 0.2); doTweenAlpha('effect_vignette', 'effect_vignette', 1, 7)
            doTweenColor('selectC1', 'select', 'FFE490', 0.1, 'sineOut')
            setProperty('select.alpha', 1); animTime = 0.01; times = getRandomInt(44, 50)
            runTimer('selection', animTime)
        end
    else
        if getProperty('pull.scale.x') == (gScale * 1.1) then
            startTween('pullsc', 'pull.scale', {x = 1 * gScale, y = 1 * gScale}, 0.3, {ease = 'elasticOut'})
        end
    end




    if mouseOverlaps('team') and (menu.select == 'main' or menu.select == 'popup') then
        if getProperty('team.scale.x') < (1.01 * gScale) then
            startTween('teamsc', 'team.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.3, {ease = 'elasticOut'})
            startTween('txt_teamsc', 'txt_team.scale', {x = 1.1, y = 1.1}, 0.3, {ease = 'elasticOut'})

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() and menu.shop ~= 'team' then
            onPopup('open', 'team', 1)
        end
    else
        if getProperty('team.scale.x') > (1.09 * gScale) then
            startTween('teamsc', 'team.scale', {x = 1 * gScale, y = 1 * gScale}, 0.3, {ease = 'elasticOut'})
            startTween('txt_teamsc', 'txt_team.scale', {x = 1, y = 1}, 0.3, {ease = 'elasticOut'})
        end
    end


    -- if mouseOverlaps('items') and (menu.select == 'main' or menu.select == 'popup') then
    --     if getProperty('items.scale.x') < (1.01 * gScale) then
    --         startTween('itemssc', 'items.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.3, {ease = 'elasticOut'})
    --         startTween('txt_itemssc', 'txt_items.scale', {x = 1.1, y = 1.1}, 0.3, {ease = 'elasticOut'})

    --         stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
    --         setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
    --     end

    --     if mouseClicked() then onPopup('open', 'items', 1) end
    -- else
    --     if getProperty('items.scale.x') > (1.09 * gScale) then
    --         startTween('itemssc', 'items.scale', {x = 1 * gScale, y = 1 * gScale}, 0.3, {ease = 'elasticOut'})
    --         startTween('txt_itemssc', 'txt_items.scale', {x = 1, y = 1}, 0.3, {ease = 'elasticOut'})
    --     end
    -- end

    if mouseOverlaps('pets') and (menu.select == 'main' or menu.select == 'popup') then
        if getProperty('pets.scale.x') < (1.01 * gScale) then
            startTween('petsssc', 'pets.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.3, {ease = 'elasticOut'})
            startTween('txt_petssc', 'txt_pets.scale', {x = 1.1, y = 1.1}, 0.3, {ease = 'elasticOut'})

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() and menu.shop ~= 'pets' then
            onPopup('open', 'pets', 1)
        end
    else
        if getProperty('pets.scale.x') > (1.09 * gScale) then
            startTween('petsssc', 'pets.scale', {x = 1 * gScale, y = 1 * gScale}, 0.3, {ease = 'elasticOut'})
            startTween('txt_petssc', 'txt_pets.scale', {x = 1, y = 1}, 0.3, {ease = 'elasticOut'})
        end
    end











    if mouseOverlaps('right') and menu.select == 'popup' then
        if getProperty('right.angle') < 1 then
            callMethod('right.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_right.color', 0x181821)

            doTweenAngle('rightang', 'right', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then

            if menu.shop == 'team' then return end

            if menu.shop == 'pets' and actual_pet < #petList.names then
                onPopup('', 'pets', actual_pet + 1)
            end

            if menu.shop == 'items' and actual_item < #itemList.names then
                onPopup('', 'items', actual_item + 1)
            end

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end
    else
        if getProperty('right.angle') > 89 then
            callMethod('right.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_right.color', 0xFFFFFF)

            doTweenAngle('rightang', 'right', 0, 0.6, 'elasticOut')
        end
    end



    if mouseOverlaps('left') and menu.select == 'popup' then
        if getProperty('left.angle') < 1 then
            callMethod('left.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setProperty('icon_left.color', 0x181821)

            doTweenAngle('leftang', 'left', 90, 0.6, 'elasticOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked() then

            if menu.shop == 'team' then return end

            if menu.shop == 'pets' and actual_pet > 1 then
                onPopup('', 'pets', actual_pet - 1)
            end

            if menu.shop == 'items' and actual_item > 1 then
                onPopup('', 'items', actual_item - 1)
            end

            stopSound('scroll'); playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end
    else
        if getProperty('left.angle') > 89 then
            callMethod('left.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            setProperty('icon_left.color', 0xFFFFFF)

            doTweenAngle('leftang', 'left', 0, 0.6, 'elasticOut')
        end
    end


end








function selectArea()
    setProperty('sa0.x', getProperty('sa.x') - 10); setProperty('sa0.y', getProperty('sa.y') - 10)
    setProperty('sa1.x', getProperty('sa.x') + 107); setProperty('sa1.y', getProperty('sa.y') - 10)
    setProperty('sa2.x', getProperty('sa.x') - 10); setProperty('sa2.y', getProperty('sa.y') + 107)
    setProperty('sa3.x', getProperty('sa.x') + 107); setProperty('sa3.y', getProperty('sa.y') + 107)

    startTween('sa0', 'sa0', {x = getProperty('sa0.x') - 5, y = getProperty('sa0.y') - 5}, 0.2, {ease = 'elasticOut'})
    startTween('sa1', 'sa1', {x = getProperty('sa1.x') + 5, y = getProperty('sa1.y') - 5}, 0.2, {ease = 'elasticOut'})
    startTween('sa2', 'sa2', {x = getProperty('sa2.x') - 5, y = getProperty('sa2.y') + 5}, 0.2, {ease = 'elasticOut'})
    startTween('sa3', 'sa3', {x = getProperty('sa3.x') + 5, y = getProperty('sa3.y') + 5}, 0.2, {ease = 'elasticOut'})
    for i = 0, 3 do doTweenColor('color_sa'..i, 'sa'..i, 'FFFFFF', 0.25) end
end




function onTimerCompleted(tag)

    if tag == 'close_popup' then
        menu.select = 'main'
    end

    if tag == 'selection' then

        stopSound('scroll2'); playSound('ui/scroll2', soundvol, 'scroll2')
        setSoundPitch('scroll2', getRandomFloat(0.95, 1.05))

        if selection < 6 then selection = selection + 1  
        else selection = 1 end

        setProperty('select.x', getProperty('card'..selection..'.x'))
        setProperty('select.y', getProperty('card'..selection..'.y'))

        animTime = (animTime * 1.1)
        times = times - 1

        if times ~= 1 then
            runTimer('selection', animTime)
        else runTimer('selected', 2) end
    end

    if tag == 'selected' then

        soundFadeOut(_, 0.5, 1); doTweenAlpha('effect_vignette', 'effect_vignette', 0, 0.5)

        playSound('ui/enter', 0.5 * soundvol, 'enter'); playSound('ui/coins', soundvol, 'coins')

        callMethod('card'..selection..'.scale.set', {1.4 * gScale, 1.4 * gScale})
        startTween('card'..selection..'tween', 'card'..selection..'.scale', {x = 1 * gScale, y = 1 * gScale}, 0.4, {ease = 'elasticInOut'})

        doTweenZoom('camOther2', 'camOther', 1, 2, 'expoOut')

        for j = 0, 3 do
            cancelTween('color_sa'..j); cancelTween('white_sa'..j)
            cancelTween('sa'..j); setProperty('sa'..j..'.alpha', 0)
        end

        cancelTween('selectC1'); cancelTween('selectC2')
        doTweenAlpha('selectAlp', 'select', 0, 1)

        lookahead(selection, userChoice)
    end
end




function lookahead(_selection, _choice)
    local diff = 0
    local cartTypes = {'sun', 'heart', 'heart', 'sun', 'heart', 'heart'}
    local cartName = cartTypes[_choice]
    local rewardRate = 0

    while _selection ~= _choice do 
        if _selection < 6 then _selection = _selection + 1  
        else _selection = 1 end

        diff = diff + 1
    end

    for name, reward in pairs(rewardsByRange) do
        if name == getRange(diff) then
            rewardRate = reward

            if name == 'hit' then setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') + pullamount) end

            --rewards if hit sun
            if cartName == 'sun' and name == 'hit' then
                rewardRate = rewardRate * 2
            end

            break
        end
    end

    setDataFromSave('TH2L', 'wishpoints', getDataFromSave('TH2L', 'wishpoints') + (rewardRate * pullamount))
    setTextString('txt_wish', math.floor( getDataFromSave('TH2L', 'wishpoints') ))
    setTextString('txt_keys', math.floor( getDataFromSave('TH2L', 'keys') ))

    setTextString('txt_gain', '+ ' .. rewardRate * pullamount)
    setProperty('txt_gain.y', 67); doTweenY('txt_gainy', 'txt_gain', 80, 1.2)
    setProperty('txt_gain.alpha', 1); doTweenAlpha('txt_gaina', 'txt_gain', 0, 1.2)

    
end

function onTweenCompleted(tag)
    if tag == 'camOther2' then menu.select = 'main' end
    
    if tag == 'color_sa0' then
        startTween('sa0', 'sa0', {x = getProperty('sa0.x') + 5, y = getProperty('sa0.y') + 5}, 0.2, {ease = 'elasticOut'})
        startTween('sa1', 'sa1', {x = getProperty('sa1.x') - 5, y = getProperty('sa1.y') + 5}, 0.2, {ease = 'elasticOut'})
        startTween('sa2', 'sa2', {x = getProperty('sa2.x') + 5, y = getProperty('sa2.y') - 5}, 0.2, {ease = 'elasticOut'})
        startTween('sa3', 'sa3', {x = getProperty('sa3.x') - 5, y = getProperty('sa3.y') - 5}, 0.2, {ease = 'elasticOut'})
        for i = 0, 3 do doTweenColor('white_sa'..i, 'sa'..i, 'FFFFFF', 0.25) end
    end

    if tag == 'white_sa0' then
        startTween('sa0', 'sa0', {x = getProperty('sa0.x') - 5, y = getProperty('sa0.y') - 5}, 0.2, {ease = 'elasticOut'})
        startTween('sa1', 'sa1', {x = getProperty('sa1.x') + 5, y = getProperty('sa1.y') - 5}, 0.2, {ease = 'elasticOut'})
        startTween('sa2', 'sa2', {x = getProperty('sa2.x') - 5, y = getProperty('sa2.y') + 5}, 0.2, {ease = 'elasticOut'})
        startTween('sa3', 'sa3', {x = getProperty('sa3.x') + 5, y = getProperty('sa3.y') + 5}, 0.2, {ease = 'elasticOut'})
        for i = 0, 3 do doTweenColor('color_sa'..i, 'sa'..i, 'FFE490', 0.25) end
    end

    if tag == 'selectC1' then doTweenColor('selectC2', 'select', 'FFFFFF', 0.3, 'sineOut'); startTween('selectS', 'select.scale', {x = 1.18 * gScale, y = 1.18 * gScale}, 0.3, {ease = 'sineOut'}) end
    if tag == 'selectC2' then doTweenColor('selectC1', 'select', 'FFE490', 0.3, 'sineIn'); startTween('selectS', 'select.scale', {x = 1.08 * gScale, y = 1.08 * gScale}, 0.3, {ease = 'sineIn'}) end
end











function checkBuy()
    if menu.shop == 'pets' and not getDataFromSave('TH2L', 'pet_'..petList.names[actual_pet]) then
        if getDataFromSave('TH2L', 'wishpoints') >= petList.prices[actual_pet] then
            setDataFromSave('TH2L', 'pet_'..petList.names[actual_pet], true)
            setDataFromSave('TH2L', 'wishpoints', getDataFromSave('TH2L', 'wishpoints') - petList.prices[actual_pet])
            setTextString('txt_wish', getDataFromSave('TH2L', 'wishpoints'))

            doTweenAlpha('buya', 'buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 0.5, 0.3, 'expoOut')

            setTextString('txt_buy', dialogTable['PURCHASED'])
            playSound('ui/buy', 0.5 * soundvol)

            setDataFromSave('TH2L', 'pet', petList.names[actual_pet])

            setProperty('petselect.alpha', 0.7); setProperty('txt_select.alpha', 0.7)
            setTextString('txt_select', dialogTable['SELECTED'])
        else
            playSound('ui/locked', 0.5 * soundvol)
        end
    end


    if menu.shop == 'team' and not getDataFromSave('TH2L', 'gf_unlocked') then
        if getDataFromSave('TH2L', 'wishpoints') >= teamList.prices[1] then
            setDataFromSave('TH2L', 'gf_unlocked', true)
            setDataFromSave('TH2L', 'wishpoints', getDataFromSave('TH2L', 'wishpoints') - teamList.prices[1])

            doTweenAlpha('buya', 'buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 0.5, 0.3, 'expoOut')

            setTextString('txt_buy', dialogTable['PURCHASED'])
            playSound('ui/buy', 0.5 * soundvol)
        else
            playSound('ui/locked', 0.5 * soundvol)
        end
    end

    if menu.shop == 'items' and not getDataFromSave('TH2L', 'item_'..itemList.names[actual_item]) then
        if getDataFromSave('TH2L', 'wishpoints') >= petList.prices[actual_pet] then
            setDataFromSave('TH2L', 'item_'..itemList.names[actual_item], true)
            setDataFromSave('TH2L', 'wishpoints', getDataFromSave('TH2L', 'wishpoints') - itemList.prices[actual_item])

            doTweenAlpha('buya', 'buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 0.5, 0.3, 'expoOut')

            setTextString('txt_buy', dialogTable['PURCHASED'])
            playSound('ui/buy', 0.5 * soundvol)
        else
            playSound('ui/locked', 0.5 * soundvol)
        end
    end
end



function onPopup(anim, name, v1, v2)

    if anim == 'open' then
        menu.select = 'popup'
        doTweenAlpha('diff_square', 'diff_square', 0.9, 1, 'expoOut')

        doTweenAlpha('backa', 'back', 1, 1, 'expoOut')
        doTweenAlpha('icon_backa', 'icon_back', 1, 1, 'expoOut')

        -- rectangulos 
        doTweenAlpha('popup_titlea', 'popup_title', 1, 1, 'expoOut')
        doTweenAlpha('popup_desca', 'popup_desc', 1, 1, 'expoOut')

        doTweenY('popup0', 'popup0.scale', 0.3, 0.5, 'elasticOut')
        doTweenY('popup1', 'popup1.scale', 0.285, 0.5, 'elasticOut')
        doTweenY('popup2', 'popup2.scale', 0.2735, 0.7, 'expoOut')

        doTweenY('popup_backdrop', 'popup_backdrop.scale', gScale, 0.7, 'expoOut')
        doTweenY('popup_backdrop2', 'popup_backdrop2.scale', gScale, 0.7, 'expoOut')

        -- texto

        setProperty('popup_desc.y', getProperty('popup_desc.y') + 50); setProperty('popup_title.y', getProperty('popup_desc.y') - 50); 
        doTweenY('popup_descy', 'popup_desc', getProperty('popup_desc.y') - 50, 0.7, 'expoOut'); doTweenY('popup_titley', 'popup_title', getProperty('popup_desc.y') - 100, 0.7, 'expoOut')

        doTweenAlpha('right', 'right', 1, 0.3, 'expoOut')
        doTweenAlpha('icon_right', 'icon_right', 1, 0.3, 'expoOut')

        doTweenAlpha('left', 'left', 1, 0.3, 'expoOut')
        doTweenAlpha('icon_left', 'icon_left', 1, 0.3, 'expoOut')

    elseif anim == 'close' then

        menu.select = 'disabled'
        menu.shop = ''

        runTimer('close_popup', 1)
        doTweenAlpha('diff_square', 'diff_square', 0, 1, 'expoOut')
        doTweenY('popup0', 'popup0.scale', 0, 0.5, 'expoOut')
        doTweenY('popup1', 'popup1.scale', 0, 0.5, 'expoOut')
        doTweenY('popup2', 'popup2.scale', 0, 0.5, 'expoOut')
        doTweenY('popup_backdrop', 'popup_backdrop.scale', 0, 0.5, 'expoOut')
        doTweenY('popup_backdrop2', 'popup_backdrop2.scale', 0, 0.5, 'expoOut')

        if name == 'buy_song' then
            setProperty('icon_price.alpha', 0); setProperty('txt_price.alpha', 0);
        end

        for i = 1, #petList.names do
            doTweenAlpha('pet_'..petList.names[i], 'pet_'..petList.names[i], 0, 0.3, 'expoIn')
        end

        for i = 1, #itemList.names do
            doTweenAlpha('item_'..itemList.names[i], 'item_'..itemList.names[i], 0, 0.3, 'expoIn')
        end

        doTweenAlpha('glow', 'glow', 0, 0.5, 'expoOut')

        doTweenAlpha('team_gf', 'team_gf', 0, 0.3, 'expoIn')

        doTweenAlpha('buy', 'buy', 0, 0.3, 'expoIn')
        doTweenAlpha('icon_buy', 'icon_buy', 0, 0.3, 'expoIn')
        doTweenAlpha('txt_buy', 'txt_buy', 0, 0.3, 'expoIn')

        doTweenAlpha('left', 'left', 0, 0.3, 'expoIn')
        doTweenAlpha('icon_left', 'icon_left', 0, 0.3, 'expoIn')

        doTweenAlpha('right', 'right', 0, 0.3, 'expoIn')
        doTweenAlpha('icon_right', 'icon_right', 0, 0.3, 'expoIn')

        doTweenAlpha('back', 'back', 0, 0.3, 'expoIn')
        doTweenAlpha('icon_back', 'icon_back', 0, 0.3, 'expoIn')

        doTweenAlpha('popup_titlea', 'popup_title', 0, 0.3, 'expoIn')
        doTweenAlpha('popup_desca', 'popup_desc', 0, 0.3, 'expoIn')

        setProperty('petselect.alpha', 0); setProperty('txt_select.alpha', 0)

    end


    if name == 'pets' and menu.select == 'popup' then


        for i = 1, #itemList.names do
            doTweenAlpha('item_'..itemList.names[i]..'a', 'item_'..itemList.names[i], 0, 0.1, 'expoOut')
        end

        doTweenAlpha('team_gfa', 'team_gf', 0, 0.1, 'expoOut')

        menu.shop = 'pets'
        actual_pet = v1

        doTweenColor('glow', 'glow', petList.colors[v1], 0.7, 'expoOut')
        doTweenAlpha(petList.names[v1]..'a', 'pet_' .. petList.names[v1], 1, 0.1, 'expoOut')
        doTweenX(petList.names[v1]..'x', 'pet_' .. petList.names[v1], 250, 0.7, 'expoOut')

        startTween(petList.names[v1]..'sc', 'pet_' .. petList.names[v1] .. '.scale', {x = 1.2 * gScale, y = 1.2 * gScale}, 0.7, {ease = 'expoOut'})

        if v1 > 1 then
            startTween(petList.names[v1 - 1]..'sc', 'pet_' .. petList.names[v1 - 1] .. '.scale', {x = gScale, y = gScale}, 0.7, {ease = 'expoOut'})
            doTweenAlpha(petList.names[v1 - 1]..'a', 'pet_' .. petList.names[v1 - 1], 0.6, 0.1, 'expoOut')
            doTweenX(petList.names[v1 - 1]..'x', 'pet_' .. petList.names[v1 - 1], -60, 0.7, 'expoOut')

            if v1 > 2 then
                doTweenAlpha(petList.names[v1 - 2]..'a', 'pet_' .. petList.names[v1 - 2], 0, 0.1, 'expoOut')
                doTweenX(petList.names[v1 - 2]..'x', 'pet_' .. petList.names[v1 - 2], -400, 0.7, 'expoOut')
            end
        end

        if v1 < #petList.names then
            startTween(petList.names[v1 + 1]..'sc', 'pet_' .. petList.names[v1 + 1] .. '.scale', {x = gScale, y = gScale}, 0.7, {ease = 'expoOut'})
            doTweenAlpha(petList.names[v1 + 1]..'a', 'pet_' .. petList.names[v1 + 1], 0.6, 0.1, 'expoOut')
            doTweenX(petList.names[v1 + 1]..'x', 'pet_' .. petList.names[v1 + 1], 1060, 0.7, 'expoOut')

            if v1 < #petList.names - 1 then
                doTweenAlpha(petList.names[v1 + 2]..'a', 'pet_' .. petList.names[v1 + 2], 0, 0.1, 'expoOut')
                doTweenX(petList.names[v1 + 2]..'x', 'pet_' .. petList.names[v1 + 2], 1300, 0.7, 'expoOut')
            end
        end

        if not getDataFromSave('TH2L', 'pet_'..petList.names[v1]) then
            doTweenAlpha('buya', 'buy', 1, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 1, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 1, 0.3, 'expoOut')

            setTextString('txt_buy', petList.prices[v1])

            setProperty('petselect.alpha', 0); setProperty('txt_select.alpha', 0)
        else
            doTweenAlpha('buya', 'buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 0.5, 0.3, 'expoOut')

            setTextString('txt_buy', dialogTable['PURCHASED'])

            setProperty('petselect.alpha', 1); setProperty('txt_select.alpha', 1)

            if getDataFromSave('TH2L', 'pet') == petList.names[actual_pet] then
                setProperty('petselect.alpha', 0.7); setProperty('txt_select.alpha', 0.7)
                setTextString('txt_select', dialogTable['SELECTED'])
            else
                setProperty('petselect.alpha', 1); setProperty('txt_select.alpha', 1)
                setTextString('txt_select', dialogTable['SELECT'])
            end
        end

        

        setTextString('popup_title', dialogTable[petList.names[v1]])
        setTextString('popup_desc', dialogTable[petList.names[v1]..'_desc'])

    end




    if name == 'items' and menu.select == 'popup' then
        setProperty('petselect.alpha', 0); setProperty('txt_select.alpha', 0)
        for i = 1, #petList.names do
            doTweenAlpha('pet_'..petList.names[i]..'a', 'pet_'..petList.names[i], 0, 0.1, 'expoOut')
        end

        doTweenAlpha('team_gfa', 'team_gf', 0, 0.1, 'expoOut')


        menu.shop = 'items'
        actual_item = v1

        doTweenColor('glow', 'glow', itemList.colors[v1], 0.7, 'expoOut')
        doTweenAlpha(itemList.names[v1]..'a', 'item_' .. itemList.names[v1], 1, 0.1, 'expoOut')
        doTweenX(itemList.names[v1]..'x', 'item_' .. itemList.names[v1], 250, 0.7, 'expoOut')

        startTween(itemList.names[v1]..'sc', 'item_' .. itemList.names[v1] .. '.scale', {x = 1.2 * gScale, y = 1.2 * gScale}, 0.7, {ease = 'expoOut'})

        if v1 > 1 then
            startTween(itemList.names[v1 - 1]..'sc', 'item_' .. itemList.names[v1 - 1] .. '.scale', {x = gScale, y = gScale}, 0.7, {ease = 'expoOut'})
            doTweenAlpha(itemList.names[v1 - 1]..'a', 'item_' .. itemList.names[v1 - 1], 0.6, 0.1, 'expoOut')
            doTweenX(itemList.names[v1 - 1]..'x', 'item_' .. itemList.names[v1 - 1], -60, 0.7, 'expoOut')

            if v1 > 2 then
                doTweenAlpha(itemList.names[v1 - 2]..'a', 'item_' .. itemList.names[v1 - 2], 0, 0.1, 'expoOut')
                doTweenX(itemList.names[v1 - 2]..'x', 'item_' .. itemList.names[v1 - 2], -400, 0.7, 'expoOut')
            end
        end

        if v1 < #itemList.names then
            startTween(itemList.names[v1 + 1]..'sc', 'item_' .. itemList.names[v1 + 1] .. '.scale', {x = gScale, y = gScale}, 0.7, {ease = 'expoOut'})
            doTweenAlpha(itemList.names[v1 + 1]..'a', 'item_' .. itemList.names[v1 + 1], 0.6, 0.1, 'expoOut')
            doTweenX(itemList.names[v1 + 1]..'x', 'item_' .. itemList.names[v1 + 1], 1060, 0.7, 'expoOut')

            if v1 < #itemList.names - 1 then
                doTweenAlpha(itemList.names[v1 + 2]..'a', 'item_' .. itemList.names[v1 + 2], 0, 0.1, 'expoOut')
                doTweenX(itemList.names[v1 + 2]..'x', 'item_' .. itemList.names[v1 + 2], 1300, 0.7, 'expoOut')
            end
        end

        if not getDataFromSave('TH2L', 'item_'..itemList.names[v1]) then
            doTweenAlpha('buya', 'buy', 1, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 1, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 1, 0.3, 'expoOut')

            setTextString('txt_buy', itemList.prices[v1])
        else
            doTweenAlpha('buya', 'buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 0.5, 0.3, 'expoOut')

            setTextString('txt_buy', dialogTable['PURCHASED'])
        end

        setTextString('txt_buy', itemList.prices[v1])

        setTextString('popup_title', dialogTable[itemList.names[v1]])
        setTextString('popup_desc', dialogTable[itemList.names[v1]..'_desc'])

    end



    if name == 'team' and menu.select == 'popup' then
        setProperty('petselect.alpha', 0); setProperty('txt_select.alpha', 0)
        for i = 1, #petList.names do
            doTweenAlpha('pet_'..petList.names[i]..'a', 'pet_'..petList.names[i], 0, 0.1, 'expoOut')
        end

        for i = 1, #itemList.names do
            doTweenAlpha('item_'..itemList.names[i]..'a', 'item_'..itemList.names[i], 0, 0.1, 'expoOut')
        end

        menu.shop = 'team'

        doTweenColor('glow', 'glow', teamList.colors[1], 0.7, 'expoOut')
        doTweenAlpha('team_gfa', 'team_gf', 1, 0.1, 'expoOut')
        doTweenX('team_gfx', 'team_gf', 150, 0.7, 'expoOut')

        startTween('team_gfsc', 'team_gf.scale', {x = 1.1 * gScale, y = 1.1 * gScale}, 0.7, {ease = 'expoOut'})

        setTextString('popup_title', dialogTable['GF'])
        setTextString('popup_desc', dialogTable['GF_DESC'])

        if not getDataFromSave('TH2L', 'gf_unlocked') then
            doTweenAlpha('buya', 'buy', 1, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 1, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 1, 0.3, 'expoOut')

            setTextString('txt_buy', teamList.prices[v1])
        else
            doTweenAlpha('buya', 'buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('icon_buya', 'icon_buy', 0.5, 0.3, 'expoOut')
            doTweenAlpha('txt_buya', 'txt_buy', 0.5, 0.3, 'expoOut')

            setTextString('txt_buy', dialogTable['PURCHASED'])
        end

        
    end

    setTextString('popup_title', string.upper(getTextString('popup_title')))

    screenCenter('popup_desc', 'y')

    setProperty('popup_desc.y', getProperty('popup_desc.y') + 50); setProperty('popup_title.y', getProperty('popup_desc.y') - 50); 
    doTweenY('popup_descy', 'popup_desc', getProperty('popup_desc.y') - 30, 0.7, 'expoOut'); doTweenY('popup_titley', 'popup_title', getProperty('popup_desc.y') - 80, 0.7, 'expoOut')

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


function getRange(value)
    local toShow = ''
    local rewardsRange = { --Ranges for every case
        hit = 0,
        tooClose = 1,
        common = 3,
        tooFar = 4
    }

    if value == rewardsRange.hit then toShow = 'hit' end
    if value >= rewardsRange.tooClose and value < rewardsRange.common then toShow = 'tooClose' end
    if value >= rewardsRange.common and value < rewardsRange.tooFar then toShow = 'common' end
    if value >= rewardsRange.tooFar then toShow = 'tooFar' end

    return toShow
end 

function makeUI(tag, name, x, y)
    makeAnimatedLuaSprite(tag, 'gacha', x, y); addLuaSprite(tag)
    addAnimationByPrefix(tag, name, name); setObjectCamera(tag, 'other')
    scaleObject(tag, gScale, gScale)
    setProperty(tag .. '.antialiasing', true)
    updateHitbox(tag)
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





function onEndSong()
    return Function_Stop
end

function onPause()
    return Function_Stop
end
    
function onGameOver()
    return Function_Stop
end