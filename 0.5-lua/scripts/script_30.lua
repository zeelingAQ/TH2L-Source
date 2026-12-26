local lastY = 680 -- so I can use it to make the credits quit when everything has been shown

function onCreate()
    dialogTable = getSortedCSV('dialogs/credits.csv', getDataFromSave('TH2L', 'language'))
    dialogFont = 'onest.ttf'

    if getDataFromSave('TH2L', 'language') == 'JP' then
        dialogFont = 'onest-jp.ttf'
    end

local credits = {
    {'title', 'direction'},
    {'thwl', dialogTable['d_owner']},
    {'alwk', dialogTable['d_director']},
    
    {'title', 'music'},
    {'rareblin', 'Erazor'},
    {'eden_essence', 'Erazor'},
    {'Maiandraw', 'Darken, Overshadow'},
    {'thwl', 'Darken, '..dialogTable['d_menumusic']},
    {'Math', 'Erazor GF Mix, Darken GF Mix'},
    {'Speedz', 'Overshadow GF Mix'},
    {'alwk', 'Erazor GF Mix, Darken GF Mix'},
    {'Demonstep', 'Erazor GF Mix'},
    {'Speedz', 'Overshadow GF Mix'},
    {'raindow05', 'Gacha BGM'},

    {'title', 'artist'},
    {'thwl', dialogTable['d_sprites']},
    {'Wolkross', dialogTable['d_bg']},
    {'YokuTzen', dialogTable['d_banners']},
    {'Ipe', dialogTable['d_stickers']},

    {'title', 'voice-actors'},
    {'Pipocla', 'Mia Mirrey'},
    {'sk3tchy.', dialogTable['d_narrator']},

    {'title', 'game-coders-lua'},
    {'thwl', dialogTable['d_gameplay']},
    {'Maiandraw', dialogTable['d_system']},
    {"Two Ef", dialogTable['d_fixes']},

    {'title', 'game-coders-haxe'},
    {'bonzer', ''},
    {'mr_chaoss', ''},

    {'title', 'charters'},
    {'thwl', 'Darken BF, Darken GF, Overshadow GF'},
    {'TelmexCedric', 'Erazor BF, Erazor GF, Overshadow BF'},
    {'MrWNS', 'Darken BF'},

    {'title', 'translations'},
    {'alwk', dialogTable['d_english']},
    {'thwl', dialogTable['d_spanish']},
    {'CoraBitz', dialogTable['d_multiple']},
    {'B_Emilyy_', dialogTable['d_br']},
    {"Two Ef", dialogTable['d_it']},

    {'title', 'game-ui'},
    {'thwl', dialogTable['d_design']},
    {'alwk', dialogTable['d_designhelp']},
    {'CoraBitz', dialogTable['d_designhelp']},

    {'title', 'special-tanks'},
    {'Funkin Team', dialogTable['d_oggame']},
    {'Psych Engine Team', dialogTable['d_psych']},
    {'Psych Ward Server', dialogTable['d_luaasis']},
    {'Cosmos', 'Trailer'},
    {'ItsWalker412', dialogTable['d_tonofideas']},
    {'Pew Pew', dialogTable['d_gacha']},
    {'DavidContR', 'Game Tester'},
    {'SicOn_', dialogTable['d_ithelp']},
    {'SpringXy', dialogTable['d_unusedmei']},
    {'cris', dialogTable['d_emotional']},
    {'Cval', dialogTable['d_unusedrelevant']},
    {'ImJesterGMC', dialogTable['d_unusedseiko']},
    {"I'm Soul!", dialogTable['d_unusedtrailer']},
    {"Sprinklez", dialogTable['d_gfchrom']},
    {"Daily FNF Reviewer", dialogTable['d_reviewer']},
    {'title', 'you'}
}

    setProperty('camHUD.alpha', 0)

    createInstance('diff_square', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    loadGraphic('diff_square', 'backdrop-1'); addInstance('diff_square'); setScrollFactor('diff_square', 0, 0)
    setProperty('diff_square.velocity.y', 20); setProperty('diff_square.velocity.x', -20)

    makeLuaSprite('vignette', 'game_interface/vignette', 0, 0); addLuaSprite('vignette', true)
    setObjectCamera('vignette', 'other'); scaleObject('vignette', 4, 4); setScrollFactor('vignette', 0, 0)
    setProperty('vignette.alpha', 0.8); setBlendMode('vignette', 'multiply')

    makeLuaSprite('light', 'light', 0, 0); addLuaSprite('light', true)
    setObjectCamera('light', 'other'); setBlendMode('light', 'add')
    setProperty('light.alpha', 1); setScrollFactor('light', 0, 0)

    -- TEXT
    makeTxt('title', dialogTable['credits'], 50, 590) -- creditos

    makeLuaSprite('line', '', 0, 656); addLuaSprite('line') -- la linea que sale debajo de creditos
    setScrollFactor('line', 0, 1); makeGraphic('line', 506, 5); screenCenter('line', 'x')
    callMethod('line.scale.set', {0, 1}); doTweenX('line', 'line.scale', 1, 2, 'expoOut')

    local gap = 0 --90 for titles, 50 for normal credits

    for i, credit in pairs(credits) do
        local curTxt = (credit[2] ~= '') and credit[1]..' - '..credit[2] or credit[1]

        if credit[1] == 'title' then
            local gap = ((i - 1) == 0) and 0 or 90
            makeTxt('minititle'..i, dialogTable[credit[2]], 36, lastY + gap)
            lastY = lastY + gap
        else
            local gap = 50
            makeTxt('cred'..i, curTxt, 24, lastY + gap)
            lastY = lastY + gap
        end
    end
    setProperty('camFollow.x', 0); setProperty('camFollow.y', 0)
    setProperty('cameraSpeed', 99)
end

function onSongStart()
    playMusic('ost/credits', 0.6)
    cameraFlash('game', '000000', 4)
end

local creditsPlaybackRate = 1
function onUpdate(elapsed)
    if keyboardJustPressed('ESCAPE') or getProperty('camFollow.y') > lastY + screenHeight then loadSong('main-menu') end -- salir al menu

    if keyboardPressed('SPACE') then creditsPlaybackRate = 10
    else creditsPlaybackRate = 1 end

    setProperty('camFollow.x', 0)
    setProperty('camFollow.y', getProperty('camFollow.y') + (elapsed * 32 * creditsPlaybackRate)) -- desplazamiento hacia abajo, cambia el 32 si quieres cambiar la velocidad
end

function makeTxt(tag, text, size, y) -- para crear textos mas rapido
    makeLuaText(tag, text, 1280, 0, y); addLuaText(tag); setProperty(tag .. '.antialiasing', true)
    setObjectCamera(tag, 'game') setTextSize(tag, size); setTextBorder(tag, 0)
    setScrollFactor(tag, 0, 1); setTextFont(tag, dialogFont)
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


function onEndSong() return Function_Stop end
function onPause() return Function_Stop end
function onGameOver() return Function_Stop end
