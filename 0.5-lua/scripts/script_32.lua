quit = 'empty'
item = 0
itemH = ''
menu = 0
gamepad = false
price = 5
canScroll = true
busy = 0
canChange = true
page = 0

load = ''
canLoad = false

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

initSaveData('TH2L')

setDataFromSave('TH2L', 'main-shop', false)

precacheMusic('ost/shop')
runTimer('music', 0.5)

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

    makeLuaSprite('bg', 'luaver/shop/black')
    setObjectCamera('bg', 'other')
    addLuaSprite('bg')

    makeLuaSprite('sticker1', 'luaver/stickers', 0, -720)
    setObjectCamera('sticker1', 'other')
    setProperty('sticker1.alpha', 0.1)
    setBlendMode('sticker1', 'add')
    addLuaSprite('sticker1')

    makeLuaSprite('sticker2', 'luaver/stickers')
    setObjectCamera('sticker2', 'other')
    setProperty('sticker2.alpha', 0.1)
    setBlendMode('sticker2', 'add')
    addLuaSprite('sticker2')

    doTweenY('sticker1', 'sticker1', 0, 30)
    doTweenY('sticker2', 'sticker2', 720, 30)

    makeLuaSprite('rec', 'luaver/shop/rectangle', 0, 60)
    setObjectCamera('rec', 'other')
    addLuaSprite('rec')

    makeLuaSprite('light', 'luaver/shop/light0', 0, 60)
    setObjectCamera('light', 'other')
    addLuaSprite('light')
    setBlendMode('light', 'add')

-- MEI

    makeLuaSprite('mia', 'luaver/shop/mia0', -500, 26)
    setObjectCamera('mia', 'other')
    addLuaSprite('mia')
    doTweenX('mia', 'mia', 0, 2, 'circOut')
    setProperty('mia.antialiasing', false)

    makeLuaSprite('dark', 'luaver/shop/light1', 0, 60)
    setObjectCamera('dark', 'other')
    addLuaSprite('dark')
    setBlendMode('dark', 'multiply')

-- WEAS

    makeLuaSprite('desc', 'luaver/shop/desc', 38, 565)
    setObjectCamera('desc', 'other')
    addLuaSprite('desc')
    setProperty('desc.alpha', 0)
    doTweenY('desc', 'desc', 585, 2, 'circOut')
    doTweenAlpha('desca', 'desc', 1, 2)

    createInstance('dialogue', 'flixel.addons.text.FlxTypeText', {62, 611, 653, "Oh, welcome!", 24})
    setObjectCamera('dialogue', 'other')
    setTextAlignment('dialogue', 'left')
    addInstance('dialogue')
    setTextFont('dialogue', 'changa.ttf')
    callMethod('dialogue.start', {0.07})
    setProperty('dialogue.alpha', 0)
    doTweenAlpha('dialogue', 'dialogue', 1, 2)
    playSound('DIALOGUES/start0', 1, 'start')

    runTimer('afk', getRandomInt(15, 30))

    makeLuaSprite('miashop', 'luaver/shop/miashop', -50, 101)
    setObjectCamera('miashop', 'other')
    addLuaSprite('miashop')
    setProperty('miashop.alpha', 0)
    doTweenX('miashop', 'miashop', 15, 2, 'circOut')
    doTweenAlpha('miashopa', 'miashop', 1, 2)

    makeLuaSprite('square', 'luaver/shop/square', 769, 137)
    setObjectCamera('square', 'other')
    addLuaSprite('square')

    makeLuaText('store', 'Common Items', 458, 769, 151)
    setTextSize('store', 28)
    setTextBorder('store', 0)
    setTextFont('store', 'changa.ttf')
    setObjectCamera('store', 'other')
    addLuaText('store')
    setObjectOrder('store', getObjectOrder('square') + 1)

    makeLuaSprite('item0', 'luaver/shop/0', 806, 220)
    setObjectCamera('item0', 'other')
    addLuaSprite('item0')

    makeLuaSprite('item1', 'luaver/shop/1', 906, 220)
    setObjectCamera('item1', 'other')
    addLuaSprite('item1')

    makeLuaSprite('item2', 'luaver/shop/2', 1006, 220)
    setObjectCamera('item2', 'other')
    addLuaSprite('item2')

    makeLuaSprite('item3', 'luaver/shop/3', 1106, 220)
    setObjectCamera('item3', 'other')
    addLuaSprite('item3')

    makeLuaSprite('item4', 'luaver/shop/4', 806, 321)
    setObjectCamera('item4', 'other')
    addLuaSprite('item4')

    makeLuaSprite('item5', 'luaver/shop/5', 906, 321)
    setObjectCamera('item5', 'other')
    addLuaSprite('item5')

    makeLuaSprite('item6', 'luaver/shop/6', 1006, 321)
    setObjectCamera('item6', 'other')
    addLuaSprite('item6')

    makeLuaSprite('item7', 'luaver/shop/7', 1106, 321)
    setObjectCamera('item7', 'other')
    addLuaSprite('item7')

    makeLuaSprite('item8', 'luaver/shop/8', 806, 417)
    setObjectCamera('item8', 'other')
    addLuaSprite('item8')

    makeLuaSprite('item9', 'luaver/shop/9', 906, 417)
    setObjectCamera('item9', 'other')
    addLuaSprite('item9')

    makeLuaSprite('select', 'luaver/shop/select', getProperty('item0.x') - 4, getProperty('item0.y') - 4)
    setObjectCamera('select', 'other')
    addLuaSprite('select')

-- BOTONES

    makeLuaSprite('prev', 'luaver/shop/arrow', 750, 147)
    setObjectCamera('prev', 'other')
    addLuaSprite('prev')
    setProperty('prev.flipX', true)

    makeLuaSprite('prev_hover', 'luaver/shop/arrow1', 750, 147)
    setObjectCamera('prev_hover', 'other')
    addLuaSprite('prev_hover')
    setProperty('prev_hover.flipX', true)
    setProperty('prev_hover.alpha', 0)

    makeLuaSprite('next', 'luaver/shop/arrow', 1208, 147)
    setObjectCamera('next', 'other')
    addLuaSprite('next')

    makeLuaSprite('next_hover', 'luaver/shop/arrow1', 1208, 147)
    setObjectCamera('next_hover', 'other')
    addLuaSprite('next_hover')
    setProperty('next_hover.alpha', 0)

    makeLuaSprite('quit', 'luaver/gacha/back0', 32, 45)
    setObjectCamera('quit', 'other')
    addLuaSprite('quit')

    makeLuaSprite('quit_hover', 'luaver/gacha/back1', 32, 45)
    setObjectCamera('quit_hover', 'other')
    addLuaSprite('quit_hover')
    setProperty('quit_hover.alpha', 0)

    makeLuaSprite('buy', 'luaver/shop/buy0', 824, 538)
    setObjectCamera('buy', 'other')
    addLuaSprite('buy')
    setProperty('buy.alpha', 0.5)

    makeLuaSprite('buy_hover', 'luaver/shop/buy1', 824, 538)
    setObjectCamera('buy_hover', 'other')
    addLuaSprite('buy_hover')
    setProperty('buy_hover.alpha', 0)

    makeLuaText('priceX', '')
    addLuaText('priceX')

    makeLuaText('price', '', 0, 1082, 551)
    setTextSize('price', 28)
    setTextBorder('price', 0)
    setTextFont('price', 'changa.ttf')
    setObjectCamera('price', 'other')
    addLuaText('price')
    setProperty('price.alpha', 0.5)

    setObjectOrder('price', getObjectOrder('buy_hover') + 1)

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

    makeLuaSprite('black', ''); addLuaSprite('black')
    makeGraphic('black', 1280, 720, 'FFFFFF'); setProperty('black.alpha', 0)
    setObjectCamera('black', 'other')

    makeLuaSprite('fighter', 'luaver/shop/fighter', 35, 410)
    setObjectCamera('fighter', 'other')
    addLuaSprite('fighter')

    makeAnimatedLuaSprite('slot1', 'item', 35, 410)
    addAnimationByPrefix('slot1', 'empty', 'empty')
    addAnimationByPrefix('slot1', 'cookie', 'cookie')
    addAnimationByPrefix('slot1', 'cake', 'cake')
    addAnimationByPrefix('slot1', 'juice', 'juice')
    addAnimationByPrefix('slot1', 'ice', 'ice')
    addAnimationByPrefix('slot1', 'chili', 'chili')
    addAnimationByPrefix('slot1', 'mint', 'mint')
    addAnimationByPrefix('slot1', 'energy', 'energy')
    addAnimationByPrefix('slot1', 'mic', 'mic')
    addAnimationByPrefix('slot1', 'poison', 'poison')
    addAnimationByPrefix('slot1', 'shield', 'shield')
    addAnimationByPrefix('slot1', 'multiplier', 'multi')
    addAnimationByPrefix('slot1', 'mic2', '2mic')
    addAnimationByPrefix('slot1', 'poison2', '2poison')
    addAnimationByPrefix('slot1', 'shield2', '2shield')
    scaleObject('slot1', 0.6, 0.6)
    setObjectCamera('slot1', 'other')
    addLuaSprite('slot1')

    makeAnimatedLuaSprite('slot2', 'item', 89, 410)
    addAnimationByPrefix('slot2', 'empty', 'empty')
    addAnimationByPrefix('slot2', 'cookie', 'cookie')
    addAnimationByPrefix('slot2', 'cake', 'cake')
    addAnimationByPrefix('slot2', 'juice', 'juice')
    addAnimationByPrefix('slot2', 'ice', 'ice')
    addAnimationByPrefix('slot2', 'chili', 'chili')
    addAnimationByPrefix('slot2', 'mint', 'mint')
    addAnimationByPrefix('slot2', 'energy', 'energy')
    addAnimationByPrefix('slot2', 'mic', 'mic')
    addAnimationByPrefix('slot2', 'poison', 'poison')
    addAnimationByPrefix('slot2', 'shield', 'shield')

    addAnimationByPrefix('slot2', 'multiplier', 'multi')
    addAnimationByPrefix('slot2', 'mic2', '2mic')
    addAnimationByPrefix('slot2', 'poison2', '2poison')
    addAnimationByPrefix('slot2', 'shield2', '2shield')
    scaleObject('slot2', 0.6, 0.6)
    setObjectCamera('slot2', 'other')
    addLuaSprite('slot2')

    makeLuaSprite('singer', 'luaver/shop/singer', 35, 490)
    setObjectCamera('singer', 'other')
    addLuaSprite('singer')

    makeAnimatedLuaSprite('slot3', 'item', 35, 490)
    addAnimationByPrefix('slot3', 'empty', 'empty')
    addAnimationByPrefix('slot3', 'cookie', 'cookie')
    addAnimationByPrefix('slot3', 'cake', 'cake')
    addAnimationByPrefix('slot3', 'juice', 'juice')
    addAnimationByPrefix('slot3', 'ice', 'ice')
    addAnimationByPrefix('slot3', 'chili', 'chili')
    addAnimationByPrefix('slot3', 'mint', 'mint')
    addAnimationByPrefix('slot3', 'energy', 'energy')
    addAnimationByPrefix('slot3', 'mic', 'mic')
    addAnimationByPrefix('slot3', 'poison', 'poison')
    addAnimationByPrefix('slot3', 'shield', 'shield')

    addAnimationByPrefix('slot3', 'multiplier', 'multi')
    addAnimationByPrefix('slot3', 'mic2', '2mic')
    addAnimationByPrefix('slot3', 'poison2', '2poison')
    addAnimationByPrefix('slot3', 'shield2', '2shield')
    scaleObject('slot3', 0.6, 0.6)
    setObjectCamera('slot3', 'other')
    addLuaSprite('slot3')

    makeAnimatedLuaSprite('slot4', 'item', 89, 490)
    addAnimationByPrefix('slot4', 'empty', 'empty')
    addAnimationByPrefix('slot4', 'cookie', 'cookie')
    addAnimationByPrefix('slot4', 'cake', 'cake')
    addAnimationByPrefix('slot4', 'juice', 'juice')
    addAnimationByPrefix('slot4', 'ice', 'ice')
    addAnimationByPrefix('slot4', 'chili', 'chili')
    addAnimationByPrefix('slot4', 'mint', 'mint')
    addAnimationByPrefix('slot4', 'energy', 'energy')
    addAnimationByPrefix('slot4', 'mic', 'mic')
    addAnimationByPrefix('slot4', 'poison', 'poison')
    addAnimationByPrefix('slot4', 'shield', 'shield')

    addAnimationByPrefix('slot4', 'multiplier', 'multi')
    addAnimationByPrefix('slot4', 'mic2', '2mic')
    addAnimationByPrefix('slot4', 'poison2', '2poison')
    addAnimationByPrefix('slot4', 'shield2', '2shield')
    scaleObject('slot4', 0.6, 0.6)
    setObjectCamera('slot4', 'other')
    addLuaSprite('slot4')

    playAnim('slot1', getDataFromSave('TH2L', 'slot1'))
    playAnim('slot2', getDataFromSave('TH2L', 'slot2'))
    playAnim('slot3', getDataFromSave('TH2L', 'slot3'))
    playAnim('slot4', getDataFromSave('TH2L', 'slot4'))

    makeLuaSprite('focus_screen', 'focus2', -100, 300)
    setObjectCamera('focus_screen', 'other')
    addLuaSprite('focus_screen', true)
    setProperty('focus_screen.alpha', 0)
    setProperty('focus_screen.scale.x', 6.7)
    setProperty('focus_screen.scale.y', 6.7)

    makeAnimatedLuaSprite('press', 'game_interface/press', 0, 0)
    addAnimationByPrefix('press', 'anim', 'press idle', 32, false)
    setObjectCamera('press', 'other')
    scaleObject('press', 0.7, 0.7)
    addLuaSprite('press', true)
    setBlendMode('press', 'add')

    makeLuaSprite('cursor', 'cursor')
    setObjectCamera('cursor', 'other')
    addLuaSprite('cursor', true)

end










function onTimerCompleted(tag)
    if tag == 'music' then
        if not getDataFromSave('TH2L', 'drama') then
            playMusic('ost/shop', 0.3, true)
        else
            playMusic('void', 0.1, true)
        end
    end

    if tag == 'canChange' then 
        canChange = true
    end

    if tag == 'hoverthing' then
        hover = 'item'..item
    end

    if tag == 'main' then
        if canLoad then
        onTransition()
        end

        load = 'main-menu'
    end

    if tag == 'afk' then
        setProperty('mia.y', 26 - 30)
        doTweenY('mia', 'mia', 26, 0.3, 'circOut')
        setProperty('mia.scale.x', 0.9)
        setProperty('mia.scale.y', 1.1)
        doTweenX('miaX', 'mia.scale', 1, 0.3, 'circOut')
        doTweenY('miaY', 'mia.scale', 1, 0.3, 'circOut')

        afk = getRandomInt(0, 5)

        if afk == 0 then
        callMethod('dialogue.resetText', {"Don't you get lazy about always doing the same thing?"})
        callMethod('dialogue.start', {0.02})
        elseif afk == 1 then
        callMethod('dialogue.resetText', {"Do you think I should sell more types of ice cream? I say this one is more than enough"})
        callMethod('dialogue.start', {0.02})
        elseif afk == 2 then
        callMethod('dialogue.resetText', {"I don't really know much about those Erazors, but my colleagues have told me some terrible stories!"})
        callMethod('dialogue.start', {0.02})
        elseif afk == 3 then
        callMethod('dialogue.resetText', {"Do you believe that demons are really what they say? I think they can be found even behind pretty..."})
        callMethod('dialogue.start', {0.02})
        elseif afk == 4 then
        callMethod('dialogue.resetText', {"My mom and I used to bake a lot of cookies and cakes because my sister Strawbella loved them..."})
        callMethod('dialogue.start', {0.02})
        elseif afk == 5 then
        callMethod('dialogue.resetText', {"Don't get frustrated if you don't have the same rhythm as others, your authenticity will lead you..."})
        callMethod('dialogue.start', {0.02})
        end

        playSound('DIALOGUES/afk'..afk, 1, 'afk')
        runTimer('afk', getRandomInt(15, 30))
    end
end






















function onUpdate()

changeDiscordPresence("In the Mia's Shop", 'Coins: '..getDataFromSave('TH2L', 'coins'), '', false, false, 'shop')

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

    setProperty('cursor.x', getMouseX('other'))
    setProperty('cursor.y', getMouseY('other'))

    if mousePressed('left') and getProperty('cursor.scale.x') ~= 0.9 then
        doTweenX('cursorX', 'cursor.scale', 0.9, 0.3, 'backOut')
        doTweenY('cursorY', 'cursor.scale', 0.9, 0.3, 'backOut')
    end

    if mouseReleased('left') and getProperty('cursor.scale.x') ~= 1 then
        playSound('MENUSOUNDS/click_Release', 1)
        doTweenX('cursorX', 'cursor.scale', 1, 0.3, 'backOut')
        doTweenY('cursorY', 'cursor.scale', 1, 0.3, 'backOut')
        setProperty('press.x', getMouseX('other') - 38)
        setProperty('press.y', getMouseY('other') - 35)
        playAnim('press', 'anim', true)
    end


    if keyboardJustPressed('R') then
        if canLoad then
        onTransition()
        end

        load = 'shop'
    end






        if mouseOverlaps('quit', 'camOther') then
            if hover ~= 'quit' and menu == 0 then
                playSound('MENUSOUNDS/menu_scroll', 1)
                setProperty('quit_hover.alpha', 1)
                setProperty('quit_hover.scale.x', 1.1)
                setProperty('quit_hover.scale.y', 1.1)
                doTweenX('quitX', 'quit_hover.scale', 1, 0.3, 'circOut')
                doTweenY('quitY', 'quit_hover.scale', 1, 0.3, 'circOut')
                hover = 'quit'
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end

            if mouseClicked('left') then
                setProperty('mia.y', 26 - 30)
    doTweenY('mia', 'mia', 26, 0.3, 'circOut')
    setProperty('mia.scale.x', 0.9)
    setProperty('mia.scale.y', 1.1)
    doTweenX('miaX', 'mia.scale', 1, 0.3, 'circOut')
    doTweenY('miaY', 'mia.scale', 1, 0.3, 'circOut')

    playSound('MENUSOUNDS/menu_Back', 1)
    menu = 99
    soundFadeOut('start', 0.3, 0)
    soundFadeOut('afk', 0.3, 0)
    soundFadeOut('desc', 0.3, 0)

    farewell = getRandomInt(1, 3)

    if farewell == 1 then
        callMethod('dialogue.resetText', {"See you next time"})
        callMethod('dialogue.start', {0.02})
    elseif farewell == 2 then
        callMethod('dialogue.resetText', {"Bye, bye!~"})
        callMethod('dialogue.start', {0.02})
    elseif farewell == 3 then
        callMethod('dialogue.resetText', {"Good luck!"})
        callMethod('dialogue.start', {0.02})
    end

    playSound('DIALOGUES/farewell'..farewell, 1, 'desc')
    runTimer('main', 3)

    removeLuaSprite('black')

    makeLuaSprite('black', ''); addLuaSprite('black')
    makeGraphic('black', 1280, 720, '000000'); setProperty('black.alpha', 0)
    setObjectCamera('black', 'other')

    doTweenAlpha('black', 'black', 1, 2.9)
    soundFadeOut(_, 2, 0)
            end
        else
            setProperty('quit_hover.alpha', 0)
            if hover == 'quit' then
            hover = 'empty'
            end
        end




        if mouseOverlaps('prev', 'camOther') then
            if getProperty('prev_hover.alpha') ~= 1 and menu == 0 then
                item = -1
                playSound('MENUSOUNDS/menu_scroll', 1)
                setProperty('prev_hover.alpha', 1)
                setProperty('prev_hover.scale.x', 1.1)
                setProperty('prev_hover.scale.y', 1.1)
                doTweenX('prevX', 'prev_hover.scale', 1, 0.3, 'circOut')
                doTweenY('prevY', 'prev_hover.scale', 1, 0.3, 'circOut')
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end

            if mouseClicked('left') and canChange then
                playSound('MENUSOUNDS/menu_accept', 1)
                changePage(0)
                canChange = false
                runTimer('canChange', 0.02)

                if not canScroll then
                    deselect()
                end
            end
        else
            setProperty('prev_hover.alpha', 0)
            if hover == 'prev' then
            hover = ''
            end
        end



        if mouseOverlaps('next', 'camOther') then
            if getProperty('next_hover.alpha') ~= 1 and menu == 0 then
                item = -1
                playSound('MENUSOUNDS/menu_scroll', 1)
                setProperty('next_hover.alpha', 1)
                setProperty('next_hover.scale.x', 1.1)
                setProperty('next_hover.scale.y', 1.1)
                doTweenX('nextX', 'next_hover.scale', 1, 0.3, 'circOut')
                doTweenY('nextY', 'next_hover.scale', 1, 0.3, 'circOut')
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end

            if mouseClicked('left') and canChange then
                playSound('MENUSOUNDS/menu_accept', 1)
                changePage(1)
                canChange = false
                runTimer('canChange', 0.02)

                if not canScroll then
                    deselect()
                end
            end
        else
            setProperty('next_hover.alpha', 0)
            if hover == 'next' then
            hover = ''
            end
        end













        if page == 0 then

        if mouseOverlaps('item0', 'camOther') and canScroll then
            if item ~= 0 and menu == 0 then
                item = 0
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 5
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item0' then
                hover = ''
            end
        end



        if mouseOverlaps('item1', 'camOther') and canScroll then
            if item ~= 1 and menu == 0 then
                item = 1
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 12
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item1' then
                hover = ''
            end
        end

        if mouseOverlaps('item2', 'camOther') and canScroll then
            if item ~= 2 and menu == 0 then
                item = 2
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 7
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item2' then
                hover = ''
            end
        end

        if mouseOverlaps('item3', 'camOther') and canScroll then
            if item ~= 3 and menu == 0 then
                item = 3
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 18
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item3' then
                hover = ''
            end
        end

        if mouseOverlaps('item4', 'camOther') and canScroll then
            if item ~= 4 and menu == 0 then
                item = 4
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 16
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item4' then
                hover = ''
            end
        end

        if mouseOverlaps('item5', 'camOther') and canScroll then
            if item ~= 5 and menu == 0 then
                item = 5
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 8
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item5' then
                hover = ''
            end
        end

        if mouseOverlaps('item6', 'camOther') and canScroll then
            if item ~= 6 and menu == 0 then
                item = 6
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 13
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item6' then
                hover = ''
            end
        end

        if mouseOverlaps('item7', 'camOther') and canScroll then
            if item ~= 7 and menu == 0 then
                item = 7
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 20
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item7' then
                hover = ''
            end
        end

        if mouseOverlaps('item8', 'camOther') and canScroll then
            if item ~= 8 and menu == 0 then
                item = 8
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 35
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item8' then
                hover = ''
            end
        end

        if mouseOverlaps('item9', 'camOther') and canScroll then
            if item ~= 9 and menu == 0 then
                item = 9
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 17
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item9' then
            hover = ''
            end
        end




        elseif page == 1 then




        if mouseOverlaps('item10', 'camOther') and canScroll then
            if item ~= 10 and menu == 0 then
                item = 10
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 0
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item10' then
            hover = ''
            end
        end

        if mouseOverlaps('item11', 'camOther') and canScroll then
            if item ~= 11 and menu == 0 then
                item = 11
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 0
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item11' then
            hover = ''
            end
        end

        if mouseOverlaps('item12', 'camOther') and canScroll then
            if item ~= 12 and menu == 0 then
                item = 12
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 0
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item12' then
            hover = ''
            end
        end

        if mouseOverlaps('item13', 'camOther') and canScroll then
            if item ~= 13 and menu == 0 then
                item = 13
                playSound('MENUSOUNDS/cute_scroll', 0.4)
                doTweenX('selectX', 'select', getProperty('item'..item..'.x') - 4, 0.2, 'backOut')
                doTweenY('selectY', 'select', getProperty('item'..item..'.y') - 4, 0.2, 'backOut')
                hover = 'item'..item
                price = 0
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            if hover == 'item13' then
            hover = ''
            end
        end


        end






        if mouseOverlaps('buy', 'camOther') and not canScroll then
            if hover ~= 'buy' and menu == 0 then
                hover = 'buy'
                playSound('MENUSOUNDS/menu_scroll', 1)
                setProperty('buy_hover.alpha', 1)
                setProperty('buy_hover.scale.x', 1.1)
                setProperty('buy_hover.scale.y', 1.1)
                doTweenX('buyX', 'buy_hover.scale', 1, 0.3, 'circOut')
                doTweenY('buyY', 'buy_hover.scale', 1, 0.3, 'circOut')
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
            end
        else
            setProperty('buy_hover.alpha', 0)
            if hover == 'buy' then
            hover = ''
            end
        end





        if mouseOverlaps('item'..item, 'camOther') and mouseClicked('left') and not canScroll then
            deselect()
        end





if hover == 'item'..item and mouseClicked('left') then
    playSound('MENUSOUNDS/menu_btn_About', 1)
    itemExplanation(item)
    canScroll = false
    cancelTimer('afk')
    runTimer('afk', getRandomInt(15, 30))
end




if hover == 'buy' and mouseClicked('left') and page ~= 1 and not canScroll then
    cancelTimer('afk')

    if getDataFromSave('TH2L', 'coins') >= price then
        soundFadeOut('start', 0.3, 0)
        soundFadeOut('afk', 0.3, 0)
        soundFadeOut('desc', 0.3, 0)
        playSound('MENUSOUNDS/menu_accept', 1)
        doTweenAlpha('black', 'black', 0.3, 0.5)
        doTweenAlpha('focus_screen', 'focus_screen', 0.8, 1)
        menu = 1
    else
        playSound('MENUSOUNDS/menu_btn_Locked', 1)
    end
end




if hover == 'buy' and mouseClicked('left') and page == 1 then
    cancelTimer('afk')

    if item == 10 then
        itemName = 'multiplier'
    elseif item == 11 then
        itemName = 'poison2'
    elseif item == 12 then
        itemName = 'shield2'
    elseif item == 13 then
        itemName = 'mic2'
    end

    if getDataFromSave('TH2L', itemName) > 0 then
        soundFadeOut('start', 0.3, 0)
        soundFadeOut('afk', 0.3, 0)
        soundFadeOut('desc', 0.3, 0)
        playSound('MENUSOUNDS/menu_accept', 1)
        doTweenAlpha('black', 'black', 0.3, 0.5)
        doTweenAlpha('focus_screen', 'focus_screen', 0.8, 1)
        menu = 1
    else
        playSound('MENUSOUNDS/menu_btn_Locked', 1)
    end
end



if hover == 'next' and mouseClicked('left') and canChange then
    playSound('MENUSOUNDS/menu_accept', 1)
    changePage(1)
    canChange = false
    runTimer('canChange', 0.02)
end


        if mouseOverlaps('fighter', 'camOther') then
            if hover ~= 'fighter' and menu == 1 then
                    playSound('MENUSOUNDS/menu_scroll', 1)
                doTweenX('fighterX', 'fighter.scale', 1.1, 0.3, 'circOut')
                doTweenY('fighterY', 'fighter.scale', 1.1, 0.3, 'circOut')
                hover = 'fighter'
            end
        else
            if hover == 'fighter' then
                doTweenX('fighterX', 'fighter.scale', 1, 0.3, 'circOut')
                doTweenY('fighterY', 'fighter.scale', 1, 0.3, 'circOut')
                hover = 'empty'
            end
        end









        if mouseOverlaps('singer', 'camOther') then
            if hover ~= 'singer' and menu == 1 then
                playSound('MENUSOUNDS/menu_scroll', 1)
                doTweenX('singerX', 'singer.scale', 1.1, 0.3, 'circOut')
                doTweenY('singerY', 'singer.scale', 1.1, 0.3, 'circOut')
                hover = 'singer'
            end
        else
            if hover == 'singer' then
                doTweenX('singerX', 'singer.scale', 1, 0.3, 'circOut')
                doTweenY('singerY', 'singer.scale', 1, 0.3, 'circOut')
                hover = 'empty'
            end
        end







if hover == 'fighter' and mouseClicked('left') then
    buyItem(item, 0)
    busy = 0
    doTweenX('fighterX', 'fighter.scale', 1, 0.3, 'bounceOut')
    doTweenY('fighterY', 'fighter.scale', 1, 0.3, 'bounceOut')
end

if hover == 'singer' and mouseClicked('left') then
    buyItem(item, 1)
    busy = 0
    doTweenX('singerX', 'singer.scale', 1, 0.3, 'bounceOut')
    doTweenY('singerY', 'singer.scale', 1, 0.3, 'bounceOut')
end


doTweenX('priceX', 'priceX', price, 0.5, 'circOut')
setTextString('price', string.format("%.0f", getProperty('priceX.x'))..'$')

end





function buyItem(itemID, character)

    hover = ''

    if itemID == 0 then
        itemName = 'cookie'
    elseif itemID == 1 then
        itemName = 'cake'
    elseif itemID == 2 then
        itemName = 'juice'
    elseif itemID == 3 then
        itemName = 'ice'
    elseif itemID == 4 then
        itemName = 'chilli'
    elseif itemID == 5 then
        itemName = 'mint'
    elseif itemID == 6 then
        itemName = 'energy'
    elseif itemID == 7 then
        itemName = 'mic'
    elseif itemID == 8 then
        itemName = 'poison'
    elseif itemID == 9 then
        itemName = 'shield'
    elseif itemID == 10 then
        itemName = 'multiplier'
    elseif itemID == 11 then
        itemName = 'poison2'
    elseif itemID == 12 then
        itemName = 'shield2'
    elseif itemID == 13 then
        itemName = 'mic2'
    end


    if character == 0 then
        if getDataFromSave('TH2L', 'slot1') ~= 'empty' then
            busy = busy + 1
        end

        if getDataFromSave('TH2L', 'slot2') ~= 'empty' then
            busy = busy + 1
        end

        if busy == 0 then
            setDataFromSave('TH2L', 'slot1', itemName)
            onPurchased()
        elseif busy == 1 then
            setDataFromSave('TH2L', 'slot2', itemName)
            onPurchased()
        elseif busy == 2 then
            playSound('MENUSOUNDS/menu_btn_Locked', 1)
        end
    end


    if character == 1 then
        if getDataFromSave('TH2L', 'slot3') ~= 'empty' then
            busy = busy + 1
        end

        if getDataFromSave('TH2L', 'slot4') ~= 'empty' then
            busy = busy + 1
        end

        if busy == 0 then
            setDataFromSave('TH2L', 'slot3', itemName)
            onPurchased()
        elseif busy == 1 then
            setDataFromSave('TH2L', 'slot4', itemName)
            onPurchased()
        elseif busy == 2 then
            playSound('MENUSOUNDS/menu_btn_Locked', 1)
        end
    end
end







function onPurchased()

    playSound('inventory', 1)

    if page == 1 then
    setDataFromSave('TH2L', itemName, getDataFromSave('TH2L', itemName) - 1)
    removeLuaText('item10s')
    removeLuaText('item11s')
    removeLuaText('item12s')
    removeLuaText('item13s')

    makeLuaText('item10s', getDataFromSave('TH2L', 'multiplier'), 0, 810, 270)
    setTextSize('item10s', 24)
    setTextFont('item10s', 'changa.ttf')
    setObjectCamera('item10s', 'other')
    addLuaText('item10s')
    setObjectOrder('item10s', getObjectOrder('item10') + 1)

    makeLuaText('item11s', getDataFromSave('TH2L', 'poison2'), 0, 910, 270)
    setTextSize('item11s', 24)
    setTextFont('item11s', 'changa.ttf')
    setObjectCamera('item11s', 'other')
    addLuaText('item11s')
    setObjectOrder('item11s', getObjectOrder('item11') + 1)

    makeLuaText('item12s', getDataFromSave('TH2L', 'shield2'), 0, 1010, 270)
    setTextSize('item12s', 24)
    setTextFont('item12s', 'changa.ttf')
    setObjectCamera('item12s', 'other')
    addLuaText('item12s')
    setObjectOrder('item12s', getObjectOrder('item12') + 1)

    makeLuaText('item13s', getDataFromSave('TH2L', 'mic2'), 0, 1110, 270)
    setTextSize('item13s', 24)
    setTextFont('item13s', 'changa.ttf')
    setObjectCamera('item13s', 'other')
    addLuaText('item13s')
    setObjectOrder('item13s', getObjectOrder('item13') + 1)
    end

    menu = 0
    playSound('money', 1)
    setDataFromSave('TH2L', 'coins', getDataFromSave('TH2L', 'coins') - price)
    doTweenAlpha('black', 'black', 0, 0.5)
    doTweenAlpha('focus_screen', 'focus_screen', 0, 0.3)
    setTextString('coins_txt', getDataFromSave('TH2L', 'coins'))
    playAnim('slot1', getDataFromSave('TH2L', 'slot1'))
    playAnim('slot2', getDataFromSave('TH2L', 'slot2'))
    playAnim('slot3', getDataFromSave('TH2L', 'slot3'))
    playAnim('slot4', getDataFromSave('TH2L', 'slot4'))

                setProperty('buy.alpha', 0.5)
                setProperty('price.alpha', 0.5)
                playSound('MENUSOUNDS/menu_Back', 1)
                soundFadeOut('desc', 0.3, 0)
                callMethod('dialogue.resetText', {"..."})
                callMethod('dialogue.start', {0.1})
                canScroll = true
                runTimer('hoverthing', 0.1)
                setProperty('item'..item..'.scale.x', 0.9)
                setProperty('item'..item..'.scale.y', 0.9)
                doTweenX('itemX', 'item'..item..'.scale', 1, 0.3, 'backOut')
                doTweenY('itemY', 'item'..item..'.scale', 1, 0.3, 'backOut')

                setProperty('select.scale.x', 0.9)
                setProperty('select.scale.y', 0.9)
                doTweenX('selectsX', 'select.scale', 1, 0.3, 'backOut')
                doTweenY('selectsY', 'select.scale', 1, 0.3, 'backOut')
                doTweenColor('selectC', 'select', 'FFFFFF', 0.3)
                cancelTimer('afk')
                runTimer('afk', getRandomInt(15, 30))
end







function itemExplanation(itemID)
    setProperty('buy.alpha', 1)
    setProperty('price.alpha', 1)
    setProperty('mia.y', 26 - 30)
    doTweenY('mia', 'mia', 26, 0.3, 'circOut')
    setProperty('mia.scale.x', 0.9)
    setProperty('mia.scale.y', 1.1)
    doTweenX('miaX', 'mia.scale', 1, 0.3, 'circOut')
    doTweenY('miaY', 'mia.scale', 1, 0.3, 'circOut')

    setProperty('item'..item..'.scale.x', 0.9)
    setProperty('item'..item..'.scale.y', 0.9)
    doTweenX('itemX', 'item'..item..'.scale', 1, 0.3, 'backOut')
    doTweenY('itemY', 'item'..item..'.scale', 1, 0.3, 'backOut')

    setProperty('select.scale.x', 0.9)
    setProperty('select.scale.y', 0.9)
    doTweenX('selectsX', 'select.scale', 1, 0.3, 'backOut')
    doTweenY('selectsY', 'select.scale', 1, 0.3, 'backOut')
    doTweenColor('selectC', 'select', 'FFFF00', 0.3)

    setProperty('desc.y', 585 - 10)
    doTweenY('desc', 'desc', 585, 0.3, 'circOut')

    soundFadeOut('start', 0.3, 0)
    soundFadeOut('afk', 0.3, 0)
    --playSound('DIALOGUES/desc'..itemID, 1, 'desc')

    if itemID == 0 then
        callMethod('dialogue.resetText', {"This cookie will heal you a little, I made it just for you!"})
        callMethod('dialogue.start', {0.02})
    end

    if itemID == 1 then
        callMethod('dialogue.resetText', {"This cake will cure you completely, glutton!"})
        callMethod('dialogue.start', {0.02})
    end

    if itemID == 2 then
        callMethod('dialogue.resetText', {"This energizer will give you a lot of strength for a few seconds, don't take too much!"})
        callMethod('dialogue.start', {0.02})
    end

    if itemID == 3 then
        callMethod('dialogue.resetText', {"This ice cream will cure your fighter and your singer progressively, it's my favorite!"})
        callMethod('dialogue.start', {0.02})
    end
end



function onTweenCompleted(tag)
    if tag == 'sticker1' then
        setProperty('sticker1.y', -720)
        setProperty('sticker2.y', 0)
        doTweenY('sticker1', 'sticker1', 0, 30)
        doTweenY('sticker2', 'sticker2', 720, 30)
    end

    if tag == 'ld_0' then
        canLoad = true
    end

    if tag == 'ld_1a' then
        loadSong(load)
    end
end



function onTransition()
    canLoad = false
    soundFadeOut(_, 0.3, 0)
    setProperty('ld_0.flipX', false)
    setProperty('ld_1.flipX', false)
    doTweenY('ld_rec', 'ld_rec.scale', 1, 0.3, 'circOut')
    doTweenY('ld_txt', 'ld_txt.scale', 1, 0.3, 'circOut')
    setProperty('ld_0.x', -1640)
    setProperty('ld_1.x', -1640)
    doTweenX('ld_1a', 'ld_1', 0, 0.6, 'circOut')
    doTweenX('ld_0a', 'ld_0', 0, 0.3, 'circOut')
end




function changePage(direction)

    playSound('MENUSOUNDS/menu_LevelsSlide', 1)
    setProperty('store.alpha', 0)
    doTweenAlpha('store', 'store', 1, 0.5, 'circOut')

    price = 0

    if page == 0 then

    item = 0

    removeLuaSprite('item0')
    removeLuaSprite('item1')
    removeLuaSprite('item2')
    removeLuaSprite('item3')
    removeLuaSprite('item4')
    removeLuaSprite('item5')
    removeLuaSprite('item6')
    removeLuaSprite('item7')
    removeLuaSprite('item8')
    removeLuaSprite('item9')

    makeLuaSprite('item10', 'luaver/shop/10', 806, 220 - 10)
    setObjectCamera('item10', 'other')
    addLuaSprite('item10')
    doTweenY('item10k', 'item10', 220, 0.5, 'circOut')

    makeLuaText('item10s', getDataFromSave('TH2L', 'multiplier'), 0, 810, 270)
    setTextSize('item10s', 24)
    setTextFont('item10s', 'changa.ttf')
    setObjectCamera('item10s', 'other')
    addLuaText('item10s')
    setObjectOrder('item10s', getObjectOrder('item10') + 1)

    makeLuaSprite('item11', 'luaver/shop/11', 906, 220 - 10)
    setObjectCamera('item11', 'other')
    addLuaSprite('item11')
    doTweenY('item11k', 'item11', 220, 0.5, 'circOut')

    makeLuaText('item11s', getDataFromSave('TH2L', 'poison2'), 0, 910, 270)
    setTextSize('item11s', 24)
    setTextFont('item11s', 'changa.ttf')
    setObjectCamera('item11s', 'other')
    addLuaText('item11s')
    setObjectOrder('item11s', getObjectOrder('item11') + 1)

    makeLuaSprite('item12', 'luaver/shop/12', 1006, 220 - 10)
    setObjectCamera('item12', 'other')
    addLuaSprite('item12')
    doTweenY('item12k', 'item12', 220, 0.5, 'circOut')

    makeLuaText('item12s', getDataFromSave('TH2L', 'shield2'), 0, 1010, 270)
    setTextSize('item12s', 24)
    setTextFont('item12s', 'changa.ttf')
    setObjectCamera('item12s', 'other')
    addLuaText('item12s')
    setObjectOrder('item12s', getObjectOrder('item12') + 1)

    makeLuaSprite('item13', 'luaver/shop/13', 1106, 220 - 10)
    setObjectCamera('item13', 'other')
    addLuaSprite('item13')
    doTweenY('item13k', 'item13', 220, 0.5, 'circOut')

    makeLuaText('item13s', getDataFromSave('TH2L', 'mic2'), 0, 1110, 270)
    setTextSize('item13s', 24)
    setTextFont('item13s', 'changa.ttf')
    setObjectCamera('item13s', 'other')
    addLuaText('item13s')
    setObjectOrder('item13s', getObjectOrder('item13') + 1)

    doTweenX('selectX', 'select', 806 - 4, 0.5, 'circOut')
    doTweenY('selectY', 'select', 220 - 4, 0.5, 'circOut')

    setTextString('store', 'Gacha Inventory')
    page = 1

    elseif page == 1 and canChange then

    item = 10


        setTextString('store', 'Common Items')

    removeLuaSprite('item10')
    removeLuaSprite('item11')
    removeLuaSprite('item12')
    removeLuaSprite('item13')
    removeLuaText('item10s')
    removeLuaText('item11s')
    removeLuaText('item12s')
    removeLuaText('item13s')

    makeLuaSprite('item0', 'luaver/shop/0', 806, 220 - 10)
    setObjectCamera('item0', 'other')
    addLuaSprite('item0')
    doTweenY('item0k', 'item0', 220, 0.5, 'circOut')

    makeLuaSprite('item1', 'luaver/shop/1', 906, 220 - 10)
    setObjectCamera('item1', 'other')
    addLuaSprite('item1')
    doTweenY('item1k', 'item1', 220, 0.5, 'circOut')

    makeLuaSprite('item2', 'luaver/shop/2', 1006, 220 - 10)
    setObjectCamera('item2', 'other')
    addLuaSprite('item2')
    doTweenY('item2k', 'item2', 220, 0.5, 'circOut')

    makeLuaSprite('item3', 'luaver/shop/3', 1106, 220 - 10)
    setObjectCamera('item3', 'other')
    addLuaSprite('item3')
    doTweenY('item3k', 'item3', 220, 0.5, 'circOut')

    makeLuaSprite('item4', 'luaver/shop/4', 806, 321 - 10)
    setObjectCamera('item4', 'other')
    addLuaSprite('item4')
    doTweenY('item4k', 'item4', 321, 0.5, 'circOut')

    makeLuaSprite('item5', 'luaver/shop/5', 906, 321 - 10)
    setObjectCamera('item5', 'other')
    addLuaSprite('item5')
    doTweenY('item5k', 'item5', 321, 0.5, 'circOut')

    makeLuaSprite('item6', 'luaver/shop/6', 1006, 321 - 10)
    setObjectCamera('item6', 'other')
    addLuaSprite('item6')
    doTweenY('item6k', 'item6', 321, 0.5, 'circOut')

    makeLuaSprite('item7', 'luaver/shop/7', 1106, 321 - 10)
    setObjectCamera('item7', 'other')
    addLuaSprite('item7')
    doTweenY('item7k', 'item7', 321, 0.5, 'circOut')

    makeLuaSprite('item8', 'luaver/shop/8', 806, 417 - 10)
    setObjectCamera('item8', 'other')
    addLuaSprite('item8')
    doTweenY('item8k', 'item8', 417, 0.5, 'circOut')

    makeLuaSprite('item9', 'luaver/shop/9', 906, 417 - 10)
    setObjectCamera('item9', 'other')
    addLuaSprite('item9')
    doTweenY('item9k', 'item9', 417, 0.5, 'circOut')

    doTweenX('selectX', 'select', 806 - 4, 0.5, 'circOut')
    doTweenY('selectY', 'select', 220 - 4, 0.5, 'circOut')

    page = 0
    end
end



function deselect()
    setProperty('buy.alpha', 0.5)
    setProperty('price.alpha', 0.5)
    playSound('MENUSOUNDS/menu_Back', 1)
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
    cancelTimer('afk')
    runTimer('afk', getRandomInt(15, 30))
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

