function onCountdownStarted() -- note rgb
	for i = 0, getProperty('unspawnNotes.length') - 1 do
	setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)
	end
end


initSaveData('TH2L')

if getDataFromSave('TH2L', 'singer') ~= 'bf' and getDataFromSave('TH2L', 'singer') ~= 'gf' then
	setDataFromSave('TH2L', 'singer', 'bf')
end

local songstarted = false

local singeranims = {'0dir', '1dir', '2dir', '3dir', '0alt', '1alt', '2alt', '3alt', 'hurt', 'block'}

local singer = {
    name = getDataFromSave('TH2L', 'singer'),
    data = {
        xp = 880,
        xp2 = 1220,
        yp = 430,

        notes = 0,
        cooldown = 7,

        alt = false,
    }
}

setVar('singerBlock', 70)

fighter = getDataFromSave('TH2L', 'fighter')

local gameData = {

	mobile = false,
	th2lBot = false,

	playback = 1,

	holdPoints = 0,
	holdNeed = 0.3,
	idleTime = 0,

	xCam = 880,
	yCam = 600,
	busyZoom = false,

	focusE = 660,
	focusB = 880,
	focusP = 1100,

	crushing = false,
	defeat = false,

}

setVar('cameraMode', true)



local effects = {
	pearJuiceIsLove = 0,
	chili = false,
	soda = 1,
	golden = 1,
	mic = 0,
}

setVar('itemShield', 0)
setVar('itemMint', false)

local userPrefs = {
	gamepad = false,
	-- prefs.game
	reducedMove = getDataFromSave('TH2L', 'reducedmove'),
	-- prefs.video
	reducedFX = getDataFromSave('TH2L', 'reducedfx'),
	shaders = getDataFromSave('TH2L', 'shaders'),
	-- prefs.sound
	grunts = getDataFromSave('TH2L', 'grunts'),
	sfxVolume = getDataFromSave('TH2L', 'sound'),
}


local order = getDataFromSave('TH2L', 'curOrder')


local tabTypes = {
  ["blaze-glacial"] = {glacial = 10, blaze = 20},
  ["blaze-haematic"] = {haematic = 30},
  ["glacial-haematic"] = {glacial = 30},
  ["atrox-blaze"] = {blaze = 30, atrox = 10},
  ["atrox-glacial"] = {glacial = 10, atrox = 30},
  ["atrox-haematic"] = {haematic = 20, atrox = 10},
}

local function typesFunctionLol(types)
  local typeA, typeB = types:match("([^%-]+)%-(.+)") -- Highkey copied this, lol.

  if not typeA or not typeB then 
    return 
  end

  local plsWork = (typeA < typeB) and (typeA .. "-" .. typeB) or (typeB .. "-" .. typeA)
  local values = tabTypes[plsWork]

  if values then
    for _, v in pairs(values) do
      gameData.types[_] = v
    end
  end
end


function onCreate()


	-- results info:
	setVar('goodAccu', 1); setVar('totalAccu', 1)
	setVar('maxCombo', 0)
	setVar('misses', 0)

	setVar('totalRP', 0)
	setVar('switchBlocks', 0)
	setVar('itemsUsed', 0)


	setVar('practiceMode', false)

	setVar('cds', 0)

		camS = 1

		if songName == 'PRACTICE' then
			setVar('enemyName', 'dummy')

		elseif songName == 'BF ERAZOR' or songName == 'GF ERAZOR' or songName == 'SINGER ERAZOR' then
			setVar('enemyName', 'young')
		elseif songName == 'BF DARKEN' or songName == 'GF DARKEN' or songName == 'SINGER DARKEN' then
			setVar('enemyName', 'fem'); camS = .8
		elseif songName == 'BF OVERSHADOW' or songName == 'GF OVERSHADOW' or songName == 'SINGER OVERSHADOW' then
			setVar('enemyName', 'male'); camS = .3

		elseif songName == 'BF RELEVANT' or songName == 'GF RELEVANT' then
			setVar('enemyName', 'neva'); camS = 2

		elseif loadedSongName == 'pyroclastic' then
			setVar('enemyName', 'magma')

		elseif songName == 'STAYED' then
			setVar('enemyName', 'teto')
		elseif songName == 'DRAINED' then
			setVar('enemyName', 'teto'); camS = 2

		elseif loadedSongName == 'arena' then
			setVar('enemyName', 'common')
		end

		if difficultyName == 'sing' then
			setVar('soloSinger', true)
		else
			setVar('soloSinger', false)
		end

		if difficultyName == 'COOP' then
			setVar('coopMode', true)
			setVar('coopSwitch', false)
		else
			setVar('coopMode', false)
		end




	currentCam = gameData.focusB

	--

	setVar('cooldownTime', -1)
	setVar('passiveTime', 0); setVar('passive', 0)

	setVar('rank', 1); setVar('rankPoints', 10); setVar('rankDiff', 15)

	setVar('fighterBar', 0)

	setVar('Coins', 0)

	setVar('stopGame', false)
	setVar('allowSinger', true)

	-- arena effects
	setVar('extraDmg', 0)
	setVar('absortion', false)
	setVar('healing', false)
	setVar('enemyPoison', false)
	setVar('switchExtraDmg', false)
	setVar('switchDmg', false)

	setVar('enemyHeal', false)


	if loadedSongName == 'arena' then
		addLuaScript('assets/modpack/scripts/modules/arena-patterns')
		callOnLuas('hitPattern', {1})

		setVar('allowSinger', false); setProperty('boyfriend.stunned', true)
		
		setVar('shards', 0)
		setVar('arenaEnemies', 5)
		setVar('arenaWave', 1)
	end

	setVar('fighterSing', false)

	if songName == 'DRAINED' or songName == 'STAYED' then
		setVar('allowSinger', false)
		setVar('fighterSing', true)
		setVar('fighterState', 'fight')
		fighter = 'miku'

		gameData.focusB = 790
		gameData.focusP = 940
	end

	-- psych things
	setProperty('isCameraOnForcedPos', true)
	setProperty('camZooming', false)
	setProperty('camZoomingMult', 0)

	---------------------------- NOTES KEYBINDS

	if getDataFromSave('TH2L', 'device') == 'keyboard' or getDataFromSave('TH2L', 'device') == nil then
		keys = {getDataFromSave('TH2L', 'key_left-id') or 68, getDataFromSave('TH2L', 'key_down-id') or 70,
		getDataFromSave('TH2L', 'key_up-id') or 74, getDataFromSave('TH2L', 'key_right-id') or 75}
		gmps = {0,0,0,0}
	else
		keys = {0,0,0,0}
		gmps = {getDataFromSave('TH2L', 'gmp_left-id') or 17, getDataFromSave('TH2L', 'gmp_down-id') or 4,
		getDataFromSave('TH2L', 'gmp_up-id') or 5, getDataFromSave('TH2L', 'gmp_right-id') or 18}
	end

	setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_left', {keys[1]}, true)
	setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_down', {keys[2]}, true)
	setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_up', {keys[3]}, true)
	setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_right', {keys[4]}, true)

	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_left', {gmps[1]}, true)
	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_down', {gmps[2]}, true)
	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_up', {gmps[3]}, true)
	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_right', {gmps[4]}, true)


	----------------------------- FIGHTING KEYBINDS

	if difficultyName ~= 'COOP' then
		if getDataFromSave('TH2L', 'device') == 'keyboard' or getDataFromSave('TH2L', 'device') == nil then
			ctrl = {
				device = 'key',

				basic = getDataFromSave('TH2L', 'key_basic') or 'Z',
				sec = getDataFromSave('TH2L', 'key_sec') or 'X',
				special = getDataFromSave('TH2L', 'key_special') or 'C',
				block = getDataFromSave('TH2L', 'key_block') or 'CONTROL',

				switch = getDataFromSave('TH2L', 'key_switch') or 'SPACE',
				pet = getDataFromSave('TH2L', 'key_pet') or 'E',
				item1 = getDataFromSave('TH2L', 'key_item1') or 'ONE',
				item2 = getDataFromSave('TH2L', 'key_item2') or 'TWO',
			}
		else
			ctrl = {
				device = 'gmp',

				basic = getDataFromSave('TH2L', 'gmp_basic') or 'X',
				sec = getDataFromSave('TH2L', 'gmp_sec') or 'RIGHT_SHOULDER',
				special = getDataFromSave('TH2L', 'gmp_special') or 'LEFT_SHOULDER',
				block = getDataFromSave('TH2L', 'gmp_block') or 'B',

				switch = getDataFromSave('TH2L', 'gmp_switch') or 'Y',
				pet = getDataFromSave('TH2L', 'gmp_pet') or 'DPAD_UP',
				item1 = getDataFromSave('TH2L', 'gmp_item1') or 'DPAD_LEFT',
				item2 = getDataFromSave('TH2L', 'gmp_item2') or 'DPAD_RIGHT',
			}
		end
	else
		if getDataFromSave('TH2L', 'device') == 'keyboard' or getDataFromSave('TH2L', 'device') == nil then
			ctrl = {
				device = 'key',

				pet = getDataFromSave('TH2L', 'key_pet') or 'E',
				item1 = getDataFromSave('TH2L', 'key_item1') or 'ONE',
				auto = getDataFromSave('TH2L', 'key_auto') or 'SHIFT',
			}
		else
			ctrl = {
				device = 'gmp',

				pet = getDataFromSave('TH2L', 'gmp_pet') or 'E',
				item1 = getDataFromSave('TH2L', 'gmp_item1') or 'ONE',
				auto = getDataFromSave('TH2L', 'gmp_auto') or 'A',
			}
		end

		if getDataFromSave('TH2L', 'device2') == 'keyboard' or getDataFromSave('TH2L', 'device2') == nil then
			ctrl = {
				device2 = 'key',

				basic = getDataFromSave('TH2L', 'key2_basic') or 'Z',
				sec = getDataFromSave('TH2L', 'key2_sec') or 'X',
				special = getDataFromSave('TH2L', 'key2_special') or 'C',
				block = getDataFromSave('TH2L', 'key2_block') or 'CONTROL',

				switch = getDataFromSave('TH2L', 'key2_switch') or 'SPACE',
				item2 = getDataFromSave('TH2L', 'key2_item2') or 'TWO',
			}
		else
			ctrl = {
				device2 = 'gmp',

				basic = getDataFromSave('TH2L', 'gmp2_basic') or 'RIGHT_SHOULDER',
				sec = getDataFromSave('TH2L', 'gmp2_sec') or 'LEFT_SHOULDER',
				special = getDataFromSave('TH2L', 'gmp2_special') or 'LEFT_TRIGGER',
				block = getDataFromSave('TH2L', 'gmp2_block') or 'B',

				switch = getDataFromSave('TH2L', 'gmp2_switch') or 'Y',
				item2 = getDataFromSave('TH2L', 'gmp2_item2') or 'TWO',
			}
		end
	end
	


	if not getDataFromSave('TH2L', 'reducedfx') then
	    makeLuaSprite('switchblockfx', nil, -20, -20); addLuaSprite('switchblockfx')
	    makeGraphic('switchblockfx', 1300, 800, 'FFFFFF'); setScrollFactor('switchblockfx', 0, 0)
	    setProperty('switchblockfx.alpha', 0); setBlendMode('switchblockfx', 'subtract')
	end

	makeLuaSprite('dark_square'); makeGraphic('dark_square', 2000, 1000, '000000')
	addLuaSprite('dark_square'); setProperty('dark_square.alpha', 0)






	if getDataFromSave('TH2L', singer.name..'skin') == nil then
		setDataFromSave('TH2L', singer.name..'skin', '')
	end

	if getVar('allowSinger') then
		makeAnimatedLuaSprite('singer', 'singer/'..singer.name..getDataFromSave('TH2L', singer.name..'skin'), singer.data.xp2, singer.data.yp)
		addAnimationByPrefix('singer', 'idle', 'idle', 9)
		addAnimationByPrefix('singer', 'miss', 'miss', 14)
		addAnimationByPrefix('singer', 'turn', 'turn', 9)
		addAnimationByPrefix('singer', 'block2', 'block', 12, false)
		for i = 1, #singeranims do -- SINGER ANIMATIONS !!!
			addAnimationByPrefix('singer', singeranims[i], singeranims[i], 9, false)
		end
		setProperty('singer.antialiasing', false); addLuaSprite('singer'); setProperty('boyfriend.stunned', true)
		updateHitbox('singer')

		setVar('singerHP', 15)
		setVar('singerMaxHP', 15)
		setVar('singerHeal', 1)
	else
		setVar('singerDead', true)
	end






	addLuaScript('assets/modpack/souls/'..(fighter or 'seiko'))

	if loadedSongName == 'arena' then -- TWO FIGHTERS !!
		setProperty('loopSong', true)

		if getDataFromSave('TH2L', 'fighter') == 'seiko' then
			addLuaScript('assets/modpack/souls/miku')
		elseif getDataFromSave('TH2L', 'fighter') == 'miku' then
			addLuaScript('assets/modpack/souls/mei')
		elseif getDataFromSave('TH2L', 'fighter') == 'mei' then
			addLuaScript('assets/modpack/souls/seiko')
		end
	end

	addLuaScript('assets/modpack/scripts/modules/enemy')

		
	


	if getDataFromSave('TH2L', 'pet') ~= '' then
		makeAnimatedLuaSprite('pet', 'pets/' .. getDataFromSave('TH2L', 'pet'), 1200, 340 + 260)
		addAnimationByPrefix('pet', 'idle', 'idle', 9, true)
		setProperty('pet.antialiasing', false); addLuaSprite('pet')
		doTweenY('pet_down', 'pet', 340 + 310, 2, 'sineInOut')
	end

	if order == 'fragile' then
		setVar('singerHP', 1); setVar('singerMaxHP', 1)
		setVar('fighterHP', 1); setVar('fighterMaxHP', 1)
	end
	
	setVar('enableFight', false)
	setVar('characterActive', 'fighter')
	setVar('switches', 3)

	setVar('itemSoda', 1)
	setVar('itemChili', 1)

	if songName ~= 'PRACTICE' then
		addLuaScript('assets/modpack/scripts/modules/pause')
	else
		addLuaScript('assets/modpack/scripts/modules/manual')
	end
	addLuaScript('assets/modpack/scripts/modules/dmgIndicator')





	if getDataFromSave('TH2L', 'opponentNotes') then
		for i = 0, getProperty('unspawnNotes.length') - 1 do
	    if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
	      setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteSkins/OPP_assets')
	    end
	  end
	end

	addLuaScript('assets/modpack/scripts/modules/critic')

	if getDataFromSave('TH2L', 'blood') then
		addLuaScript('assets/modpack/scripts/modules/blood')
	end

end


function onCreatePost()
	setPropertyFromClass('backend.Conductor', 'offset', getDataFromSave('TH2L', 'offset') or 0)

	setVar('Order1', getObjectOrder('enemy'))
	setVar('Order2', getObjectOrder('fighter'))

	if loadedSongName ~= 'arena' and not getVar('fighterSing') then
		setVar('Order3', getObjectOrder('singer'))
	elseif loadedSongName == 'arena' then
		setVar('Order3', getObjectOrder('fighter2'))
	end
	
	if loadedSongName == 'arena' then
		setVar('enableFight', true)
	end

	if songName == 'PRACTICE' then setVar('enableFight', true); setProperty('loopSong', true) end

	local hudStuff = {'scoreTxt', 'timeTxt', 'timeBar', 'timeBarBG', 'healthBarOverlay'} -- esconde hud de psych
	for i = 1, 5 do setProperty(hudStuff[i] ..'.visible', false) end
	setProperty('healthBar.alpha', 0); setProperty('iconP1.alpha', 0); setProperty('iconP2.alpha', 0);

	setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', false)

	setProperty('cameraSpeed', 100) -- camara

	if getDataFromSave('TH2L', 'reducedmove') then
		camS = 2
	end

	setVar('camS', camS)


	makeLuaText('playbackAnim', '', 0, 1)

	if loadedSongName == 'arena' or order == 'blind' then
		makeLuaSprite('blindfx', '', -5,-5); addLuaSprite('blindfx', true)
		makeGraphic('blindfx', 1290, 730, 'CCCC99'); setScrollFactor('blindfx',0,0)
		setBlendMode('blindfx', 'subtract')

		if loadedSongName == 'arena' then
			setProperty('blindfx.visible', false)
		end
	end
end




function onSpawnNote(note) -- tamaño de las notas


	local scale = .82

	if getDataFromSave('TH2L', 'mobile') then scale = 1.1 end

	if getPropertyFromGroup('notes', 0, 'isSustainNote') then

		animName = getPropertyFromGroup('notes', 0, 'animation.curAnim.name')

		if not string.find(animName, 'holdend') then
			setPropertyFromGroup('notes', 0, 'scale.y', scrollSpeed*(bpm/50))
			setPropertyFromGroup('notes', 0, 'scale.x', 5.6)

			if getDataFromSave('TH2L', 'mobile') then
				setPropertyFromGroup('notes', 0, 'scale.x', 6.6)
			end

			setPropertyFromGroup('notes', 0, 'antialiasing', false)
		else
			setPropertyFromGroup('notes', 0, 'scale.x', scale-0.015)
			setPropertyFromGroup('notes', 0, 'scale.y', .01)
		end

		setPropertyFromGroup('notes', 0, 'multAlpha', 1)
	else

		setPropertyFromGroup('notes', 0, 'scale.x', scale)
		setPropertyFromGroup('notes', 0, 'scale.y', scale)

		local noteData = getPropertyFromGroup('notes',0,'noteData')
		if getPropertyFromClass('backend.ClientPrefs', 'data.downScroll') and (noteData == 1 or noteData == 2) then 
			--setPropertyFromGroup('notes', 0, 'flipY', true)
			setPropertyFromGroup('notes', 0, 'scale.y', -scale)
		end
	end

	updateHitboxFromGroup('notes', 0)


	if getPropertyFromGroup('notes', 0, 'noteType') == 'Hurt Note' then
		setPropertyFromGroup('notes', 0, 'texture', 'mine')
		setPropertyFromGroup('notes', 0, 'scale.x', scale);
		setPropertyFromGroup('notes', 0, 'scale.y', scale);
	end
end



function onSongStart()
	songstarted = true

	if getVar('fighterSing') then
		setVar('enableFight', true); setProperty('boyfriend.stunned', true)
	end

	if getVar('coopMode') then
		setProperty('cpuControlled', false)
		setProperty('boyfriend.stunned', false)
		setVar('enableFight', true)

		setVar('fighterMaxHP', getVar('fighterMaxHP') + getVar('singerMaxHP'))
		setVar('fighterHP', getVar('fighterMaxHP'))


		setVar('enemyMaxHP', getVar('enemyMaxHP') * 2.2)
		setVar('enemyHP', getVar('enemyMaxHP'))
		setVar('enemyDMG', getVar('enemyDMG') * 3)
	end


	if getVar('soloSinger') then
		onSwitch()
		setVar('fighterDead', true)
		setVar('fighterHP', 0)
		removeLuaSprite('fighter')
	end


	if order == 'weak' then setVar('enemyHP', getVar('enemyHP') / 2.5) end
	if order == 'speedup' then gameData.playback = 1.2; setProperty('playbackAnim.x', gameData.playback) end
	if order == 'entity' then
		addLuaScript('assets/modpack/scripts/entities/bloomSpawn')
		addLuaScript('assets/modpack/scripts/entities/sunSpawn')
	end
	if order == 'rage' then setVar('enemyDMG', getVar('enemyDMG') * 2) end
	if getVar('soloSinger') then setVar('enemyDMG', getVar('enemyDMG') / 2) end

	

	setProperty('camFollow.x', gameData.xCam)
	setProperty('camFollow.y', gameData.yCam)

	setPropertyFromClass('flixel.FlxG', 'sound.music.volume', getDataFromSave('TH2L', 'music'))

	runTimer('switches', .1)

	if order == 'sing' or getVar('soloSinger') then -- solo sing order
		setVar('fighterHP', 0)

	elseif order == 'fight' then -- solo fight order
		setVar('enemyMaxHP', getVar('enemyMaxHP') * 1.75)
		setVar('enemyHP', getVar('enemyMaxHP'))

		setVar('enableFight', true)
		setVar('singerHP', 0)
	end


	if singer.name == 'gf' then
		setVar('enemyDMG', getVar('enemyDMG') * 1.3)
	end
end



function onEvent(n, v1, v2)

	if getVar('stopGame') then return end


	if n == 'alt' then
		if not singer.data.alt then singer.data.alt = true
		else singer.data.alt = false end
	end


	if n == 'camSpeed' then camS = v1 or 1 end

	--

	if n == 'cameraMode' then

		if not getVar('cameraMode') then return end

		if v2 == '' then v2 = 'circOut' end

		if v1 == 'opponent' or v1 == '0' then
			thCamFocus(gameData.focusE, camS, v2)
			currentCam = gameData.focusE
		elseif v1 == 'both' or v1 == '1' then
			thCamFocus(gameData.focusB, camS, v2)
			currentCam = gameData.focusB
		elseif v1 == 'player' or v1 == '2' then
			thCamFocus(gameData.focusP, camS, v2)
			currentCam = gameData.focusP
		end
	end

	--

	if n == 'zoom' then
		thZoom(v1, v2, 'circOut')
	end

	--

	if n == 'fight' then

		if not getVar('fighterSing') then

			if getVar('enableFight') then
				setVar('enableFight', false)
				doTweenAlpha('dark_square', 'dark_square', 0, 1, 'expoOut')
				
				if getVar('characterActive') == 'fighter' then
					if not getVar('singerDead') then
						thCamFocus(currentCam, camS, 'circOut')
						setVar('cameraMode', false)
						playAnim('singer', 'turn', true)

						callMethod('singer.scale.set', {0.9, 1.1})
						startTween('singerscale', 'singer.scale', {x = 1, y = 1}, 0.3, 'expoOut')
					else
						playAnim('fighter', 'idle', true)
					end
				end
			else
				setVar('enableFight', true)
				doTweenAlpha('dark_square', 'dark_square', 0.5, 1, 'expoOut')

				if getVar('characterActive') == 'singer' then
					if not getVar('fighterDead') then
						thCamFocus(currentCam, camS, 'circOut')
						setVar('cameraMode', false)
						playAnim('fighter', 'turn', true)

						if fighter == 'seiko' then playSound('char-hits/seiko-book'..getRandomInt(0,2), 1 * userPrefs.sfxVolume) end

						callMethod('fighter.scale.set', {0.9, 1.1})
						startTween('fighterscale', 'fighter.scale', {x = 1, y = 1}, 0.3, 'expoOut')
					else
						playAnim('singer', 'idle', true)
					end
				end
			end

		else -- fighter sing !

			if getVar('enableFight') then
				onSwitch()
				setVar('enableFight', false)
				doTweenAlpha('dark_square', 'dark_square', 0, 1, 'expoOut')
			else
				onSwitch()
				setVar('enableFight', true)
				doTweenAlpha('dark_square', 'dark_square', 0.5, 1, 'expoOut')
			end

		end

		playAnim('enemy', 'idle', true); 
	end



	--

	if n == 'camBop' and not userPrefs.reducedFX then
		if not gameData.busyZoom then
			setProperty('camGame.zoom', 1.1 + (0.02 * getDataFromSave('TH2L', 'music')))
			doTweenZoom('camGameZ', 'camGame', 1.1, 40 / bpm, 'expoOut')
		end

		if luaSpriteExists('beatShad') then
			setProperty('beatShad.alpha', 0.6 * getDataFromSave('TH2L', 'music'))
			doTweenAlpha('beatShad', 'beatShad', 0, 40 / bpm, 'circOut')
		end
	end

	--

	if n == 'coolBop' and not userPrefs.reducedFX then
		if not gameData.busyZoom then
			setProperty('camGame.zoom', 1.1 + (0.1 * getDataFromSave('TH2L', 'music')))
			doTweenZoom('camGameZ', 'camGame', 1.1, 40 / bpm, 'backOut')
		end

		if luaSpriteExists('beatShad') then
			setProperty('beatShad.alpha', getDataFromSave('TH2L', 'music'))
			doTweenAlpha('beatShad', 'beatShad', 0, 40 / bpm, 'circOut')
		end
	end

end


ranknotes = {
	sick = 0,
	good = 0,
	esick = 0,
	egood = 0,
}

function goodNoteHit(id, direction, noteType, isSustainNote)

	if getVar('stopGame') then return end


	if noteType == 'Hurt Note' then
		callOnLuas('onEnemyATK', {'basic', true})
	end


	-- si termina en la colita
	local animName = getPropertyFromGroup('notes', id, 'animation.curAnim.name')
  if isSustainNote and animName ~= nil and string.find(animName, 'holdend') then
   ranknotes.good = ranknotes.good + 1; ranknotes.sick = ranknotes.sick + 1
  end





	rankPoints(.1, '')


	singer.data.notes = singer.data.notes + 1

	local animName = getPropertyFromGroup('notes', id, 'animation.curAnim.name')

	if (not isSustainNote and singer.data.notes >= singer.data.cooldown)
	or (isSustainNote and animName ~= nil and string.find(animName, 'holdend')) then

		if order == 'sing' and getVar('singerHP') < getVar('singerMaxHP') and getRandomBool(30) then -- SOLO SINGER ORDER

			setVar('singerHP', getVar('singerHP') + (getVar('singerHeal') / 3))
			playSound('heal', getDataFromSave('TH2L', 'sound')); singer.data.notes = 0
			callOnLuas('onUpdateBlood')

			if getVar('singerHP') > getVar('singerMaxHP') then
				setVar('singerHP', getVar('singerMaxHP'))
			end

			callOnLuas('makeIndicator', {'heal', 2})

			if not userPrefs.reducedFX then
				callOnLuas('coloredVignetteFX', {0x8CFFB7, 0.5})
			end
		end

		if not getVar('fighterDead') and getVar('fighterHP') < getVar('fighterMaxHP') and order ~= 'noheal' then

			setVar('fighterHP', getVar('fighterHP') + getVar('singerHeal')) -- curacion
			if getVar('fighterHP') > getVar('fighterMaxHP') then
				setVar('fighterHP', getVar('fighterMaxHP'))
				callOnLuas('makeIndicator', {'heal', 2})
				rankPoints(5, 'healedup', 0xC5FFB2)
			end

			callOnLuas('onUpdateBlood')

			playSound('heal', getDataFromSave('TH2L', 'sound'), 'heal'); singer.data.notes = 0

			if not userPrefs.reducedFX then
				callOnLuas('coloredVignetteFX', {0x8CFFB7, 0.5})
			end
			
		end



		
	end

	------------------------------- FIGHTER SING

	if getVar('fighterSing') then

		cancelTimer('fighterIdle'); runTimer('fighterIdle', 1)

		if not isSustainNote then

			setVar('totalAccu', getVar('totalAccu')+1)
			setVar('Coins', getVar('Coins') + 0.02)

			if getPropertyFromGroup('notes',id,'rating') == 'sick' then
				setVar('goodAccu', getVar('goodAccu')+1)
				rankPoints(.5, ''); setVar('Coins', getVar('Coins') + .4)
				
				if effects.mic == 1 then setVar('enemyHP', getVar('enemyHP') - (4 * effects.mic)) end
				if effects.chili then setVar('enemyHP', getVar('enemyHP') - 7) end

			end

			if getProperty(getVar('characterActive')..'.animation.name') == 'block' then return end

			playAnim('fighter', direction..'dir', true)

		end

		return

	end

	-------------------------------- SINGER

	cancelTimer('singerIdle'); runTimer('singerIdle', 1)

	if not isSustainNote then

		setVar('totalAccu', getVar('totalAccu')+1)
		setVar('Coins', getVar('Coins') + .02)
		ranknotes.good = ranknotes.good + 1

		if ranknotes.good > 100 and ranknotes.egood == 0 then
			rankPoints(10, 'combo', 0xFFFFFF); ranknotes.egood = 1
		elseif ranknotes.good > 500 and ranknotes.egood == 1 then
			rankPoints(25, 'g_combo', 0xAFCFFF); ranknotes.egood = 2
		end




		if getPropertyFromGroup('notes',id,'rating') ~= 'sick' then -- anular combo perfecto
			ranknotes.sick = 0; ranknotes.esick = 0
		end

		if getPropertyFromGroup('notes',id,'rating') == 'sick' then -- combo perfecto
			setVar('goodAccu', getVar('goodAccu')+1)
			ranknotes.sick = ranknotes.sick + 1

			if ranknotes.sick > 50 and ranknotes.esick == 0 then
				rankPoints(25, 'p_combo', 0xFFDCA8); ranknotes.esick = 1
			elseif ranknotes.sick > 150 and ranknotes.esick == 1 then
				rankPoints(40, 'l_combo', 0xFFF95E); ranknotes.esick = 2
			end

			rankPoints(.65, '');
			setVar('Coins', getVar('Coins') + .2)
			
			if effects.mic == 1 then setVar('enemyHP', getVar('enemyHP') - (4 * effects.mic)) end
			if effects.chili then setVar('enemyHP', getVar('enemyHP') - 7) end
		end

		if getVar('enemyName') == 'male' and getProperty('enemy.animation.name') == '3dir' then return end
		if getProperty(getVar('characterActive')..'.animation.name') == 'block' then return end

		if not getVar('fighterSing') then -- singer
			if not singer.data.alt then
				playAnim('singer', direction..'dir', true)
			else playAnim('singer', direction..'alt', true) end



		else -- 
			playAnim('fighter', direction..'dir', true)
		end
	end
	
end



function noteMiss(id, direction, noteType, isSustainNote)

	if getVar('stopGame') or getVar('singerDead') then return end
	if getVar('practiceMode') or loadedSongName == 'practice' then return end

	rankPoints(-1, '')

	if not isSustainNote then 

		setVar('misses', getVar('misses')+1)
		setVar('totalAccu', getVar('totalAccu')+1)
		ranknotes.good = 0; ranknotes.egood = 0
		ranknotes.sick = 0; ranknotes.esick = 0

		if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(.1, 60) end
		rankPoints(-10, '')

		setProperty('overkill.visible', false); cancelTween('overkill1'); cancelTween('overkill2')

		if getRandomBool(50) then playSound('missnote1', getDataFromSave('TH2L', 'sound'), 'missNote') end

		if not getVar('fighterSing') then
			if getVar('characterActive') == 'singer' and getProperty('singer.animation.name') ~= 'block' then
				playAnim('singer', 'miss', true)
			end

			if not getVar('coopMode') then
				setVar('singerHP', getVar('singerHP') - 0.3)
			else
				setVar('fighterHP', getVar('fighterHP') - 1)
			end


		else
			playAnim('fighter', 'miss', true)
			setVar('fighterHP', getVar('fighterHP') - 0.3)
		end

		callOnLuas('onUpdateBlood')

	end

end


function noteMissPress()

	if getVar('practiceMode') then return end
	if getVar('singerDead') then return end
	if songName == 'PRACTICE' then return end

	if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.1, 60) end

	rankPoints(-1, '')
	
	playSound('missnote1', userPrefs.sfxVolume, 'missNote')

	if not getVar('fighterSing') then
		playAnim('singer', 'miss', true)
		if not getVar('coopMode') then
			setVar('singerHP', getVar('singerHP') - .3)
		else
			setVar('fighterHP', getVar('fighterHP') - .3)
		end


	else
		playAnim('fighter', 'miss', true)
		setVar('fighterHP', getVar('fighterHP') - .3)
	end

	callOnLuas('onUpdateBlood')

end




function fighterEvents(elapsed)
	if getVar('stopGame') then return end

	if getVar('cooldownTime') > 0 then -- PLAYER COOLDOWN
		setVar('cooldownTime', getVar('cooldownTime') - elapsed)
	end

	if effects.chili then
		setVar('cooldownTime', 0)
	end
	
	if getVar('characterActive') == 'singer' or not getVar('enableFight') or getVar('fighterState') == 'sing' or
		(getVar('fighterDead') and getVar('fighter2Dead')) or (getVar('fighterStun') or getVar('fighter2Stun')) then
		return
	end



	if (ctrl.device == 'key' or ctrl.device2 == 'key') then

		if not getDataFromSave('TH2L', 'mobile') then

			if keyboardJustPressed(ctrl.basic) or mouseClicked('left') then
				if getVar('disableBasic') then return end
				onBasicATK(); callOnLuas('onBasicATK')
			end

			if keyboardJustPressed(ctrl.sec) or mouseClicked('right') then
				if getVar('disableSec') then return end
				onSecATK(); callOnLuas('onSecATK')
			end

			

			if keyboardJustPressed(ctrl.special) or mouseClicked('middle') then
				if order ~= 'switch' then
					onSpecialATK(0); callOnLuas('onSpecialATK')
				else
					playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
				end
			end

		end

	else -- USING CONTROLLER


		if (difficultyName == 'COOP' and gamepadJustPressed(1, ctrl.basic)) or anyGamepadJustPressed(ctrl.basic) then
			if getVar('disableBasic') then return end
			onBasicATK(); callOnLuas('onBasicATK')
		end

		if (difficultyName == 'COOP' and gamepadJustPressed(1, ctrl.sec)) or anyGamepadJustPressed(ctrl.sec) then
			if getVar('disableSec') then return end
			onSecATK(); callOnLuas('onSecATK')
		end

		

		if (difficultyName == 'COOP' and gamepadJustPressed(1, ctrl.special)) or anyGamepadJustPressed(ctrl.special) then
			if order ~= 'switch' then
				onSpecialATK(0); callOnLuas('onSpecialATK')
			else
				playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
			end
		end

	end

end






function onUpdate(elapsed)
	if getVar('passiveTime') > 0 then -- checa la pasiva
    setVar('passiveTime', getVar('passiveTime') - elapsed)
    setVar('passive', 1)
  end

	if getVar('passiveTime') <= 0 and getVar('passive') == 1 then -- desactiva la pasiva
    setVar('passive', 0)
  end

	if getVar('enemyHP') > getVar('enemyMaxHP') then
		setVar('enemyHP', getVar('enemyMaxHP'))
	end

	if getVar('fighterHP') > getVar('fighterMaxHP') then
		setVar('fighterHP', getVar('fighterMaxHP'))
	end

	if loadedSongName == 'arena' and getVar('fighter2HP') > getVar('fighter2MaxHP') then
		setVar('fighter2HP', getVar('fighter2MaxHP'))
	end

	if luaSpriteExists('singer') and getVar('singerHP') > getVar('singerMaxHP') then
		setVar('singerHP', getVar('singerMaxHP'))
	end

	--if keyboardJustPressed('F11') then setVar('enemyHP', 0) end





	--que putas hace esto porq tienes tantos ranks aaa -Maiandraw
	--ya lo arregle maia tonoto

	if not getVar('stopGame') and getVar('rankPoints') > 15 then
		setVar('rankPoints', getVar('rankPoints') - ((elapsed*1.1) * (getVar('rank')*.5)))
	end



	if not getVar('stopGame') then
	-- fighter events
	fighterEvents(elapsed)

	---------------- COOP

	if difficultyName == 'COOP' then

		if (ctrl.device2 == 'key' and keyboardJustPressed(ctrl.switch)) or (ctrl.device2 == 'gmp' and gamepadJustPressed(1, ctrl.switch)) then
				setVar('switchBlocking', true)
				runTimer('switchBlock', .25)
				playSound('scrollMenu', getDataFromSave('TH2L', 'sound'), 'p1switch')
				setSoundPitch('p1switch', 1.6)
		end

		if (ctrl.device == 'key' and keyboardJustPressed(ctrl.auto)) or (ctrl.device == 'gmp' and gamepadJustPressed(0, ctrl.auto)) then
			playSound('scrollMenu', getDataFromSave('TH2L', 'sound'), 'p2switch')
			setSoundPitch('p2switch', 2)

			setVar('coopSwitch', true)
			runTimer('coopSwitch', .25)
		end


		-- item 1
		if (ctrl.device == 'key' and keyboardJustPressed(ctrl.item1)) or (ctrl.device == 'gmp' and gamepadJustPressed(0, ctrl.item1)) then
			itemInput(1)
		end

		-- item 2
		if (ctrl.device2 == 'key' and keyboardJustPressed(ctrl.item2)) or (ctrl.device2 == 'gmp' and gamepadJustPressed(1, ctrl.item2)) then
			itemInput(2)
		end


	else ------------ NOT COOP

		if (ctrl.device == 'key' and keyboardJustPressed(ctrl.switch)) or (ctrl.device == 'gmp' and anyGamepadJustPressed(ctrl.switch)) then
			if not getVar('fighterSing') then
				onSwitch()
			else
				if getVar('cooldownTime') <= 0 and getVar('enableFight') then
					setVar('cooldownTime', 0.08)
					playSound('scrollMenu', getDataFromSave('TH2L', 'sound'), 'p2switch')
					setSoundPitch('p2switch', 2)
					setVar('switchBlocking', true)
					runTimer('switchBlock', .12)
				end
			end
		end

		-- item 1
		if (ctrl.device == 'key' and keyboardJustPressed(ctrl.item1)) or (ctrl.device == 'gmp' and anyGamepadJustPressed(ctrl.item1)) then
			if songName ~= 'PRACTICE' then
				charNum = 0; if getVar('characterActive') == 'singer' then charNum = 2 end
				itemInput(1 + charNum)
			else
				triggerEvent('basicHit')
			end
		end

		-- item 2
		if (ctrl.device == 'key' and keyboardJustPressed(ctrl.item2)) or (ctrl.device == 'gmp' and anyGamepadJustPressed(ctrl.item2)) then
			if songName ~= 'PRACTICE' then
				charNum = 0; if getVar('characterActive') == 'singer' then charNum = 2 end
				itemInput(2 + charNum)
			else
				triggerEvent('quickHit')
			end
		end

		if (ctrl.device == 'key' and keyboardJustPressed(ctrl.pet)) or (ctrl.device == 'gmp' and anyGamepadJustPressed(ctrl.pet)) then
			if gameData.pet ~= '' and getProperty('pet.visible') and not getVar('stopGame') then -- pet sound
				scaleObject('pet', .8, 1.2, false)
				startTween('pet', 'pet.scale', {x = 1, y = 1}, 0.8, {ease = 'expoOut'})

				playSound('pet/'..getDataFromSave('TH2L', 'pet'), 0.7 * getDataFromSave('TH2L', 'sound'), 'petSound')

				if getDataFromSave('TH2L', 'pet') == 'kanxz' then
					setSoundPitch('petSound', getRandomFloat(.5,3))
				end
			end
		end

	end




	-- pet
	


	if order ~= 'switch' then

		if (difficultyName == 'COOP' and ctrl.device2 == 'key') or (difficultyName ~= 'COOP' and ctrl.device == 'key') then
			if keyboardJustPressed(ctrl.block) then 
				onBlock(); callOnLuas('onBlock')

			elseif keyboardReleased(ctrl.block) then
				if getProperty(getVar('characterActive')..'.animation.name') == 'block' then
					playAnim(getVar('characterActive'), 'idle', true)
				end
			end


		elseif (difficultyName == 'COOP' and ctrl.device2 == 'gmp') or (difficultyName ~= 'COOP' and ctrl.device == 'gmp') then
			if (difficultyName == 'COOP' and gamepadJustPressed(1, ctrl.block)) or anyGamepadJustPressed(ctrl.block) then -- gamepad block
				onBlock(); callOnLuas('onBlock')

			elseif (difficultyName == 'COOP' and gamepadReleased(1, ctrl.block)) or anyGamepadReleased(ctrl.block) then
				if getProperty(getVar('characterActive')..'.animation.name') == 'block' then
					playAnim(getVar('characterActive'), 'idle', true)
				end
			end
		end

	else

		if ctrl.device == 'key' then
			if keyboardJustPressed(ctrl.block) then
				playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
			end
		end

		if ctrl.device == 'gmp' then
			if anyGamepadJustPressed(ctrl.block) then
				playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
			end
		end

	end

	

	end
	








	if getVar('enemyHP') < 1 and not getVar('stopGame') and not getVar('practiceMode') then
		if loadedSongName ~= 'arena' then
			onCrushing()
		else
			arenaCrush()
		end
	end -- crushing

	if getVar('fighterHP') < 1 and not getVar('fighterDead') then -- fighter dead
		if effects.pearJuiceIsLove == 1 then -- revive
			effects.pearJuiceIsLove = 0; callOnLuas('effectVignetteFX', {0xF3FF8A, 0.5})
			setVar('fighterHP', getVar('fighterMaxHP')); playSound('heal', getDataFromSave('TH2L', 'sound'))
			return
		end

		onDead('fighter')

		if getVar('coopMode') then
			onDead('singer')
		end
	end

	if loadedSongName == 'arena' and getVar('fighter2HP') < 1 and not getVar('fighter2Dead') then -- fighter 2 dead
		if effects.pearJuiceIsLove == 1 then -- revive
			effects.pearJuiceIsLove = 0; callOnLuas('effectVignetteFX', {0xF3FF8A, 0.5})
			setVar('fighter2HP', getVar('fighter2MaxHP')); playSound('heal', getDataFromSave('TH2L', 'sound'))
			return
		end

		onDead('fighter2')
	end


	if luaSpriteExists('singer') and getVar('singerHP') < 1 and not getVar('singerDead') then -- singer dead
		if effects.pearJuiceIsLove == 1 then -- revive
			effects.pearJuiceIsLove = 0; callOnLuas('effectVignetteFX', {0xF3FF8A, 0.5})
			setVar('singerHP',singer.data.max); playSound('heal', getDataFromSave('TH2L', 'sound'))
			return
		end

		onDead('singer')
	end
end



function onUpdatePost(elapsed)

	if order == 'blind' and getVar('characterActive') == 'singer' then
  	for i = 0, getProperty("notes.length")-1 do
     local note = 'notes.members['..i..']';
     local distance = getProperty(note..'.distance');

     

     if not getPropertyFromClass('backend.ClientPrefs', 'data.downScroll') then
     	setProperty(note..'.multAlpha', (distance / screenHeight)-.1);
     else
     	setProperty(note..'.multAlpha', -((distance / screenHeight)+.1));
     end
  	end
  end


	if not getDataFromSave('TH2L', 'reducedfx') and order == 'rage' then
		setProperty('camHUD.x', getRandomFloat(-1,1)); setProperty('camHUD.y', getRandomFloat(-1,1))
		setProperty('camHUD.angle', getRandomFloat(-.1,.1))
	end


	if songstarted and getProperty('playbackAnim.x') ~= getProperty('playbackRate') then -- playback when song started
		setProperty('playbackRate', getProperty('playbackAnim.x'))
	end
end




function onTimerCompleted(tag)

	if tag == 'unperfectCancel' then setVar('perfectCancel', false) end








	if tag == 'switches' then
		if getVar('switches') < 3 then
			setVar('switches', getVar('switches') + 1)
		end

		runTimer('switches', 8)
	end

	if tag == 'switchBlock' then
		setVar('switchBlocking', false)
	end

	if tag == 'coopSwitch' then
		setVar('coopSwitch', false)
	end

	if tag == 'poison' then
		setVar('enemyHP', getVar('enemyHP') - (getVar('enemyMaxHP') / 120))
		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x9541FB, 0.2}) end
		playSound('poison', userPrefs.sfxVolume)
	end

	if tag == 'poison2x' then
		setVar('enemyHP', getVar('enemyHP') - (getVar('enemyMaxHP') / 80))
		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x9541FB, 0.2}) end
		playSound('poison', userPrefs.sfxVolume)
	end

	if tag == 'arenaPoison' and not getVar('stopArena') then
		setVar('enemyHP', getVar('enemyHP') - (getVar('enemyMaxHP') / 120))
		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x9541FB, 0.2}) end
		playSound('poison', userPrefs.sfxVolume)
	end

	if tag == 'remove_mint' then
		setVar('itemMint', false)
	end

	if tag == 'remove_soda' then
		effects.soda = 1
	end

	if tag == 'remove_chili' then
		effects.chili = false

		gameData.playback = 1
		doTweenX('playbackAnim', 'playbackAnim', gameData.playback, 2, 'circIn') -- speedup
		setProperty('songSpeed', getProperty('songSpeed') - 0.7)
	end


	if tag == 'ice' and not gameData.crushing then
		setVar('fighterHP', getVar('fighterHP') + 4)
		setVar('singerHP', getVar('singerHP') + 4)
		callOnLuas('onUpdateBlood')

		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x8CFFB7, 0.5}) end

		if getVar('fighterHP') > getVar('fighterMaxHP') then setVar('fighterHP', getVar('fighterMaxHP')) end
		if getVar('singerHP') > getVar('singerMaxHP') then setVar('singerHP', getVar('singerMaxHP')) end
	end


	if tag == 'singer-dead' then

		-- bg elements
		if luaSpriteExists('fog') then
			setProperty('fog.visible', true)
		end
		--

		setProperty('camHUD.visible', true)
		setVar('stopGame', false)

		if not getVar('fighterDead') then onSwitch() end

		setProperty('playbackAnim.x', gameData.playback)
		playSound('defeat', userPrefs.sfxVolume)

		if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.8, 500) end

		makeAnimatedLuaSprite('singer_ghost', 'death/'..singer.name, getProperty('singer.x') + 200, 500)
		addAnimationByPrefix('singer_ghost', 'anim', singer.name .. ' idle', 7, true)
		addLuaSprite('singer_ghost', true); setProperty('singer_ghost.antialiasing', false)
		doTweenY('singer_ghost', 'singer_ghost', -200, 7)

		thCamFocus(currentCam, 2, 'quartInOut')
		removeLuaSprite('singer'); removeLuaSprite('deadScreen'); removeLuaSprite('deadFX')

		if not userPrefs.reducedFX then end

		if getVar('fighterDead') then
			gameData.defeat = true cancelTween('camHUD'); doTweenAlpha('hudalpha', 'camHUD', 0, 1)
			doTweenX('defeatpb', 'playbackAnim', 0.1, 1, 'circIn'); thZoom(1.7, 1, 'circIn')
		else
			soundFadeOut('Ambient', 0.1, 0.3)
			thZoom(1.1, 1, 'quartInOut')
		end
	end

	if tag == 'fighter-dead' then
		-- bg elements
		if luaSpriteExists('fog') then
			setProperty('fog.visible', true)
		end
		--

		setProperty('camHUD.visible', true)
		setVar('stopGame', false)

		if loadedSongName == 'arena' then
			if not getVar('fighter2Dead') then onSwitch() end -- fighter 2
		else 
			if not getVar('singerDead') then onSwitch() end
		end

		setProperty('playbackAnim.x', gameData.playback)
		removeLuaSprite('fighter'); removeLuaSprite('deadScreen'); removeLuaSprite('deadFX')
		playSound('defeat', userPrefs.sfxVolume)

		if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.8, 500) end

		makeAnimatedLuaSprite('fighter_ghost', 'death/'..getVar('fighterName'), 1060, 500)
		addAnimationByPrefix('fighter_ghost', 'anim', getVar('fighterName') .. ' idle', 7, true)
		addLuaSprite('fighter_ghost', true); setProperty('fighter_ghost.antialiasing', false)
		doTweenY('fighter_ghost', 'fighter_ghost', -200, 7)

		thCamFocus(currentCam, 2, 'quartInOut')

		if loadedSongName ~= 'arena' then
			if getVar('singerDead') then
				gameData.defeat = true cancelTween('camHUD'); doTweenAlpha('hudalpha', 'camHUD', 0, 1)
				doTweenX('defeatpb', 'playbackAnim', 0.1, 1, 'circIn'); thZoom(1.7, 1, 'circIn')
			else
				soundFadeOut('Ambient', 1, 0.3)
				thZoom(1.1, 1, 'quartInOut')
			end
		else
			if getVar('fighter2Dead') then
				gameData.defeat = true cancelTween('camHUD'); doTweenAlpha('hudalpha', 'camHUD', 0, 1)
				doTweenX('defeatpb', 'playbackAnim', 0.1, 1, 'circIn'); thZoom(1.7, 1, 'circIn')
			else
				soundFadeOut('Ambient', 0.1, 0.3)
				thZoom(1.1, 1, 'quartInOut')
			end
		end
	end


	if tag == 'fighter2-dead' then
		-- bg elements
		if luaSpriteExists('fog') then
			setProperty('fog.visible', true)
		end
		--

		setProperty('camHUD.visible', true)
		setVar('stopGame', false)

		if not getVar('fighterDead') then onSwitch() end

		setProperty('playbackAnim.x', gameData.playback)
		removeLuaSprite('fighter2'); removeLuaSprite('deadScreen'); removeLuaSprite('deadFX')
		playSound('defeat', userPrefs.sfxVolume)

		if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.8, 500) end

		thCamFocus(currentCam, 2, 'quartInOut')
		makeAnimatedLuaSprite('fighter2_ghost', 'death/'..getVar('fighter2Name'), 1060, 500)
		addAnimationByPrefix('fighter2_ghost', 'anim', getVar('fighter2Name')..' idle', 7, true)
		addLuaSprite('fighter2_ghost', true); setProperty('fighter2_ghost.antialiasing', false)
		doTweenY('fighter2_ghost', 'fighter2_ghost', -200, 7)

		if getVar('fighterDead') then
			gameData.defeat = true cancelTween('camHUD'); doTweenAlpha('hudalpha', 'camHUD', 0, 1)
			doTweenX('defeatpb', 'playbackAnim', 0.1, 1, 'circIn'); thZoom(1.7, 1, 'circIn')
		else
			soundFadeOut('Ambient', 0.1, 0.3)
			thZoom(1.1, 1, 'quartInOut')
		end
	end

	if tag == 'unperfectBlock' then setVar('perfectBlocking', false) end

	if tag == 'unstun-fighter' then setVar('fighterStun', false) end
	if tag == 'unstun-fighter2' then setVar('fighter2Stun', false) end

	if tag == 'singerIdle' then
			playAnim('singer', 'idle', true)
	end

	if tag == 'fighterIdle' then
		playAnim('fighter', 'idle', true)
	end







	if tag == 'exitsong' then
		setPropertyFromClass('backend.Difficulty', 'list', {'Normal'})
		loadSong('main-menu', 0)
	end


end






function onTweenCompleted(tag)

	if tag == 'shield_down' then doTweenY('shield_up', 'shield', 480, 2, 'sineInOut') end
	if tag == 'shield_up' then doTweenY('shield_down', 'shield', 530, 2, 'sineInOut') end


	if tag == 'pet_down' then doTweenY('pet_up', 'pet', 340 + 260, 2, 'sineInOut') end
	if tag == 'pet_up' then doTweenY('pet_down', 'pet', 340 + 310, 2, 'sineInOut') end


	if tag == 'thZoom' then
		gameData.busyZoom = false
	end



	if tag == 'playback' then -- crushing animation
		removeLuaSprite('crushRed'); removeLuaSprite('crushRed2')

		thZoom(1.1, 1, 'expoOut')
		playSound('end_crushing', getDataFromSave('TH2L', 'sound'), 'crushing')
		if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(2, 900) end

		addLuaScript('assets/modpack/scripts/thwl/thwl-end')

		if getDataFromSave('TH2L', 'curOrder') == '' then
			callOnLuas('endingType', {'crushing'})
		else
			callOnLuas('endingType', {'completed'})
		end
	end


	if tag == 'defeatpb' then
		thZoom(1.1, 2, 'expoOut')

		addLuaScript('assets/modpack/scripts/thwl/thwl-end')
		callOnLuas('endingType', {'defeat'})
	end
end










function onSwitch()

	if getVar('disableSwitch') == true then return end

	setVar('cooldownTime', 0.08)

	if loadedSongName == 'arena' then -- ERAZOR BATTLEGROUND
		if getVar('characterActive') == 'fighter' then
			if getVar('fighter2Dead') then return end
			setVar('characterActive', 'fighter2')
		else
			if getVar('fighterDead') then return end
			setVar('characterActive', 'fighter')
		end

		setVar('switchBlocking', true)
		runTimer('switchBlock', .1)
		callOnLuas('onSwitch'); playSound('switch', .5 * getDataFromSave('TH2L', 'sound'))
		return
	end


	-- FIGHTER SING

	if getVar('fighterSing') then

		if getVar('fighterState') == 'sing' then
			setVar('fighterState', 'fight')
			setProperty('boyfriend.stunned', true)

		else
			setVar('fighterState', 'sing')
			setProperty('boyfriend.stunned', false)
		end

		callOnLuas('onSwitch')

		return

	end



	-- VANILLA

	if getVar('characterActive') == 'fighter' then -- fighter to singer

		if songName == 'PRACTICE' then triggerEvent('cameraMode', '2', 'expoOut') end

		if not getVar('fighterSing') then

			if getVar('singerDead') then return end -- SINGER DEAD

			doTweenX('singer', 'singer', singer.data.xp, 1, 'expoOut')
			setVar('characterActive', 'singer')
			setProperty('boyfriend.stunned', false)

			if not getVar('cameraMode') then
				thCamFocus(currentCam, camS, 'circOut')
				setVar('cameraMode', true)
			end
		end

	else -- singer to fighter
		if songName == 'PRACTICE' then triggerEvent('cameraMode', '1', 'expoOut') end

		if not getVar('fighterSing') then

			if getVar('fighterDead') then return end -- FIGHTER DEAD

			doTweenX('singer', 'singer', singer.data.xp2, 1, 'expoOut')
			setProperty('boyfriend.stunned', true)
			setVar('characterActive', 'fighter')
			playAnim('fighter', 'idle', true)

			if not getVar('cameraMode') then
				thCamFocus(currentCam, camS, 'circOut')
				setVar('cameraMode', true)
			end

		else -- fighter-sing
			setVar('fighterState', 'fight')
			setProperty('boyfriend.stunned', true)
		end
	end

	setVar('switchBlocking', true)
	runTimer('switchBlock', .12)

	if not getVar('singerDead') and not getVar('fighterSing') then playAnim('singer', 'idle', true) end

	playSound('switch', .3 * getDataFromSave('TH2L', 'sound'), 'switch')

	callOnLuas('onSwitch')

end





function onBlock()

	if not getVar('disablePBlock') then
		setVar('perfectBlocking', true)
		runTimer('unperfectBlock', 0.1)
	end


	if getVar('characterActive') == 'singer' then
		if getProperty('singer.animation.name') ~= 'block' then
			playAnim('singer', 'block', true)
		end
	end
end

function switchBlock()

	if loadedSongName ~= 'arena' and not getVar('coopMode') and not getVar('fighterSing') then onSwitch() end
	
	if getVar('switchExtraDmg') == true then
		setVar('extraDmg', getVar('extraDmg') + 0.5)
	end

	if getVar('switchDmg') then
		setVar('enemyHP', getVar('enemyHP') - 25)
	end

	if not getDataFromSave('TH2L', 'reducedmove') then
		setProperty('camGame.zoom', 1.65); thZoom(1.1,1,'circOut') -- camara
		setProperty('camFollow.x', gameData.focusP); thCamFocus(gameData.focusB, camS, 'circOut')
	end

	if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.6, 500) end -- vibracion

	setVar('passiveTime', 1); setVar('passive', 1) -- pasiva

	setVar('fighterBar', 10) -- especial

	if order ~= 'switch' and songName ~= 'PRACTICE' then
		setVar('switches', getVar('switches') - 1)
	end

	callOnLuas('animInfo', {'switchBlock'}) -- animacion de ui

	setVar('switchBlocks', getVar('switchBlocks')+1)
	rankPoints(10, 'switchblock')

	-- efectos
	if getVar('coopMode') then
		playSound('crowd2', 0.6 * getDataFromSave('TH2L', 'sound'), 'crowd')
    setSoundPitch('crowd', getRandomFloat(.8,1.2))

    dmgVal = 30 + getVar('extraDmg')
    setVar('enemyHP', getVar('enemyHP') - dmgVal)
    callOnLuas('makeIndicator', {dmgVal, 1})

    if not getVar('fighterDead') and getVar('fighterHP') < getVar('fighterMaxHP') then

			setVar('fighterHP', getVar('fighterHP') + 6) -- curacion
			if getVar('fighterHP') > getVar('fighterMaxHP') then
				setVar('fighterHP', getVar('fighterMaxHP'))
				callOnLuas('makeIndicator', {'heal', 2})
			end
			callOnLuas('onUpdateBlood')

			playSound('heal', getDataFromSave('TH2L', 'sound'), 'heal')

			if not userPrefs.reducedFX then
				callOnLuas('coloredVignetteFX', {0x8CFFB7, 0.5});
			end
			
		end
	end

	playSound('switchblock', 0.7 * userPrefs.sfxVolume, 'switchblock')
	setSoundPitch('switchblock', getRandomFloat(0.95, 1.05))

	if not userPrefs.reducedFX then
		callOnLuas('flashFX')
		callOnLuas('coloredVignetteFX', {0x9FE9FF, 1})

		setProperty('switchblockfx.color', 0xDD5500)
		setProperty('switchblockfx.alpha', 1)
		doTweenAlpha('switchblockfx', 'switchblockfx', 0, 0.6)
	end

	callOnLuas('makeIndicator', {'switch', 2})

	playAnim(getVar('characterActive'), 'block2', true)

	callOnLuas('camShake', {30})
	

end

function onBasicATK()

	rankPoints(.5, '')

	if effects.chili then 
		setVar('itemChili', 2.2)
	else
		setVar('itemChili', 1)
	end

end


function onSecATK()

	if effects.chili then 
		setVar('itemChili', 2.2)
	else
		setVar('itemChili', 1)
	end

end


function onSpecialATK(type)

	if order == 'switch' then return end

	if effects.chili then 
		setVar('itemChili', 2.2)
	else
		setVar('itemChili', 1)
	end

end


function itemInput(num) 
	if getVar('coopMode') then return end
	if getVar('practiceMode') then return end
	if loadedSongName == 'arena' then return end

	onItemUsed(getDataFromSave('TH2L', 'slot' .. num), num);
	callOnLuas('onItemUsed', {num})
end

function onItemUsed(itemName, num)
	-- healing
	if itemName == 'cookie' then
		setDataFromSave('TH2L', 'slot' .. num, 'empty')
		setVar(getVar('characterActive')..'HP', getVar(getVar('characterActive')..'HP') + 6)
		callOnLuas('onUpdateBlood')

		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x8CFFB7, 0.5}) end
		playSound('eat', userPrefs.sfxVolume)

		setProperty('overkill.visible', false)
		setVar('itemsUsed', getVar('itemsUsed') + 1)
	end

	if itemName == 'cake' then
		setDataFromSave('TH2L', 'slot' .. num, 'empty')
		if getVar('characterActive') == 'fighter' then
			setVar('fighterHP', getVar('fighterMaxHP'))
		else setVar('singerHP', getVar('singerMaxHP')) end
		callOnLuas('onUpdateBlood')

		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x8CFFB7, 0.5}) end
		playSound('eat', userPrefs.sfxVolume)

		setProperty('overkill.visible', false)
		setVar('itemsUsed', getVar('itemsUsed') + 1)
	end

	if itemName == 'ice' then
		setDataFromSave('TH2L', 'slot' .. num, 'empty')
		runTimer('ice', 1, 7)
		playSound('eat', userPrefs.sfxVolume)

		setProperty('overkill.visible', false)
		setVar('itemsUsed', getVar('itemsUsed') + 1)
	end

		if getVar('fighterHP') > getVar('fighterMaxHP') then setVar('fighterHP', getVar('fighterMaxHP')) end

		if loadedSongName ~= 'arena' then

			if getVar('singerHP') > getVar('singerMaxHP') then setVar('singerHP', getVar('singerMaxHP')) end

		else

			if getVar('fighter2HP') > getVar('fighter2MaxHP') then setVar('fighter2HP', getVar('fighter2MaxHP')) end

		end

	-- effects

	if itemName == 'juice' then
		if effects.pearJuiceIsLove == 0 then
			setDataFromSave('TH2L', 'slot' .. num, 'empty')
			effects.pearJuiceIsLove = 1
			if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0xF3FF8A, 0.5}) end
			playSound('drink', userPrefs.sfxVolume)
			setProperty('overkill.visible', false)
		else
			playSound('ui/locked', userPrefs.sfxVolume)
		end

		setProperty('overkill.visible', false)
		setVar('itemsUsed', getVar('itemsUsed') + 1)
	end

	if itemName == 'energy' then -- sodalite pa cuando relevant gf bro
		setDataFromSave('TH2L', 'slot' .. num, 'empty')
		effects.soda = effects.soda + 0.5
		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x7BF6FF, 15}) end
		playSound('drink', userPrefs.sfxVolume)
		runTimer('remove_soda', 15)

		setProperty('overkill.visible', false)
		setVar('itemsUsed', getVar('itemsUsed') + 1)
	end

	if itemName == 'shield' then
		if getVar('itemShield') == 0 then
			setDataFromSave('TH2L', 'slot' .. num, 'empty')
			setVar('itemShield', 5)
			playSound('shield', userPrefs.sfxVolume)

			makeLuaSprite('shield', 'shield', 830, 500); addLuaSprite('shield', true)
			setProperty('shield.antialiasing', false); setBlendMode('shield', 'add')
			callMethod('shield.scale.set', {0, 2})
			startTween('shield', 'shield.scale', {x = 1, y = 1}, 0.5, {ease = 'elasticOut'})
			doTweenY('shield_up', 'shield', 500, 0.1)

			setProperty('overkill.visible', false)
			setVar('itemsUsed', getVar('itemsUsed') + 1)
		else
			playSound('ui/locked', userPrefs.sfxVolume)
		end
	end

	-- offensive

	if itemName == 'mint' then
		if not getVar('itemMint') then
			setDataFromSave('TH2L', 'slot' .. num, 'empty')
			setVar('itemMint', true); runTimer('remove_mint', 15)
			if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0xC8E9E5, 15}) end
			playSound('mint', userPrefs.sfxVolume)

			setProperty('overkill.visible', false)
			setVar('itemsUsed', getVar('itemsUsed') + 1)
		else
			playSound('ui/locked', userPrefs.sfxVolume)
		end
	end

	if itemName == 'chili' then
		if gameData.playback == 1 and order ~= 'speedup' then
			setDataFromSave('TH2L', 'slot' .. num, 'empty')
			gameData.playback = 1.2
			doTweenX('playbackAnim', 'playbackAnim', gameData.playback, 3, 'circIn') -- speedup
			setProperty('songSpeed', getProperty('songSpeed') + 1)
			runTimer('remove_chili', 15)

			effects.chili = true; 
			if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0xFF6032, 15}) end
			playSound('eat', userPrefs.sfxVolume)

			setProperty('overkill.visible', false)
			setVar('itemsUsed', getVar('itemsUsed') + 1)
		else
			playSound('ui/locked', userPrefs.sfxVolume)
		end
	end

	if itemName == 'poison' then
		setDataFromSave('TH2L', 'slot' .. num, 'empty')
		runTimer('poison', 1, 7); setVar('enemyHP', getVar('enemyHP') - 20)
		if not userPrefs.reducedFX then callOnLuas('effectVignetteFX', {0x9541FB, 0.2}) end
		playSound('poison', userPrefs.sfxVolume)

		setProperty('overkill.visible', false)
		setVar('itemsUsed', getVar('itemsUsed') + 1)
	end

	if itemName == 'mic' then
		if effects.mic < 1 then
			setDataFromSave('TH2L', 'slot' .. num, 'empty')
			effects.mic = 1
			playSound('mic', userPrefs.sfxVolume)

			setProperty('overkill.visible', false)
			setVar('itemsUsed', getVar('itemsUsed') + 1)
		else
			playSound('ui/locked', userPrefs.sfxVolume)
		end
	end
		
		
end


function rankPoints(points, name, color)

	if songName == 'PRACTICE' then return end

	setVar('totalRP', getVar('totalRP') + points)

	setVar('rankPoints', getVar('rankPoints') + points)
	callOnLuas('rankPoints', {points, name, color})

	if getVar('rankPoints') < 0 then setVar('rankPoints', 0) end

	if getVar('rank') < 7 then -- si no es C+
		if getVar('rankPoints') >= (getVar('rank')+1)*getVar('rankDiff') then
			setVar('rank', getVar('rank')+1)

		elseif getVar('rank') > 1 and getVar('rankPoints') < getVar('rank')*getVar('rankDiff') then
			setVar('rank', getVar('rank')-1)
		end
	end

end





function thZoom(zoom, time, tween)
	gameData.busyZoom = true
	cancelTween('camGameZ')
	doTweenZoom('thZoom','camGame', zoom, time, tween)
end




function thCamFocus(x, speed, ease)

	if getDataFromSave('TH2L', 'reducedmove') then ease = 'sineInOut' end

	cancelTween('camFollowX')

	if speed == .01 then
		setProperty('camFollow.x', x)
	else
		doTweenX('camFollowX', 'camFollow', x, speed, ease)
	end
end



function onCrushing() -- CRUSH

	if getVar('practiceMode') then return end
	if songName == 'PRACTICE' then return end

	setVar('stopGame', true)

	soundFadeOut('Ambient', 1, 0)
	setVar('cameraMode', false)
	gameData.crushing = true

	thCamFocus(gameData.focusE, 1, 'circIn'); thZoom(1.6, 1, 'circIn')

	cancelTween('camHUD'); doTweenAlpha('hudalpha', 'camHUD', 0, 1)

	makeLuaSprite('crushRed'); makeGraphic('crushRed', 1280, 720, '6666FF'); addLuaSprite('crushRed', true)
	setScrollFactor('crushRed', 0, 0); setBlendMode('crushRed', 'subtract')
	setProperty('crushRed.alpha', 0); doTweenAlpha('cred', 'crushRed', 1, 1)

	makeLuaSprite('crushRed2'); makeGraphic('crushRed2', 1280, 720, 'FF4444'); addLuaSprite('crushRed2', true)
	setScrollFactor('crushRed2', 0, 0); setBlendMode('crushRed2', 'add')
	setProperty('crushRed2.alpha', 0); doTweenAlpha('cred2', 'crushRed2', 1, 1)

	if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(3, 120) end
	doTweenX('playback', 'playbackAnim', 0.1, 1, 'circIn')
	playAnim('enemy', 'hurt', true)
end


function arenaCrush()

	if getVar('arenaEnemies') ~= 6 and getVar('arenaEnemies') ~= 0 then
		setVar('cds', getVar('cds') + (getVar('enemyMaxHP') - getVar('enemyHP')))
	end

	setVar('arenaEnemies', getVar('arenaEnemies') - 1)
	callOnLuas('arenaCrush')
	
	if getVar('healing') then
		setVar('fighterHP', getVar('fighterHP') + 4)
		setVar('fighter2HP', getVar('fighter2HP') + 4)
		callOnLuas('onUpdateBlood')
	end



	playSound('defeat', getDataFromSave('TH2L', 'sound') * 0.7)
	callOnLuas('flashFX')

	setProperty('camGame.zoom', 1.3); thZoom(1.1,0.75,'expoOut')
	thCamFocus(gameData.focusB, 2, 'circOut')

	setVar('enemyHP', getVar('enemyMaxHP'))
end






function onEndSong() -- DRAW

	-- VANILLA

	addLuaScript('assets/modpack/scripts/thwl/thwl-end')

	if getDataFromSave('TH2L', 'curOrder') == '' then
		callOnLuas('endingType', {'draw'})
	else
		callOnLuas('endingType', {'completed'})
	end

	return Function_Stop
end


function onDead(char)

	if songName == 'PRACTICE' then return end
	soundFadeOut('Ambient', 0.1, 0)

	setVar('stopGame', true)

	rankPoints(-100, '')

	if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.2, 500) end

	setVar(char..'Dead', true); setVar(char..'HP', 0)

	playAnim(char, 'hurt', true)

	setProperty('playbackAnim.x', 0.1); playSound('death', 0.7 * userPrefs.sfxVolume)

	makeLuaSprite('deadScreen', ''); addLuaSprite('deadScreen', true);
	makeGraphic('deadScreen', 1280, 720, '301010'); setScrollFactor('deadScreen', 0, 0)

	setObjectOrder(char, getObjectOrder('deadScreen') + 1)

	makeLuaSprite('deadFX', 'game_interface/colored_vignette'); addLuaSprite('deadFX', true)
	setScrollFactor('deadFX', 0, 0); scaleObject('deadFX', 4, 4)
	setProperty('deadFX.color', 0x000000);

	thZoom(1.3, 1, 'circOut')
	thCamFocus(gameData.focusP, 0.3, 'expoOut')
	setProperty('camHUD.visible', false)

	-- bg elements
	if luaSpriteExists('fog') then
		setProperty('fog.visible', false)
	end
	--

	runTimer(char..'-dead', 1)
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