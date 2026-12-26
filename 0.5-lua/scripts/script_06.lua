initSaveData('TH2L')

quit = 'empty'
item = 0
menu = 0
gamepad = false
price = 0
canScroll = true
busy = 0
canChange = true
page = 0

load = ''
canLoad = false

--Name = price
possibleItems = {
    names = {'cookie', 'cake', 'juice', 'ice', 'chili', 'mint', 'energy', 'mic', 'poison', 'shield', 'golden', '2poison', '2shield', '2mic'},
    types = {1, 1, 1, 1, 4, 4, 4, 2, 2, 3},
    prices = {3, 8, 40, 14, 40, 20, 20, 30, 35, 16, 0, 0, 0, 0}
}
dialogTable = {}

local userPrefs = {
    music = getDataFromSave('TH2L', 'music'),
    sfx = getDataFromSave('TH2L', 'sound'),
    dialog = getDataFromSave('TH2L', 'dialog'),
    voiceLang = getDataFromSave('TH2L', 'voices-lang'),
}

local menu = {
    select = 'disable',
    hover = ''
}

local dialogLang = getDataFromSave('TH2L', 'voices-lang')

function onCreate()

    menu.hover = 'blockMouse' -- reciclo esta variable lul

    ------------- Data Setters -------------
    dialogTable = getSortedCSV('dialogs/shop.csv', getDataFromSave('TH2L', 'language'))
    dialogFont = getDataFromSave('TH2L', 'language') == 'JP' and 'changa-jp.ttf' or 'onest.ttf' --much cooler

    setDataFromSave('TH2L', 'check_shop', true)
    precacheMusic('ost/shop')

    setDataFromSave('TH2L', 'coins', math.floor(getDataFromSave('TH2L', 'coins')))

    if getDataFromSave('TH2L', 'coins') > 999 then
        setDataFromSave('TH2L', 'coins', 999)
    end

    setPropertyFromClass('backend.ClientPrefs', 'data.antialiasing', true)

    ------------- fondo
    createInstance('wood', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    setProperty('wood.velocity.x', 30); setProperty('wood.velocity.y', 30)
    loadGraphic('wood', 'backdrop2')
    setObjectCamera('wood', 'other'); addInstance('wood')

    makeUI('bg', 'bg', 0, 50)

    ------------- mia
    makeAnimatedLuaSprite('mia', 'mia', -500, 26); addLuaSprite('mia')
    addAnimationByPrefix('mia', 'idle', 'idle', 8)
    setObjectCamera('mia', 'other'); setProperty('mia.antialiasing', false) 

    doTweenX('mia', 'mia', 0, 2, 'expoOut')

    -- titulo

    makeUI('info', 'info', 880 + 300, 114); doTweenX('info', 'info', 880, 2, 'expoOut')

    makeTxt('txt_item', dialogTable['ITEM'], 0, 14, 986 + 300, 195); setTextFont('txt_item', 'onest.ttf'); setProperty('txt_item.alpha', 0.5)
    doTweenX('txt_item', 'txt_item', 986, 2, 'expoOut')

    makeTxt('name_item', '???', 0, 24, 986 + 300, 208); setTextFont('name_item', 'onest.ttf')
    doTweenX('name_item', 'name_item', 986, 2, 'expoOut')

    makeUI('icon', 'cookie', 907 + 300, 178); setProperty('icon.antialiasing', false)
    for i = 2, 10 do addAnimationByPrefix('icon', possibleItems.names[i], possibleItems.names[i]) end
    doTweenX('icon', 'icon', 907, 2, 'expoOut')

    -- desc

    makeTxt('desc', dialogTable['DESCRIPTION'], 0, 14, 918 + 300, 249); setTextFont('desc', 'onest.ttf'); setProperty('desc.alpha', 0.5)
    doTweenX('desc', 'desc', 918, 2, 'expoOut')

    welcome = getRandomInt(0, 4)

    createInstance('dialogue', 'flixel.addons.text.FlxTypeText', {918 + 300, 266, 274, dialogTable['WELCOME_'..welcome], 16}); addInstance('dialogue')
    setObjectCamera('dialogue', 'other'); setProperty('dialogue.antialiasing', true)
    setTextAlignment('dialogue', 'left'); setTextFont('dialogue', 'onest.ttf')
    runTimer('dialogSfx', 0.04, string.len(dialogTable['WELCOME_'..welcome]))
    callMethod('dialogue.start', {0.04})

    if dialogLang == 'EN' then
        playSound('dialogues/EN/welcome'..getRandomInt(1, 2), 0.8 * userPrefs.dialog, 'voiceLine')
    elseif dialogLang == 'ES' then
        playSound('dialogues/ES/welcome'..getRandomInt(1, 7), 0.8 * userPrefs.dialog, 'voiceLine')
    end

    doTweenX('dialogue', 'dialogue', 918, 2, 'expoOut')

    makeUI('type_icon', 'healing', 924 + 300, 387)
    addAnimationByPrefix('type_icon', '1', 'healing')
    addAnimationByPrefix('type_icon', '2', 'offensive')
    addAnimationByPrefix('type_icon', '3', 'defensive')
    addAnimationByPrefix('type_icon', '4', 'assistant')
    doTweenX('type_icon', 'type_icon', 924, 2, 'expoOut')

    makeTxt('type', '---', 0, 16, 965 + 300, 394); setTextFont('type', 'onest.ttf')
    doTweenX('type', 'type', 965, 2, 'expoOut')

    makeTxt('type_txt', dialogTable['TYPE'], 0, 14, 924 + 300, 362); setTextFont('type_txt', 'onest.ttf'); setProperty('type_txt.alpha', 0.5)
    doTweenX('type_txt', 'type_txt', 924, 2, 'expoOut')

    makeTxt('buy_txt', dialogTable['PRICE'], 0, 14, 1058 + 300, 362); setTextFont('buy_txt', 'onest.ttf'); setProperty('buy_txt.alpha', 0.5)
    doTweenX('buy_txt', 'buy_txt', 1058, 2, 'expoOut')

    makeUI('buy', 'buy', 1058 + 300, 380); setProperty('buy.alpha', 0.5)
    doTweenX('buy', 'buy', 1058, 2, 'expoOut')

    makeTxt('price', '999', 63, 24, 1107 + 300, 391); setTextFont('price', 'onest.ttf'); setProperty('price.alpha', 0.5)
    doTweenX('price', 'price', 1107, 2, 'expoOut')

    makeLuaText('priceX', '')
    

    makeUI('select', 'select', -999, 594 + 200); doTweenColor('selectC1', 'select', 'FFE490', 1, 'sineOut')
    doTweenY('select_intro', 'select', 594, 2, 'expoOut')

    local item_x = 103
    for i = 1, 10 do
        makeUI('item'..i, 'item', item_x, 598 + 200)
        makeTxt('item_txt'..i, possibleItems.prices[i] .. '$', 95, 20, item_x, 680 + 200); setTextFont('item_txt'..i, 'stalinist.ttf'); setTextBorder('item_txt'..i, 3, '1C0B0B')
        makeUI('item_icon'..i, possibleItems.names[i], item_x + 9, 598 + 9 + 200); setProperty('item_icon'..i..'.antialiasing', false)
        item_x = item_x + 111

        doTweenY('item_intro'..i, 'item'..i, 598, 2, 'expoOut'); doTweenY('item_txt'..i, 'item_txt'..i, 680, 2, 'expoOut'); doTweenY('item_icon_intro'..i, 'item_icon'..i, 598 + 9, 2, 'expoOut')
    end

    ------------- decoracion -------------
    makeUI('light', 'light', 0, 55 - 200); screenCenter('light', 'x'); setProperty('light.antialiasing', false)
    setBlendMode('light', 'add'); doTweenY('light', 'light', 55, 2, 'expoOut')

    doTweenAngle('light1', 'light', -3, 5, 'sineInOut'); doTweenX('lightx', 'light', getProperty('light.x') + 15, 4.8, 'sineInOut')

    makeUI('title', 'title', 534, 15 - 200); doTweenY('title', 'title', 15, 2, 'expoOut')

    makeUI('exit', 'exit', 24, -20)
    makeLuaSprite('box_exit', '', 24, 0); makeGraphic('box_exit', 50, 100); setObjectCamera('box_exit', 'other')
    doTweenY('exity', 'exit', 20, 3, 'expoOut')

    ------------- Information -------------
    makeUI('coins', 'coins', 1116, 13 - 200)
    doTweenY('coins', 'coins', 13, 2, 'expoOut')

    makeTxt('coins_txt', getDataFromSave('TH2L', 'coins'), 0, 24, 1188, 31 - 200); setTextFont('coins_txt', 'righteous.ttf')
    doTweenY('coins_txt', 'coins_txt', 31, 2, 'expoOut')
    
    makeLuaSprite('black', '')
    makeGraphic('black', 1280, 720, '000000')
    setObjectCamera('black', 'other')
    addLuaSprite('black'); setProperty('black.alpha', 0)

    for i = 1, 4 do -- player slots
        local xPos = (i % 2 == 0) and 93 or 23
        local yPos = (i > 2) and 490 or 411
        makeUI('slot_bg'..i, 'slot', xPos - 200, yPos)

        makeUI('slot'..i, 'cookie', xPos - 6 - 200, yPos - 5); setProperty('slot'..i..'.antialiasing', false)

        for j = 1, #possibleItems.names do
            addAnimationByPrefix('slot'..i, possibleItems.names[j], possibleItems.names[j])
        end

        if getDataFromSave('TH2L', 'slot'..i) ~= 'empty' then
            playAnim('slot'..i, getDataFromSave('TH2L', 'slot'..i))
        else
            setProperty('slot'..i..'.alpha', 0)
        end

        doTweenX('slot_bg'..i, 'slot_bg'..i, xPos, 2, 'expoOut'); doTweenX('slot'..i, 'slot'..i, xPos - 6, 2, 'expoOut')
    end

    makeTxt('f_slots', dialogTable['FIGHTER'], 136, 16, 23 - 200, 453); setTextBorder('f_slots', 3, '181821'); setTextFont('f_slots', 'onest.ttf')
    makeTxt('s_slots', dialogTable['SINGER'], 136, 16, 23 - 200, 532); setTextBorder('s_slots', 3, '181821'); setTextFont('s_slots', 'onest.ttf')

    doTweenX('f_slots', 'f_slots', 23, 2, 'expoOut'); doTweenX('s_slots', 's_slots', 23, 2, 'expoOut')

    makeLuaSprite('focus_screen', 'focus2', -100, 300); addLuaSprite('focus_screen')
    setObjectCamera('focus_screen', 'other'); setProperty('focus_screen.alpha', 0)
    setProperty('focus_screen.scale.x', 6.7); setProperty('focus_screen.scale.y', 6.7)

    ------------- Select Slot Thing -------------
    makeLuaText('sa')
    makeLuaSprite('sa0', 'select_area', 15, 406); setObjectCamera('sa0', 'other'); addLuaSprite('sa0')
    makeLuaSprite('sa1', 'select_area', 77, 406); setObjectCamera('sa1', 'other'); addLuaSprite('sa1'); setProperty('sa1.angle', 90)
    makeLuaSprite('sa2', 'select_area', 15, 466); setObjectCamera('sa2', 'other'); addLuaSprite('sa2'); setProperty('sa2.angle', -90)
    makeLuaSprite('sa3', 'select_area', 77, 466); setObjectCamera('sa3', 'other'); addLuaSprite('sa3'); setProperty('sa3.angle', 180)
    for i = 0, 3 do setProperty('sa'..i..'.alpha', 0) end
    ------------- Cursor -------------
    makeUI('cursor_item', 'cookie', 0, 0); setProperty('cursor_item.alpha', 0); setProperty('cursor_item.antialiasing', false)
    for i = 1, #possibleItems.names do addAnimationByPrefix('cursor_item', possibleItems.names[i], possibleItems.names[i]) end

    makeAnimatedLuaSprite('press', 'press', 0, 0); addLuaSprite('press', true)
    addAnimationByPrefix('press', 'anim', 'anim', 32, false); updateHitbox('press')
    setObjectCamera('press', 'other'); callMethod('press.scale.set', {0.7, 0.7})

    makeLuaSprite('cursor', 'cursor')
    setObjectCamera('cursor', 'other')
    addLuaSprite('cursor', true)


end

function onSongStart()
    if not getRandomBool(1) then
        playMusic('ost/shop', 0.4 * userPrefs.music, true)
    else
        playMusic('ost/actuallygoodshop', 0.5 * userPrefs.music, true)
    end
    
    changeDiscordPresence("MIA'S SHOP", getDataFromSave('TH2L', 'coins') .. '$', '', false, false, 'shop')
end


function onUpdate()
    -- if keyboardJustPressed('F4') then
    --     for i = 1, 4 do
    --         setDataFromSave('TH2L', 'slot'..i, 'empty')
    --         playAnim('slot'..i, 'empty')
    --     end
    -- end
    if price ~= 0 then
        setTextString('price', string.format("%.0f", getProperty('priceX.x')))
    elseif price == 0 and getTextString('price') ~= '---' then
        setTextString('price', '---')
    end
    
    ------------- Basic -------------

    setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

    if getProperty('cursor_item.alpha') == 1 then
        setProperty('cursor_item.x', getMouseX('other') - 34); setProperty('cursor_item.y', getMouseY('other') - 30)
    end

    if mousePressed('left') and getProperty('cursor.scale.x') > 0.98 then
        startTween('cursor', 'cursor.scale', {x = 0.9, y = 0.9}, 0.1, {ease = 'backOut'})
    end

    if mouseReleased('left') and getProperty('cursor.scale.x') < 0.92 then
        playSound('MENUSOUNDS/click_Release', userPrefs.sfx); playAnim('press', 'anim', true)
        startTween('cursor', 'cursor.scale', {x = 1, y = 1}, 0.1, {ease = 'backOut'})
        setProperty('press.x', getMouseX('other') - 54); setProperty('press.y', getMouseY('other') - 50)
    end


    if mouseOverlaps('box_exit') and menu.select == 'main' then -- boton de salir
        if getProperty('exit.y') < 20.1 then cancelTween('exity')
            doTweenY('exit-y', 'exit', 34, 0.15, 'backOut')

            stopSound('scroll'); playSound('ui/scroll', 0.5 * userPrefs.sfx, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end


        if mouseClicked('left') then
            exitAnim()
        end
    else
        if getProperty('exit.y') > 33.9 then
            doTweenY('exit-y', 'exit', 20, 0.15, 'backOut')
            stopSound('scroll'); playSound('ui/scroll', 0.5 * userPrefs.sfx, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.75, 0.85))
        end
    end

    if keyboardJustPressed('ESCAPE') and menu.select ~= 'disable' then exitAnim() end

    for i = 1, 10 do
        if mouseOverlaps('item' .. i) and menu.select == 'main' then
            
            if getProperty('select.x') ~= (getProperty('item'..i..'.x') - 4) then
                setProperty('select.x', getProperty('item'..i..'.x') - 4)
                item = i

                setProperty('buy.alpha', 1); setProperty('price.alpha', 1)

                for j = 1, 10 do
                    startTween('item_icon'..j, 'item_icon'..j..'.scale', {x = 1, y = 1}, 0.3, {ease = 'expoOut'})
                    doTweenAngle('angle_item_icon'..j, 'item_icon'..j, 0, 0.3, 'expoOut')
                end

                startTween('item_icon'..i, 'item_icon'..i..'.scale', {x = 1.2, y = 1.2}, 0.3, {ease = 'expoOut'})
                doTweenAngle('angle_item_icon'..i, 'item_icon'..i, 10, 0.3, 'expoOut')

                setTextString('name_item', dialogTable['ITEM_'..(i - 1)]) -- textos
                callMethod('dialogue.resetText', {dialogTable['ITEM_DESC_'..(i - 1)]})
                callMethod('dialogue.start', {0.01})
                runTimer('dialogSfx', 0.01, string.len(dialogTable['ITEM_DESC_'..(i - 1)]))

                playAnim('icon', possibleItems.names[i])

                stopSound('cuteScroll')
                playSound('MENUSOUNDS/cute_scroll', 0.4 * userPrefs.sfx, 'cuteScroll')
                setSoundPitch('cuteScroll', getRandomFloat(0.9, 1.1))
                stopSound('itemDialog')

                if possibleItems.types[i] ~= getProperty('type_icon.animation.name') then
                    stopSound('itemDialog')

                    playSound('dialogues/'..dialogLang..'/'..possibleItems.names[i], 0.6 * userPrefs.dialog, 'voiceLine')

                    playAnim('type_icon', possibleItems.types[i])
                    callMethod('type_icon.scale.set', {1.1, 1.1})
                    startTween('type_icon_scale', 'type_icon.scale', {x = 1, y = 1}, 0.2, {ease = 'elasticInOut'})
                    
                    cancelTween('type')
                    setProperty('type.alpha', 0); doTweenAlpha('type_a', 'type', 1, 1, 'expoOut')
                    setProperty('type.x', 965 - 5); doTweenX('type', 'type', 965, 1, 'expoOut')
                    setTextString('type', dialogTable['TYPE_'..tonumber(getProperty('type_icon.animation.name'))])
                end

                price = possibleItems.prices[i]; doTweenX('priceX', 'priceX', price, 0.6, 'expoOut')
            end
        end
    end

    if mouseOverlaps('buy') and menu.select == 'main' and getProperty('buy.alpha') == 1 then -- boton de compra
        if getProperty('buy.scale.y') < 1.02 then
            startTween('buy', 'buy.scale', {x = 1.1, y = 1.1}, 0.15, {ease = 'backOut'})

            stopSound('scroll'); playSound('ui/scroll', 0.5 * userPrefs.sfx, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
        end

        if mouseClicked('left') and getProperty('buy.alpha') == 1 then
            if getDataFromSave('TH2L', 'coins') >= price then
                soundFadeOut('start', 0.3, 0); soundFadeOut('desc', 0.3, 0)

                playSound('ui/accept', 0.5 * userPrefs.sfx, 'accept')
                doTweenAlpha('black', 'black', 0.2, 0.5)
                doTweenAlpha('focus_screen', 'focus_screen', 0.8, 1)
                menu.select = 'buying'

                setProperty('cursor_item.alpha', 1); callMethod('cursor_item.scale.set', {2, 2})
                startTween('cursor_item', 'cursor_item.scale', {x = 1.1, y = 1.1}, 0.5, {ease = 'elasticInOut'})
                playAnim('cursor_item', possibleItems.names[item])
            else
                playSound('MENUSOUNDS/menu_btn_Locked', userPrefs.sfx)
            end
        end
    else
        if getProperty('buy.scale.y') > 1.08 then
            startTween('buy', 'buy.scale', {x = 1, y = 1}, 0.15, {ease = 'backOut'})
            stopSound('scroll'); playSound('ui/scroll', 0.5 * userPrefs.sfx, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.75, 0.85))
        end
    end

    for i = 1, 4 do -- eligiendo slot
        if mouseOverlaps('slot_bg' .. i) and menu.select == 'buying' then
            if slot ~= i then
                slot = i

                setProperty('sa.x', getProperty('slot_bg'..i..'.x')); setProperty('sa.y', getProperty('slot_bg'..i..'.y'))

                for j = 0, 3 do cancelTween('sa'..j); setProperty('sa'..j..'.alpha', 1) end
                cancelTween('color_sa0'); cancelTween('white_sa0')

                selectArea()

                stopSound('scroll'); playSound('ui/scroll', 0.5 * userPrefs.sfx, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))
            end

            if mouseClicked() then buyItem(item, slot) end
        end
    end

    if menu.hover == 'waitingForMouseActivation' and (getPropertyFromClass('flixel.FlxG', 'mouse.deltaScreenX') ~= 0 or getPropertyFromClass('flixel.FlxG', 'mouse.deltaScreenY') ~= 0) then
        menu.select = 'main'
        menu.hover = ''
    end
end

function selectArea()
    setProperty('sa0.x', getProperty('sa.x') - 7); setProperty('sa0.y', getProperty('sa.y') - 3)
    setProperty('sa1.x', getProperty('sa.x') + 53); setProperty('sa1.y', getProperty('sa.y') - 3)
    setProperty('sa2.x', getProperty('sa.x') - 7); setProperty('sa2.y', getProperty('sa.y') + 53)
    setProperty('sa3.x', getProperty('sa.x') + 53); setProperty('sa3.y', getProperty('sa.y') + 53)

    startTween('sa0', 'sa0', {x = getProperty('sa0.x') - 5, y = getProperty('sa0.y') - 5}, 0.2, {ease = 'elasticOut'})
    startTween('sa1', 'sa1', {x = getProperty('sa1.x') + 5, y = getProperty('sa1.y') - 5}, 0.2, {ease = 'elasticOut'})
    startTween('sa2', 'sa2', {x = getProperty('sa2.x') - 5, y = getProperty('sa2.y') + 5}, 0.2, {ease = 'elasticOut'})
    startTween('sa3', 'sa3', {x = getProperty('sa3.x') + 5, y = getProperty('sa3.y') + 5}, 0.2, {ease = 'elasticOut'})
    for i = 0, 3 do doTweenColor('color_sa'..i, 'sa'..i, 'FFFFFF', 0.25) end
end

function onTimerCompleted(tag)
    if tag == 'exit' then loadSong('main-menu') end

    if tag == 'dialogSfx' and userPrefs.dialog == 0 then
        if getRandomBool(80) then
            stopSound('dialogVoice')
            playSound('voices/mei', 0.4 * userPrefs.sfx, 'dialogVoice')
            setSoundPitch('dialogVoice', getRandomFloat(1, 1.1))
        end
    end

end

function buyItem(item, slot)
    stopSound('itemDialog')
    itemName = possibleItems.names[item]
            
    setDataFromSave('TH2L', 'slot'..slot, possibleItems.names[item])

    playAnim('slot'..slot, possibleItems.names[item]); setProperty('slot'..slot..'.alpha', 1)
    callMethod('slot'..slot..'.scale.set', {2, 2})
    startTween('itemPurchased', 'slot'..slot..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticInOut'})

    onPurchased()
end

function onPurchased()
    menu.select = 'main'
    playSound('inventory', userPrefs.sfx); playSound('money', userPrefs.sfx)
    setProperty('cursor_item.alpha', 0)
    
    for i = 0, 3 do
        cancelTween('color_sa'..i)
        cancelTween('white_sa'..i)
        setProperty('sa'..i..'.alpha', 0)
    end

    stopSound('itemDialog')
    stopSound('boohya')

    if dialogLang == 'EN' then
        playSound('dialogues/buy'..getRandomInt(1, 5), userPrefs.dialog, 'voiceLine')
    end

    setDataFromSave('TH2L', 'coins', getDataFromSave('TH2L', 'coins') - price)

    doTweenAlpha('black', 'black', 0, 0.5)
    doTweenAlpha('focus_screen', 'focus_screen', 0, 0.3)
    setTextString('coins_txt', getDataFromSave('TH2L', 'coins'))
end

function onTweenCompleted(tag)
    if tag == 'ld_0' then
        canLoad = true
    end

    if tag == 'ld_1a' then
        loadSong(load)
    end

    -- hover thing

    if hover == nil then 
        hover = ''
    end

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

    if tag == 'light1' then doTweenAngle('light2', 'light', 3, 5, 'sineInOut'); doTweenX('lightx', 'light', getProperty('light.x') - 30, 4.8, 'sineInOut') end
    if tag == 'light2' then doTweenAngle('light1', 'light', -3, 5, 'sineInOut'); doTweenX('lightx', 'light', getProperty('light.x') + 30, 4.8, 'sineInOut') end

    if tag == 'selectC1' then doTweenColor('selectC2', 'select', 'FFFFFF', 0.3, 'sineOut'); startTween('selectS', 'select.scale', {x = 1.08, y = 1.08}, 0.3, {ease = 'sineOut'}) end
    if tag == 'selectC2' then doTweenColor('selectC1', 'select', 'FFE490', 0.3, 'sineIn'); startTween('selectS', 'select.scale', {x = 1, y = 1}, 0.3, {ease = 'sineIn'}) end
end

function onTransition()
    canLoad = false
    soundFadeOut(_, 0.3, 0)
    runTimer('manual_load', 0.5)
end

function onSoundFinished(tag)
    if tag == 'voiceLine' and menu.hover == 'blockMouse' then
        menu.hover = 'waitingForMouseActivation'
    end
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

-- inutil
--[[
function deselect()
    setProperty('buy.alpha', 0.5)
    setProperty('buy_txt.alpha', 0.5)
    setProperty('price.alpha', 0.5)
    playSound('MENUSOUNDS/menu_Back', userPrefs.sfx)
    soundFadeOut('desc', 0.3, 0)
    callMethod('dialogue.resetText', {"..."})
    callMethod('dialogue.start', {0.1})
    runTimer('hoverthing', 0.1)
    setProperty('item'..item..'.scale.x', 0.9)
    setProperty('item'..item..'.scale.y', 0.9)
    doTweenX('itemX', 'item'..item..'.scale', 1, 0.3, 'backOut')
    doTweenY('itemY', 'item'..item..'.scale', 1, 0.3, 'backOut')
    canScroll = true
    setProperty('select.scale.x', 0.9)
    setProperty('select.scale.y', 0.9)
    doTweenX('selectsX', 'select.scale', 1, 0.3, 'backOut')
    doTweenY('selectsY', 'select.scale', 1, 0.3, 'backOut')
    doTweenColor('selectC', 'select', 'FFFFFF', 0.3)
end
]]

function exitAnim()
    menu.select = 'disable'

    setProperty('mia.y', 26 - 30)
    doTweenY('mia', 'mia', 26, 0.3, 'circOut')
    setProperty('mia.scale.x', 0.9)
    setProperty('mia.scale.y', 1.1)
    doTweenX('miaX', 'mia.scale', 1, 0.3, 'circOut')
    doTweenY('miaY', 'mia.scale', 1, 0.3, 'circOut')

    soundFadeOut('start', 0.3, 0)
    soundFadeOut('desc', 0.3, 0)

    farewell = getRandomInt(1, 5)

    callMethod('dialogue.resetText', { dialogTable['FAREWELL_'..farewell] })
    callMethod('dialogue.start', {0.02})
    runTimer('dialogSfx', 0.02, string.len(dialogTable['FAREWELL_'..farewell]))

    stopSound('itemDialog')
    stopSound('boohya')

    playSound('dialogues/'..dialogLang..'/farewell'..farewell, 0.7 * userPrefs.dialog, 'voiceLine')
    runTimer('exit', 3)

    removeLuaSprite('black')

    makeLuaSprite('black', '')
    makeGraphic('black', 1280, 720, '000000')
    setObjectCamera('black', 'other')
    addLuaSprite('black', true); setProperty('black.alpha', 0)

    doTweenAlpha('black', 'black', 1, 2.9)
    soundFadeOut(_, 2, 0)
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


function makeUI(tag, name, x, y)
    makeAnimatedLuaSprite(tag, 'shop', x, y); addLuaSprite(tag)
    addAnimationByPrefix(tag, name, name); setObjectCamera(tag, 'other')
    setProperty(tag .. '.antialiasing', true); updateHitbox(tag)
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