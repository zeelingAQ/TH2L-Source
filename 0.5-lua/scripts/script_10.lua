gs = .667

function onCreatePost()

	alpha = .4

	makeSprite('btn_pause', 'pause', 1177, 40, gs, 1)
	
	setObjectCamera('btn_passive', 'other'); setObjectCamera('active_passive', 'other')

	basic = {940, 440, 3, alpha}
	makeSprite('btn_basic', 'basic', basic[1], basic[2], basic[3]*gs, basic[4])

	sec = {1040, 220, 2.3, alpha}
	makeSprite('btn_sec', 'sec', sec[1], sec[2], sec[3]*gs, sec[4])


	special = {840, 280}
	setVar('special_scale', 2.1*gs)
	setVar('special_alpha', alpha)

	editSprite('btn_special', special[1], special[2], getVar('special_scale'), getVar('special_alpha'))
	editSprite('active_special', special[1], special[2], getVar('special_scale'), getVar('special_alpha'))
	editSprite('special_bar', special[1], special[2], getVar('special_scale'), getVar('special_alpha'))

	for i = 1,2 do
		editSprite('sa_'..i, special[1] - (7.65*getVar('special_scale')), special[2] - (7.6*getVar('special_scale')), getVar('special_scale'), getVar('special_alpha'))
	end

	if getVar('fighterName') == 'mei' or getVar('fighter2Name') == 'mei' then
		local meibtntags = {'btn_mei1', 'btn_mei2', 'btn_mei3', 'ico_mei2u', 'ico_mei3u', 'ico_mei2', 'ico_mei3'}
		for m = 1, 3 do
			editSprite('btn_mei'..m, special[1], special[2], getVar('special_scale'), getVar('special_alpha'))
		end

		editSprite('ico_mei2', special[1]+(getVar('special_scale')*48), special[2]+(getVar('special_scale')*90), getVar('special_scale'), getVar('special_alpha'))
		editSprite('ico_mei3', special[1]+(getVar('special_scale')*70), special[2]+(getVar('special_scale')*90), getVar('special_scale'), getVar('special_alpha'))
	end


	block = {30, 260, 2.4, alpha}
	block2 = {1060, 300, 2, alpha}
	--
	editSprite('btn_block', block[1], block[2], block[3]*gs, block[4])

	switch = {100, 470, 2.4, alpha}
	switch2 = {50, 300, 2, alpha}
	--
	editSprite('btn_switch', switch[1], switch[2], switch[3]*gs, switch[4])
	editSprite('bg_nums', switch[1] + (51*switch[3]), switch[2] + (51*switch[3]), switch[3]*gs, switch[4])
	editSprite('txt_nums', switch[1] + (55*switch[3]), switch[2] + (51*switch[3]), switch[3]*gs*1.2, switch[4])
	editSprite('anim_switch', switch[1] - (20*getVar('special_scale')), switch[2] - (20*getVar('special_scale')), switch[3]*gs, switch[4])

	-- hide controls

	for i = 1, 4 do
		setProperty('tbg_note'..i..'.visible', false); setProperty('txt_note'..i..'.visible', false)
	end

	setProperty('tbg_block.visible', false); setProperty('txt_block.visible', false)
	setProperty('tbg_special.visible', false); setProperty('txt_special.visible', false)
	setProperty('tbg_switch.visible', false); setProperty('txt_switch.visible', false)

	setVar('btn_note_scale', .92)
	hudPos = {249, 415, 738, 904}
	for i = 1, 4 do

		scaleObject('anim_note'..i, 1.36, 1.36, true)
		setProperty('anim_note'..i..'.x', hudPos[i] - 27)
		setProperty('anim_note'..i..'.y', 520 - 25)

		setVar('btn_note_pos'..i, hudPos[i])
		cancelTween('btn_note'..i)
		scaleObject('btn_note'..i, .92, .92)
		setProperty('btn_note'..i..'.x', hudPos[i])

		cancelTween('notex'..i); cancelTween('oppx'..i)
		noteTweenX('notex'..i, 3 + i, hudPos[i], .3, 'circOut')
		noteTweenX('oppx'..i, i-1, hudPos[i], .3, 'circOut')

		noteTweenY('notey'..i, 3 + i, 520, .3, 'circOut')
		noteTweenY('oppy'..i, i-1, 520, .3, 'circOut')
	end

	setProperty('songSpeed', getProperty('songSpeed')*.75)

end



------------------------------------------------------------

function visibleBtn(val)
	setProperty('btn_pause.alpha', val)

	setProperty('btn_block.alpha', val*alpha)

	setProperty('btn_basic.alpha', val*alpha)
	setProperty('btn_sec.alpha', val*alpha)

	setProperty('btn_special.alpha', val*alpha)
	setProperty('active_special.alpha', val*alpha)
	setProperty('special_bar.alpha', val*alpha)

	setProperty('btn_switch.alpha', val*alpha)
	setProperty('bg_nums.alpha', val*alpha)
	setProperty('txt_nums.alpha', val*alpha)
	setProperty('anim_switch.alpha', val*alpha)

	setProperty('btn_passive.alpha', val)
	setProperty('active_passive.alpha', val)
end

nkeys = {'left', 'down', 'up', 'right'}
mobBtnSongs = {
	'erazor', 'darken', 'overshadow', 'relevant',
	'drained', 'pyroclastic', 'practise'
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

		if orderCondition or condition then
			setProperty('anim_switch.visible', false); setProperty('bg_nums.visible', false);
			setProperty('txt_nums.visible', false); setProperty('btn_switch.visible', false)
		else
			setProperty('anim_switch.visible', true); setProperty('bg_nums.visible', true);
			setProperty('txt_nums.visible', true); setProperty('btn_switch.visible', true)
		end
	else
		condition = (getVar('fighterState') == 'sing') or getVar('stopGame')

		setProperty('anim_switch.visible', not condition); setProperty('bg_nums.visible', not condition);
		setProperty('txt_nums.visible', not condition); setProperty('btn_switch.visible', not condition)
	end

	for i = 1, 2 do
		if luaSpriteExists('slot'..i) and touchOverlaps('slot'..i) and mouseClicked() then
			callOnLuas('itemInput', {i})
		end
	end


	-- SWITCH BUTTOM
	if touchOverlaps('btn_switch') and getProperty('btn_switch.visible') and mouseClicked() then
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

		callMethod('btn_switch.setColorTransform', {1, 1, 1, getProperty('btn_sec.alpha'), 70, 70, 70, 0})
		startTween('sbtn_switch', 'btn_switch.scale', {x = (gs*switch[3])*.9, y = (gs*switch[3])*.9}, .1, {ease = 'expoOut'})

	elseif mouseReleased() then
		if getProperty('btn_switch.scale.x') < (gs*switch[3])*.95 then
			callMethod('btn_switch.setColorTransform', {1, 1, 1, getProperty('btn_switch.alpha'), 0, 0, 0, 0})
			startTween('sbtn_switch', 'btn_switch.scale', {x = gs*switch[3], y = gs*switch[3]}, .5, {ease = 'elasticOut'})
		end
	end



	-- BLOCK BUTTOM
	if touchOverlaps('btn_block') and getProperty('btn_block.visible') and mouseClicked() then
		callOnLuas('onBlock')
		callMethod('btn_block.setColorTransform', {1, 1, 1, getProperty('btn_block.alpha'), 70, 70, 70, 0})
		startTween('sbtn_block', 'btn_block.scale', {x = (gs*block[3])*.9, y = (gs*block[3])*.9}, .1, {ease = 'expoOut'})

	elseif mouseReleased() then
		if getProperty(getVar('characterActive')..'.animation.name') == 'block' then
			playAnim(getVar('characterActive'), 'idle', true)
		end

		if getProperty('btn_block.scale.x') < (gs*block[3])*.95 then
			callMethod('btn_block.setColorTransform', {1, 1, 1, getProperty('btn_block.alpha'), 0, 0, 0, 0})
			startTween('sbtn_block', 'btn_block.scale', {x = gs*block[3], y = gs*block[3]}, .5, {ease = 'elasticOut'})
		end
	end








	if mouseReleased() then
		if getProperty('btn_basic.scale.x') < (gs*basic[3])*.95 then
			callMethod('btn_basic.setColorTransform', {1, 1, 1, getProperty('btn_basic.alpha'), 0, 0, 0, 0})
			startTween('sbtn_basic', 'btn_basic.scale', {x = gs*basic[3], y = gs*basic[3]}, .5, {ease = 'elasticOut'})
		end

		if getProperty('btn_sec.scale.x') < (gs*sec[3])*.95 then
			callMethod('btn_sec.setColorTransform', {1, 1, 1, getProperty('btn_sec.alpha'), 0, 0, 0, 0})
			startTween('sbtn_sec', 'btn_sec.scale', {x = gs*sec[3], y = gs*sec[3]}, .5, {ease = 'elasticOut'})
		end
	end




	
	if getVar('characterActive') == 'singer' or not getVar('enableFight') or getVar('fighterState') == 'sing' or
		(getVar('fighterDead') and getVar('fighter2Dead')) or (getVar('fighterStun') or getVar('fighter2Stun')) then
		return 
	end



	-- BASIC BUTTOM
	if touchOverlaps('btn_basic') and getProperty('btn_basic.visible') and mouseClicked() then
		callOnLuas('onBasicATK')
		callMethod('btn_basic.setColorTransform', {1, 1, 1, getProperty('btn_basic.alpha'), 70, 70, 70, 0})
		startTween('sbtn_basic', 'btn_basic.scale', {x = (gs*basic[3])*.9, y = (gs*basic[3])*.9}, .1, {ease = 'expoOut'})
	end


	-- SEC BUTTOM
	if touchOverlaps('btn_sec') and getProperty('btn_sec.visible') and mouseClicked() then
		callOnLuas('onSecATK')
		callMethod('btn_sec.setColorTransform', {1, 1, 1, getProperty('btn_sec.alpha'), 70, 70, 70, 0})
		startTween('sbtn_sec', 'btn_sec.scale', {x = (gs*sec[3])*.9, y = (gs*sec[3])*.9}, .1, {ease = 'expoOut'})
	end


	-- SPECIAL BUTTOM
	if touchOverlaps('btn_special') and getProperty('btn_special.visible') and mouseClicked() then
		callOnLuas('onSpecialATK')
	end

	if getVar(getVar('characterActive')..'Name') == 'mei' and touchOverlaps('btn_special') and mouseClicked() then
		callOnLuas('onSpecialATK')
	end
end

function onSwitch()
	if getVar('characterActive') == 'singer' then
		editSprite('btn_block', block2[1], block2[2], block2[3]*gs, block2[4])

		editSprite('btn_switch', switch2[1], switch2[2], switch2[3]*gs, switch2[4])
		editSprite('bg_nums', switch2[1] + (51*switch2[3]), switch2[2] + (51*switch2[3]), switch2[3]*gs, switch2[4])
		editSprite('txt_nums', switch2[1] + (55*switch2[3]), switch2[2] + (51*switch2[3]), switch2[3]*gs*1.2, switch2[4])
		editSprite('anim_switch', switch2[1] - (20*getVar('special_scale')), switch2[2] - (20*getVar('special_scale')), switch2[3]*gs, switch2[4])
	else
		editSprite('btn_block', block[1], block[2], block[3]*gs, block[4])

		editSprite('btn_switch', switch[1], switch[2], switch[3]*gs, switch[4])
		editSprite('bg_nums', switch[1] + (51*switch[3]), switch[2] + (51*switch[3]), switch[3]*gs, switch[4])
		editSprite('txt_nums', switch[1] + (55*switch[3]), switch[2] + (51*switch[3]), switch[3]*gs*1.2, switch[4])
		editSprite('anim_switch', switch[1] - (20*getVar('special_scale')), switch[2] - (20*getVar('special_scale')), switch[3]*gs, switch[4])
	end
end


------------------------------------------------------------

function makeSprite(tag, dir, x, y, sc, alp)
    makeLuaSprite(tag, 'game_interface/ui/'..dir, x, y);
    setObjectCamera(tag, 'other'); scaleObject(tag, sc, sc, true)
    setProperty(tag..'.antialiasing', true); setProperty(tag..'.alpha', alp)
    addLuaSprite(tag, true)
end

function editSprite(tag, x, y, sc, alp)
	setProperty(tag..'.x', x); setProperty(tag..'.y', y)
    setObjectCamera(tag, 'other'); scaleObject(tag, sc, sc, true)
    setProperty(tag..'.alpha', alp)
end

function setData(var, v)
	setDataFromSave('TH2L', var, v)
end

function getData(var)
	return getDataFromSave('TH2L', var)
end


function touchOverlaps(obj)
    mX = getMouseX('other')
    mY = getMouseY('other')
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
end
