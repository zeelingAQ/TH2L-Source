gs = .667
alpha = .4

cfg = {
	basic   = {940, 440},
	sec     = {1040, 220},
	special = {840, 280},
	block   = {30, 260},
	switch  = {100, 470},
	pause   = {1177, 40},
	slot1   = {42, 177},
	slot2   = {112, 177},
}

cfg2 = {
	block  = {1060, 300},
	switch = {50, 300},
}

nkeys = {'left', 'down', 'up', 'right'}

mobBtnSongs = {
	'erazor', 'darken', 'overshadow', 'relevant',
	'drained', 'pyroclastic', 'practice'
}

uiSprites = {
	'btn_block', 'btn_special', 'btn_switch',
	'btn_specialBar', 'btn_specialActived', 'btn_specialFX',
}

local function isMobBtnSong(songName)
	if #mobBtnSongs == 0 then return true end
	local song = string.lower(songName or '')
	for i = 1, #mobBtnSongs do
		local fragment = string.lower(mobBtnSongs[i] or '')
		if fragment ~= '' and string.find(song, fragment, 1, true) then
			return true
		end
	end
	return false
end

function onCreatePost()

    setProperty('cpuControlled', true)

	for _, tag in ipairs(uiSprites) do
		setProperty(tag..'.visible', false)
	end

	setProperty('btn_passive.visible', false)
	setProperty('btn_passiveActived.visible', false)
	setProperty('switchTxt.visible', false)

	for name, c in pairs(cfg) do
		makeMobBtn('mob_'..name, c[1], c[2])
		setMobBtn('mob_'..name..'.idleAlpha', 0)
		setMobBtn('mob_'..name..'.pressedAlpha', 0)
	end

	setMobBtn('mob_basic.idleAlpha', alpha)
	setMobBtn('mob_basic.pressedAlpha', alpha * .7)

	setMobBtn('mob_sec.idleAlpha', alpha)
	setMobBtn('mob_sec.pressedAlpha', alpha * .7)

	setMobBtn('mob_block.idleAlpha', alpha)
	setMobBtn('mob_block.pressedAlpha', alpha * .7)

	setMobBtn('mob_switch.idleAlpha', alpha)
	setMobBtn('mob_switch.pressedAlpha', alpha * .7)

	setMobBtn('mob_special.idleAlpha', alpha)
	setMobBtn('mob_special.pressedAlpha', alpha * .7)

	setMobBtn('mob_pause.idleAlpha', 1)
	setMobBtn('mob_pause.pressedAlpha', .7)

	setMobBtnGraphic('mob_basic', 'game_interface/ui/basic')
	setMobBtnGraphic('mob_sec', 'game_interface/ui/sec')
	setMobBtnGraphic('mob_block', 'game_interface/ui/block')
	setMobBtnGraphic('mob_special', 'game_interface/ui/special')
	setMobBtnGraphic('mob_pause', 'game_interface/ui/pause')

	if getVar('fighterSing') then
		setMobBtnGraphic('mob_switch', 'game_interface/ui/switch_')
	else
		setMobBtnGraphic('mob_switch', 'game_interface/ui/switch')
	end

	if getVar('fighterName') == 'mei' then
		setMobBtn('mob_special.visible', false)
	end

	-- reposition note sprites for mobile
	hudPos = {249, 415, 738, 904}

	for i = 1, 4 do
		setProperty('note'..i..'.x', hudPos[i] + 20)
		setProperty('note'..i..'.y', 520)

		noteTweenX('notex'..i, 3 + i, hudPos[i], .3, 'circOut')
		noteTweenX('oppx'..i, i - 1, hudPos[i], .3, 'circOut')

		noteTweenY('notey'..i, 3 + i, 520, .3, 'circOut')
		noteTweenY('oppy'..i, i - 1, 520, .3, 'circOut')
	end

	local songAllowed = isMobBtnSong(loadedSongName)
	for i = 1, #nkeys do
		setMobBtn(nkeys[i]..'.enabled', songAllowed)
		setMobBtn(nkeys[i]..'.visible', songAllowed)
	end

	setProperty('songSpeed', getProperty('songSpeed') * .75)
end

function visibleBtn(val)
	setMobBtn('mob_pause.idleAlpha', val)

	local btns = {'mob_basic', 'mob_sec', 'mob_special', 'mob_block', 'mob_switch'}
	for _, tag in ipairs(btns) do
		setMobBtn(tag..'.idleAlpha', val * alpha)
	end

end


function onUpdate(elapsed)
	local songAllowed = isMobBtnSong(loadedSongName)
	for i = 1, #nkeys do
		if not getVar('fighterSing') then
			noteCondition = (songAllowed and getVar('characterActive') == 'singer' and not getVar('stopGame'))
		else
			noteCondition = (songAllowed and getVar('fighterState') == 'sing' and not getVar('stopGame'))
		end
		setMobBtn(nkeys[i]..'.enabled', noteCondition)
	end


	if getVar('stopGame') then return end

	if not getVar('fighterSing') then
		orderCondition = getData('curOrder') == 'sing' or getData('curOrder') == 'fight'

		if loadedSongName ~= 'arena' then
			condition = getVar('fighterDead') or getVar('singerDead')
		else
			condition = getVar('fighterDead') or getVar('fighter2Dead')
		end

		local hideSwitch = orderCondition or condition
		setMobBtn('mob_switch.visible', not hideSwitch)
	else
		condition = (getVar('fighterState') == 'sing') or getVar('stopGame')
		setMobBtn('mob_switch.visible', not condition)
	end

	for i = 1, 2 do
		if luaSpriteExists('slot'..i) and mobBtnState('mob_slot'..i, 'justPressed') then
			callOnLuas('itemInput', {i})
		end
	end

	-- SWITCH BUTTON
	if mobBtnState('mob_switch', 'justPressed') and getMobBtn('mob_switch.visible') then
		if ded == 0 and not getVar('no_switch') then
			setVar('switchBlocking', true)

			if difficultyName ~= 'COOP' then
				runTimer('unSwitch', 0.15)
			else
				runTimer('unSwitch', 0.3)
			end

			if difficultyName ~= 'COOP' and not getVar('fighterSing') then
				callOnLuas('onSwitch')
				playSound('switch', getSave('sound'), 'switch')
				setSoundPitch('switch', getRandomFloat(0.95, 1.05))
			else
				playSound('scrollMenu', getSave('sound'), 'autoBlock')
				setSoundPitch('autoBlock', getRandomFloat(1.5, 1.6))
			end
		end
	end

	-- BLOCK BUTTON
	if mobBtnState('mob_block', 'justPressed') and getMobBtn('mob_block.visible') then
		callOnLuas('onBlock', {1})
	end

	if mobBtnState('mob_block', 'justReleased') then
		if getProperty(getVar('characterActive')..'.animation.name') == 'block' then
			callOnLuas('onBlock', {0})
		end
	end


	if getVar('characterActive') == 'singer' or not getVar('enableFight') or getVar('fighterState') == 'sing' or
		(getVar('fighterDead') and getVar('fighter2Dead')) or (getVar('fighterStun') or getVar('fighter2Stun')) then
		return
	end

	-- BASIC BUTTON
	if mobBtnState('mob_basic', 'justPressed') and getMobBtn('mob_basic.visible') then
		callOnLuas('onBasicATK')
	end

	-- SEC BUTTON
	if mobBtnState('mob_sec', 'justPressed') and getMobBtn('mob_sec.visible') then
		callOnLuas('onSecATK')
	end

	-- SPECIAL BUTTON
	if mobBtnState('mob_special', 'justPressed') and getMobBtn('mob_special.visible') then
		callOnLuas('onSpecialATK')
	end
end

function onMobileSwitch() -- i dont really know how the fuck to make this shit work
	if getVar('characterActive') == 'singer' then
		setMobBtn('mob_block.x', cfg2.block[1])
		setMobBtn('mob_block.y', cfg2.block[2])

		setMobBtn('mob_switch.x', cfg2.switch[1])
		setMobBtn('mob_switch.y', cfg2.switch[2])

		setMobBtn('mob_sec.visible', false)
		setMobBtn('mob_special.visible', false)
		setMobBtn('mob_basic.visible', false)
	else
		setMobBtn('mob_block.x', cfg.block[1])
		setMobBtn('mob_block.y', cfg.block[2])

		setMobBtn('mob_switch.x', cfg.switch[1])
		setMobBtn('mob_switch.y', cfg.switch[2])

		setMobBtn('mob_sec.visible', true)
		setMobBtn('mob_special.visible', true)
		setMobBtn('mob_basic.visible', true)
	end
end


function setData(var, v)
	setDataFromSave('TH2L', var, v)
end

function getData(var)
	return getDataFromSave('TH2L', var)
end
