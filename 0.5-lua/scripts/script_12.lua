initSaveData('TH2L')

if songName == 'Empty' then
	close()
end

gScale = .675
ending = false
txtorder = 0

setVar('stopArena', false)

local hudPos = {
	x = {897, 987, 1077, 1167},
	angles = {-90, 180, 0, 90},

	y = 40,
	yd = 602,
	yd2 = 510,
}

local controls = {
	getDataFromSave('TH2L', 'key_left') or 37, getDataFromSave('TH2L', 'key_down') or 40,
	getDataFromSave('TH2L', 'key_up') or 38, getDataFromSave('TH2L', 'key_right') or 39,

	gamepad = false,
}

note_combo = 0 


local details = {

	sound = {false, false},

	ranks = {'?', 'C', 'B', 'A', 'S', 'SS', 'SSS', 'O+'},

	colors = {
		seiko = '5E66FF',
		mei = 'FFD2A6',

		bf = '72D9FF',
		gf = 'FF5781',
	}
}

local practice = {
	singer = {
		sicks = 0,
		combo = 0,
		maxcombo = 0,
		total = 0,
	},
}

splashThing = 0

timerThing = false
ending = false

function onSongStart()
	timerThing = true

	if loadedSongName ~= 'arena' and not getVar('stopArena') then
		setProperty('opponentVocals.volume', 1)
		setProperty('vocals.volume', 1)
	end

	if loadedSongName ~= 'practice' then
		doTweenAlpha('overkill1', 'overkill', 1, 2, 'sineInOut')
	end




	if order == 'switch' then
		setProperty('btn_block.color', 0x666666)
		setProperty('btn_special.color', 0x666666)
		setProperty('special_bar.visible', false)
	elseif order == 'rage' and not getDataFromSave('TH2L', 'reducedfx') then
		makeLuaSprite('ragefilter'); addLuaSprite('ragefilter')
		setObjectCamera('ragefilter', 'other'); makeGraphic('ragefilter', 1280, 720, 'FF5555')
		setProperty('ragefilter.alpha', .05); setBlendMode('ragefilter', 'add')
	end
end

function onCreate()
	setProperty('vocals.volume', 0); setProperty('opponentVocals.volume', 0)
end

function onCreatePost()
	setProperty('vocals.volume', 0)
	setProperty('opponentVocals.volume', 0)

	dialogTable = getSortedCSV('dialogs/game.csv', getDataFromSave('TH2L', 'language'))
	dialogFont = 'righteous.ttf'
	thickFont = 'stalinist.ttf'

    if getDataFromSave('TH2L', 'language') == 'JP' then
        dialogFont = 'onest-jp.ttf'
        thickFont = 'onest-jp.ttf'
    end

	if getDataFromSave('TH2L', 'downscroll') == true then hudPos.y = hudPos.yd end -- downscroll thing

	if getDataFromSave('TH2L', 'mobile') then
		setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', true)
    	setDataFromSave('TH2L', 'downscroll', true)
    	hudPos.y = 520
    end


	if getDataFromSave('TH2L', 'note') == nil or getDataFromSave('TH2L', 'note') == '' then
		noteskin = 'default'
	else
		noteskin = getDataFromSave('TH2L', 'note')
	end

	noteangles = {0, -90, 90, 180}
	texture = 'circle'
	color = 0xFFFFFF

	if getDataFromSave('TH2L', 'note') == 'diamond' then
		texture = 'diamond'
		color = 0xCCFF9F
		notecolor = 0xC6D2C5
	elseif getDataFromSave('TH2L', 'note') == 'heart' then
		texture = 'heart'
		color = 0xFFB3AF
		notecolor = 0xD2C5CA
	elseif getDataFromSave('TH2L', 'note') == 'moon' then
		color = 0xFBB4F8
		notecolor = 0xC5C5D2
	elseif getDataFromSave('TH2L', 'note') == 'sun' then
		texture = 'diamond'
		color = 0xFFF59E
		notecolor = 0xD2CFC5
	elseif getDataFromSave('TH2L', 'note') == 'diagonal' then
		noteskin = 'default'
		texture = 'circle'
		noteangles = {-45, 45, 135, -135}
	end

	

	if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
		hudPos.x = {440, 549, 658, 767}
	end

	for i = 1, 4 do

		setVar('btn_note_scale', gScale); setVar('btn_note_pos'..i, hudPos.x[i])
		newUI('btn_note' .. i, 'notes/'..noteskin, hudPos.x[i], hudPos.y)

		if noteskin == 'default' or noteskin == 'heart' or getDataFromSave('TH2L', 'note') == 'diagonal' then
			setProperty('btn_note' .. i .. '.angle', noteangles[i])
		end

		makeAnimatedLuaSprite('anim_note'..i, 'press', hudPos.x[i] - 20, hudPos.y - 20); addLuaSprite('anim_note' .. i)
		addAnimationByPrefix('anim_note'..i, 'anim', 'anim', 24, false)
		scaleObject('anim_note'..i, 1, 1, false)
		setObjectCamera('anim_note'..i, 'hud')

		if color ~= 0xFFFFFF then
			setBlendMode('anim_note' .. i, 'add')
			setProperty('anim_note' .. i .. '.color', color)
		end

		-- TEXTS

		newUI('tbg_note'..i, 'ui/rec', hudPos.x[i] + 10, hudPos.y + 85)

		if getDataFromSave('TH2L', 'device') ~= 'gamepad' then
			keys = {getDataFromSave('TH2L', 'key_left') or 'D', getDataFromSave('TH2L', 'key_down') or 'F', getDataFromSave('TH2L', 'key_up') or 'J', getDataFromSave('TH2L', 'key_right') or 'K'}
		else
			keys = {getDataFromSave('TH2L', 'gmp_left') or 'LT', getDataFromSave('TH2L', 'gmp_down') or 'LB', getDataFromSave('TH2L', 'gmp_up') or 'RB', getDataFromSave('TH2L', 'gmp_right') or 'RT'}
		end

		makeTxt('txt_note'..i, keys[i], getProperty('btn_note' .. i .. '.width'), 12, hudPos.x[i], hudPos.y + 86)
		setTextFont('txt_note'..i, dialogFont); setTextBorder('txt_note'..i, 0); setProperty('txt_note'..i..'.letterSpacing', -1)

		if not getDataFromSave('TH2L', 'showctrl') then
			setProperty('tbg_note'..i..'.visible', false)
			setProperty('txt_note'..i..'.visible', false)
		end

		
		

		noteTweenX('notex' .. i, 3 + i, hudPos.x[i], .3, 'circOut')
		noteTweenX('oppx' .. i, i-1, hudPos.x[i], .3, 'circOut')
		noteTweenAlpha('oppa' .. i, i - 1, 0, 0.3, 'circOut')

		if songName ~= 'PRACTICE' then
			noteTweenAlpha('notea' .. i, 3 + i, 0.5, 0.3, 'circOut')
		else
			noteTweenAlpha('notea' .. i, 3 + i, 0, 0.3, 'circOut')
		end

		if not getVar('coopMode') then
			setProperty('btn_note' .. i .. '.alpha', 0)
			setProperty('tbg_note' .. i .. '.alpha', 0)
			setProperty('txt_note' .. i .. '.alpha', 0)
		else
			noteTweenAlpha('notea' .. i, 3 + i, 1, 0.3, 'circOut')
		end

	end

	-- block
	newUI('btn_block', 'ui/block', hudPos.x[2], hudPos.yd)

	makeAnimatedLuaSprite('anim_block', 'press', hudPos.x[4] - 20, hudPos.yd2 - 18)
	addAnimationByPrefix('anim_block', 'anim', 'anim', 18, false)
	addLuaSprite('anim_block'); setObjectCamera('anim_block', 'hud')

	-- switch

	if not getVar('fighterSing') and not getVar('coopMode') then
		newUI('btn_switch', 'ui/switch', hudPos.x[4], hudPos.yd)
	else
		newUI('btn_switch', 'ui/switch_solo', hudPos.x[4], hudPos.yd)
	end
	makeUI('bg_nums', 'gui', 'nums', hudPos.x[4] + 52, hudPos.yd + 48)
	makeTxt('txt_nums', '3', 31, 32, hudPos.x[4] + 53.5, hudPos.yd + 43.5)
	setTextFont('txt_nums', 'righteous.ttf'); setTextBorder('txt_nums', 0)

	if songName == 'PRACTICE' or order == 'switch' then
		setTextString('txt_nums', '∞')
	end

	makeAnimatedLuaSprite('anim_switch', 'press', getProperty('btn_switch.x') - 20, getProperty('btn_switch.y') - 18)
	addAnimationByPrefix('anim_switch', 'anim', 'anim', 18, false)
	addLuaSprite('anim_switch'); setObjectCamera('anim_switch', 'hud')



	-- special
	setVar('specialscale', gScale)

	newUI('btn_special', 'ui/special_', hudPos.x[3], hudPos.yd)
	newUI('active_special', 'ui/special', hudPos.x[3], hudPos.yd); setProperty('active_special.visible', false)

	makeLuaText('sb_anim')
	newUI('special_bar', 'specialbar', hudPos.x[3], hudPos.yd)

	for i = 1,2 do
		newUI('sa_'..i, 'specialanim', hudPos.x[3] - 7.3, hudPos.yd - 7.3); setBlendMode('sa_'..i, 'add')
		setProperty('sa_'..i..'.color', 0x000000)
	end

	if getVar('fighterName') == 'mei' or getVar('fighter2Name') == 'mei' then
		local meibtntags = {'btn_mei1', 'btn_mei2', 'btn_mei3', 'ico_mei2u', 'ico_mei3u', 'ico_mei2', 'ico_mei3'}
		for m = 1, 3 do
			newUI('btn_mei'..m, 'ui/mei'..m, hudPos.x[3], hudPos.yd)
		end

		newUI('ico_mei2u', 'ui/mode2u', hudPos.x[3] + 48, hudPos.yd + 56)
		newUI('ico_mei2', 'ui/mode2', hudPos.x[3] + 48, hudPos.yd + 56)
		newUI('ico_mei3u', 'ui/mode3u', hudPos.x[3] + 62, hudPos.yd + 56)
		newUI('ico_mei3', 'ui/mode3', hudPos.x[3] + 62, hudPos.yd + 56)

		if getDataFromSave('TH2L', 'mobile') and not getDataFromSave('TH2L', 'device') == 'gamepad' then
			setProperty('ico_mei2u.visible', false)
			setProperty('ico_mei3u.visible', false)
		end
	end
	

	-- passive

	local passivepos = {hudPos.x[4], hudPos.yd2}

	if getVar('coopMode') then
		passivepos = {hudPos.x[1], hudPos.yd}
	end

	if not getDataFromSave('TH2L', 'mobile') or getDataFromSave('TH2L', 'device') == 'gamepad' then
		newUI('btn_passive', 'ui/passive_', passivepos[1], passivepos[2])
		newUI('active_passive', 'ui/passive', passivepos[1], passivepos[2]); setProperty('active_passive.visible', false)

		for i = 1,2 do
			newUI('pa_'..i, 'specialanim', passivepos[1] - 7.3, passivepos[2] - 7.3); setBlendMode('pa_'..i, 'add')
			setProperty('pa_'..i..'.color', 0x000000)
		end

	else
		newUI('btn_passive', 'ui/m_passive_', 1097, 40)
		newUI('active_passive', 'ui/m_passive', 1097, 40); setProperty('active_passive.visible', false)
	end

	

	if difficultyName ~= 'COOP' then
		if getDataFromSave('TH2L', 'device') ~= 'gamepad' then
			svkey = 'key_'
			svdef = {'CONTROL', 'C', 'SPACE'}
		else
			svkey = 'gmp_'
			svdef = {'B', 'LB', 'Y'}
		end
	else
		if getDataFromSave('TH2L', 'device2') ~= 'gamepad' then
			svkey = 'key2_'
			svdef = {'CONTROL', 'C', 'SPACE'}
		else
			svkey = 'gmp2_'
			svdef = {'B', 'LB', 'Y'}
		end
	end



	newUI('tbg_block', 'ui/rec', hudPos.x[2] + 10, hudPos.yd + 85)

	makeTxt('txt_block', getDataFromSave('TH2L', svkey..'block') or svdef[1], getProperty('btn_block.width'), 12, hudPos.x[2], hudPos.yd + 86)
	setTextFont('txt_block', dialogFont); setTextBorder('txt_block', 0); setProperty('txt_block.letterSpacing', -1)



	newUI('tbg_special', 'ui/rec', hudPos.x[3] + 10, hudPos.yd + 85)

	makeTxt('txt_special', getDataFromSave('TH2L', svkey..'special') or svdef[2], getProperty('btn_special.width'), 12, hudPos.x[3], hudPos.yd + 86)
	setTextFont('txt_special', dialogFont); setTextBorder('txt_special', 0); setProperty('txt_special.letterSpacing', -1)



	newUI('tbg_switch', 'ui/rec', hudPos.x[4] + 10, hudPos.yd + 85)

	makeTxt('txt_switch', getDataFromSave('TH2L', svkey..'switch') or svdef[3], getProperty('btn_switch.width'), 12, hudPos.x[4], hudPos.yd + 86)
	setTextFont('txt_switch', dialogFont); setTextBorder('txt_switch', 0); setProperty('txt_switch.letterSpacing', -1)

	if not getDataFromSave('TH2L', 'showctrl') then
		setProperty('txt_block.visible', false)
		setProperty('txt_switch.visible', false)
		setProperty('txt_special.visible', false)
	end




	makeTxt('rating', '', 372, 20, hudPos.x[1], 155)
	setTextFont('rating', dialogFont); setProperty('rating.letterSpacing', 1)
    addLuaText('rating'); setProperty('rating.alpha', 0)

    if getDataFromSave('TH2L', 'downscroll') then setProperty('rating.y', 560) end


	-- time

	makeTxt('sdw_time', '999', 0, 36, 0, 51)
	setTextBorder('sdw_time', 3, '181821'); setTextColor('sdw_time', '181821')
	setTextFont('sdw_time', thickFont)

	makeTxt('txt_time', '999', 0, 36, 0, 47)
	setTextBorder('txt_time', 3, '181821')
	setTextFont('txt_time', thickFont)

	screenCenter('txt_time', 'x'); screenCenter('sdw_time', 'x')

	makeTxt('txt_miltime', '.99', 100, 18, 0, 70); setProperty('txt_miltime.alpha', 0.5)
	setTextAlignment('txt_miltime', 'left')
	setTextBorder('txt_miltime', 3, '181821')
	setTextFont('txt_miltime', thickFont)

	makeTxt('sdw_left', string.upper(dialogTable['TIME_LEFT']), 1280, 13, 0, 36 + 4)
	setTextBorder('sdw_left', 3, '181821'); setTextColor('sdw_left', '181821')
	setTextFont('sdw_left', thickFont)

	makeTxt('txt_left', string.upper(dialogTable['TIME_LEFT']), 1280, 13, 0, 36)
	setTextBorder('txt_left', 3, '181821')
	setTextFont('txt_left', thickFont)

	if songName == 'PRACTICE' then

		setTextString('sdw_left', string.upper(dialogTable['TUTORIAL']))
		setTextString('txt_left', string.upper(dialogTable['TUTORIAL']))

		setProperty('sdw_left.x', 42); setProperty('txt_left.x', 42)
		setTextAlignment('sdw_left', 'left'); setTextAlignment('txt_left', 'left')

		--

		setTextString('sdw_time', string.upper(dialogTable['PRACTICE']))
		setTextString('txt_time', string.upper(dialogTable['PRACTICE']))
		
		setProperty('sdw_time.x', 42); setProperty('txt_time.x', 42)
		setTextAlignment('sdw_time', 'left'); setTextAlignment('txt_time', 'left')

		setTextString('txt_miltime', nil)
	
	end



	if loadedSongName == 'practice' then return end

	-- battleground

	if loadedSongName == 'arena' then arenaInstances() end

	-- hp

	if not getVar('coopMode') then
		makeUI('bar_player', 'gui', 'bar_player', 142, 23.38)

		makeLuaSprite('hp_player', '', 0, 32); setProperty('hp_player.angle', -10)
		addLuaSprite('hp_player'); setObjectCamera('hp_player', 'hud')

		makeUI('bg_player', 'gui', 'bg_player', 19, 15)

		makeAnimatedLuaSprite('icon', 'game_interface/portr', 24, 5.6); addLuaSprite('icon')
		setObjectCamera('icon', 'hud'); scaleObject('icon', 0.32, 0.32); setProperty('icon.antialiasing', true)
		addAnimationByPrefix('icon', 'fighter', getVar('fighterName'))

		if loadedSongName ~= 'arena' and not getVar('fighterSing') then
			addAnimationByPrefix('icon', 'singer', getDataFromSave('TH2L', 'singer'))
		elseif loadedSongName == 'arena' then
			addAnimationByPrefix('icon', 'fighter2', getVar('fighter2Name'))
		end

		txtorder = txtorder + 1

		makeTxt('txt_hp', '?', 200, 24, 53, 135); setTextAlignment('txt_hp', 'left')
		setTextBorder('txt_hp', 3, '181821'); setTextFont('txt_hp', 'righteous.ttf')


	else
		newUI('coopBg', 'ui/coopBg', 14, 15)
		newUI('coopS', 'ui/coop_'..getDataFromSave('TH2L', 'singer'), 32, 24)
		newUI('coopF', 'ui/coop_'..getDataFromSave('TH2L', 'fighter'), 52, 102)

		makeTxt('txt_cs', 'P2', 0, 24, 44, 69)
		setTextBorder('txt_cs', 3, '181821')
		setTextFont('txt_cs', 'righteous.ttf')

		makeTxt('txt_cf', 'P1', 0, 24, 64, 147)
		setTextBorder('txt_cf', 3, '181821')
		setTextFont('txt_cf', 'righteous.ttf')


		newUI('coopHp', 'ui/coopHp', 1217, 0); screenCenter('coopHp', 'y')
		newUI('coopBar', 'ui/coopBar', 1234, 0); screenCenter('coopBar', 'y')
		setProperty('coopBar.flipY', true)

		makeTxt('txt_hp', '?', 49, 24, 1218, 0)
		setTextBorder('txt_hp', 3, '181821'); screenCenter('txt_hp', 'y')
		setTextFont('txt_hp', 'righteous.ttf')



		setProperty('txt_left.y', 221); setProperty('sdw_left.y', 225)
		setProperty('txt_time.y', 232); setProperty('sdw_time.y', 236)

		setProperty('txt_left.x', 34); setTextAlignment('txt_left', 'left')
		setProperty('sdw_left.x', 34); setTextAlignment('sdw_left', 'left')
		setProperty('txt_time.x', 34); setTextAlignment('txt_time', 'left')
		setProperty('sdw_time.x', 34); setTextAlignment('sdw_time', 'left')

		setProperty('txt_miltime.y', 254)
	end

	if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
		setProperty('txt_left.x', 192); setTextAlignment('txt_left', 'left')
		setProperty('sdw_left.x', 192); setTextAlignment('sdw_left', 'left')
		setProperty('txt_time.x', 192); setTextAlignment('txt_time', 'left')
		setProperty('sdw_time.x', 192); setTextAlignment('sdw_time', 'left')
	end

	makeLuaSprite('hpAnim')




	-- items

	itemAnims = {'empty', 'cookie', 'cake', 'juice', 'ice', 'chili', 'mint', 'energy','mic',
	'poison', 'shield', 'golden', '2poison', '2shield', '2mic'}

	if loadedSongName ~= 'arena' and not getVar('coopMode') then

		makeUI('slot1', 'gui', 'item_slot', 41 - 8, 182)
		makeUI('slot2', 'gui', 'item_slot', 111 - 8, 182)

		makeAnimatedLuaSprite('item1', 'item', getProperty('slot1.x') - 5, getProperty('slot1.y') - 5); setProperty('item1.antialiasing', false)
		for i = 1, #itemAnims do
			addAnimationByPrefix('item1', itemAnims[i], itemAnims[i])
		end
		setObjectCamera('item1', 'hud')

		makeAnimatedLuaSprite('item2', 'item', getProperty('slot2.x') - 5, getProperty('slot2.y') - 5); setProperty('item2.antialiasing', false)
		for i = 1, #itemAnims do
			addAnimationByPrefix('item2', itemAnims[i], itemAnims[i])
		end
		setObjectCamera('item2', 'hud')

		makeTxt('txt_slot1', getDataFromSave('TH2L', svkey..'item1') or 'ONE', getProperty('slot1.width'), 15, getProperty('slot1.x'), getProperty('slot1.y') + 50)
		setTextFont('txt_slot1', dialogFont)

		makeTxt('txt_slot2', getDataFromSave('TH2L', svkey..'item2') or 'TWO', getProperty('slot2.width'), 15, getProperty('slot2.x'), getProperty('slot2.y') + 50)
		setTextFont('txt_slot2', dialogFont)

		if not getDataFromSave('TH2L', 'showctrl') or getDataFromSave('TH2L', 'mobile') then
			setTextString('txt_slot1', '')
			setTextString('txt_slot2', '')
		end

	end

	-- enemy

	makeUI('bar_enemy', 'gui', 'bar_enemy', 120 - 2, 650 - 2)

	makeLuaSprite('hp_enemy', '', 125, 655)
	makeGraphic('hp_enemy', 143 + 2, 16, 'FFFFFF')
	addLuaSprite('hp_enemy')
	setObjectCamera('hp_enemy', 'hud')

	txtorder = getObjectOrder('hp_enemy')
	
	makeTxt('enemyTxt', '999', 120, 24, 133, 639)
	setTextAlignment('enemyTxt', 'left')
	setTextBorder('enemyTxt', 3, '181821')
	setTextFont('enemyTxt', 'righteous.ttf')

	makeLuaText('enemyAnim')

	if loadedSongName == 'drained' or getDataFromSave('TH2L', 'curOrder') == 'sing' then
		setProperty('bar_enemy.visible', false)
		setProperty('hp_enemy.visible', false)
		setProperty('enemyTxt.visible', false)
	end

	-- practicing

	makeTxt('practicing', dialogTable['practicing'], 0, 32, 30, 650)
	setTextBorder('practicing', 3, '181821'); setTextFont('practicing', 'righteous.ttf')
	setProperty('practicing.visible', false)

	-- rank

	makeUI('rankBg', 'gui', 'rank', 17, 599)
	newUI('overkill', 'ui/p_square', 14, 596); setProperty('overkill.alpha', 0)

	makeTxt('sdw_style', '? ', 111, 40, 23, 625)
	setTextBorder('sdw_style', 6, 'FFFFFF')
	setTextFont('sdw_style', 'rapid.otf')

	makeTxt('style', '? ', 111, 40, 23, 625)
	setTextBorder('style', 3, '181821')
	setTextFont('style', 'rapid.otf')

	makeAnimatedLuaSprite('anim_rank', 'press', 17, 593); addLuaSprite('anim_rank')
	addAnimationByPrefix('anim_rank', 'anim', 'anim', 20, false)
	scaleObject('anim_rank', 1.3, 1.3, false)
	setObjectCamera('anim_rank', 'hud')

	-- style acts

	for i = 0, 3 do
		makeTxt('style'..i, '', 246, 20, 27, 504 + (24 * i))
		setTextAlignment('style'..i, 'left')
		setTextBorder('style'..i, 3, '181821')
		setTextFont('style'..i, 'aero.ttf')
		setProperty('style'..i..'.alpha', 0.3 * i)
	end

    if getDataFromSave('TH2L', 'downscroll') then setProperty('rating.y', 570) end

	

	addLuaSprite('infoBg'); addLuaSprite('switch')
	addLuaText('hpTxt'); addLuaSprite('hpBg', true); addLuaSprite('hp', true)

	if loadedSongName ~= 'arena' then
		addLuaSprite('item1', true); addLuaSprite('item2', true)
		playAnim('item1', getDataFromSave('TH2L', 'slot1'))
		playAnim('item2', getDataFromSave('TH2L', 'slot2'))

		setObjectOrder('txt_slot1', getObjectOrder('item1')+1)
		setObjectOrder('txt_slot2', getObjectOrder('item2')+1)
	end

	addLuaSprite('enemyDeco', true)

	runTimer('hpbar_red', .1)


end


function onBeatHit()
	if curBeat % 1 == 0 and (loadedSongName == 'arena' or getVar('rivals')) and not getDataFromSave('TH2L', 'reducedmove') then
		setProperty('camHUD.zoom', 1.012)
		doTweenZoom('camHUDbeat', 'camHUD', 1, 0.7, 'expoOut')
	end
end

notekeyname = {'left', 'down', 'up', 'right'}
function onUpdatePost()


	for i = 1, 4 do
		if keyReleased(notekeyname[i]) or mobBtnState(notekeyname[i], 'justReleased') then
			callMethod('btn_note'..i..'.setColorTransform', {1, 1, 1, getProperty('btn_note'..i..'.alpha'), 0, 0, 0, 0})
		end
	end



	-- SPECIAL BUTTOM ANIMATIONS


	if order ~= 'switch' then

		if getProperty('sb_anim') ~= getVar('fighterBar') then
			doTweenX('sb_anim', 'sb_anim', getVar('fighterBar'), 0.4, 'expoOut')
		end

		setClipRect('special_bar', 0, 0, 200, getProperty('sb_anim.x') * 14)
		setProperty('special_bar.flipY', true)

		if getVar(getVar('characterActive')..'Name') ~= 'mei' then
			if getVar('fighterBar') < 10 then
				setProperty('special_bar.visible', true)
			else
				setProperty('special_bar.visible', false)
			end

			setProperty('btn_special.visible', true)

			if luaSpriteExists('btn_mei1') then
				local meibtntags = {'btn_mei1', 'btn_mei2', 'btn_mei3', 'ico_mei2u', 'ico_mei3u', 'ico_mei2', 'ico_mei3'}
				for m = 1, #meibtntags do
					setProperty(meibtntags[m]..'.visible', false)
				end
			end
		else
			setProperty('special_bar.visible', false)

			if getVar(getVar('characterActive')..'Name') == 'mei' then
				setProperty('btn_special.visible', false)
				setProperty('active_special.visible', false)

				local u_condition = getDataFromSave('TH2L', 'mobile') and not getDataFromSave('TH2L', 'gamepad')
				setProperty('ico_mei2u.visible', not u_condition); setProperty('ico_mei3u.visible', not u_condition)
					
				if getVar('meiBomb_cool') > 0 then
					setProperty('ico_mei2.visible', false)
				else
					setProperty('ico_mei2.visible', true)
				end

				if getProperty('mei_rico0.visible') or getProperty('mei_rico2.visible') then
					setProperty('ico_mei3.visible', false)
				else
					setProperty('ico_mei3.visible', true)
				end

				for n = 1, 3 do
					if getVar('meiMode') + 1 == n then
						setProperty('btn_mei'..n..'.visible', true)
					else
						setProperty('btn_mei'..n..'.visible', false)
					end
				end
			end
		end



		if getVar('characterActive') ~= 'singer' and getVar(getVar('characterActive')..'Name') ~= 'mei' and getVar('fighterBar') > 9 then

			if not getProperty('active_special.visible') then

				setProperty('special_bar.visible', false)
				setProperty('btn_special.visible', false)
				setProperty('active_special.visible', true)

				playSound('special_seiko', .6*getDataFromSave('TH2L', 'sound'), 'specialActive')

				scaleObject('active_special', .9*(getVar('special_scale') or gScale), 1.2*(getVar('special_scale') or gScale), false)
				startTween('active_special', 'active_special.scale', {x = (getVar('special_scale') or gScale), y = (getVar('special_scale') or gScale)}, .6, {ease = 'elasticOut'})

				runTimer('btn_specialflick', .06)
				runTimer('btn_specialflick', .1)
			end

		end

	end






	-- PASSIVE SKILL

	if getVar(getVar('characterActive')..'Passive') ~= 0 and getVar('characterActive') ~= 'singer' then
		if not getProperty('active_passive.visible') then
			setProperty('active_passive.visible', true)

			setProperty('active_passive.angle', getRandomFloat(-5,5))
			doTweenAngle('active_passivek', 'active_passive', 0, .5, 'elasticOut')

			scaleObject('active_passive', .9 * gScale, 1.2 * gScale, false)
			startTween('active_passive', 'active_passive.scale', {x = gScale, y = gScale}, .5, {ease = 'elasticOut'})

			if not getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
				for i = 1,2 do
					setProperty('pa_'..i..'.color', 0xFF7978)
					scaleObject('pa_'..i, gScale-.1,gScale-.1, false)
					startTween('pa_'..i, 'pa_'..i..'.scale', {x = .86, y = .86}, .4, {ease = 'expoOut'})
					doTweenColor('apa_'..i, 'pa_'..i, '000000', .6, 'circInOut')
				end
			end
		end
	else
		if getProperty('active_passive.visible') and getVar(getVar('characterActive')..'Passive') == 0 then
			setProperty('active_passive.visible', false)
			setProperty('btn_passive.color', 0xFF7978)
			doTweenColor('colorpassive', 'btn_passive', 'FFFFFF', .8, 'circOut')
		end
	end

	---













	if songName ~= 'PRACTICE' and getTextString('style') ~= details.ranks[getVar('rank')+1]..' ' then
		rankPoints(0, '')
	end

	if getVar('rank') > 2 then
		if not getDataFromSave('TH2L', 'reducedmove') then
			setProperty('style.x', 23 + (getRandomFloat(getVar('rank'),- getVar('rank')) * 0.3))
			setProperty('style.y', 625 + (getRandomFloat(getVar('rank'),- getVar('rank')) * 0.3))

			setProperty('style.angle', getRandomFloat(getVar('rank'),- getVar('rank')) * 0.3)
		end

		setProperty('sdw_style.x', getProperty('style.x'))
		setProperty('sdw_style.y', getProperty('style.y'))
		setProperty('sdw_style.angle', getProperty('style.angle'))
	end




	if songName ~= 'PRACTICE' then -- vida del oponente

		if dmgCheck ~= getVar('enemyHP') then
			dmgCheck = getVar('enemyHP')
			doTweenX('enemyAnim', 'enemyAnim', getVar('enemyHP'), .6, 'expoOut')
		end

		scaleObject('hp_enemy', (getProperty('enemyAnim.x') / getVar('enemyMaxHP')), 1, true)
		setTextString('enemyTxt', string.format("%.0f", getProperty('enemyAnim.x')))
	end

	if timerThing and songName ~= 'PRACTICE' and loadedSongName ~= 'arena' then -- contador
		setTextString('txt_time', string.format("%.0f", (songLength - getSongPosition()) / 1000))
		setTextString('sdw_time', string.format("%.0f", (songLength - getSongPosition()) / 1000))
		setTextString('txt_miltime', string.format("%.0f", ((songLength - getSongPosition()) - ( tonumber(getTextString('txt_time')) * 1000 )) / 10) + 50 )

		if not (getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad') and not getVar('coopMode') then
			screenCenter('txt_time', 'x'); screenCenter('sdw_time', 'x')
		end
		setProperty('txt_miltime.x', getProperty('txt_time.x') + getProperty('txt_time.width') - 2)
	end

	if loadedSongName ~= 'arena' and songName ~= 'PRACTICE' and not ending and getTextString('txt_time') == '1' then
		endSong() ending = true
	end -- cuando llega a 1 lo termina forzosamente




	if songName ~= 'PRACTICE' then -- CHARACTERS HEALTH
		doTweenX('hpAnim', 'hpAnim', getVar(getVar('characterActive')..'HP') / getVar(getVar('characterActive')..'MaxHP'), 1, 'expoOut')

		if not getVar('coopMode') then
			setTextString('txt_hp', string.format("%.0f", getProperty('hpAnim.x') * getVar(getVar('characterActive')..'MaxHP')) .. dialogTable['HP'])
			makeGraphic('hp_player', 13, 101 * getProperty('hpAnim.x'), 'FFFFFF')
			setProperty('hp_player.x', 159 - ( 10 - (10 * getProperty('hpAnim.x'))))
		else
			setTextString('txt_hp', string.format("%.0f", getProperty('hpAnim.x') * getVar(getVar('characterActive')..'MaxHP')))
			setClipRect('coopBar', 0, 0, 200, getProperty('hpAnim.x') * 375)
		end

	end

end



function onEvent(n,v1,v2)
	if n == 'basicHit' then
		if songName == 'PRACTICE' then
			scaleObject('txt_atk1', 1.2, 1.2, false)
			startTween('txt_atk1', 'txt_atk1.scale', {x = 1, y = 1}, 0.7, {ease = 'expoOut'})

			scaleObject('atk1', 0.9 * gScale, 0.9 * gScale, false)
			startTween('atk1', 'atk1.scale', {x = 1 * gScale, y = 1 * gScale}, 0.7, {ease = 'expoOut'})
		end

		crosshair = 1
	end
end

function onStepHit()

	if getProperty('arena_cursor.visible') == true then
		if curStep % 8 == 0 then
			setProperty('arena_cursor.angle', -20)
		elseif curStep % 8 == 4 then
			setProperty('arena_cursor.angle', 20)
		end
		doTweenAngle('arenac_an', 'arena_cursor', 0, 120 / bpm, 'expoOut')
	end
end



function onSwitch()

	setProperty('btn_switch.angle', -180); doTweenAngle('switch-an', 'btn_switch', 0, 0.7, 'expoOut')

	if order ~= 'switch' and songName ~= 'PRACTICE' then
		setTextString('txt_nums', getVar('switches'))
	end

	if getVar('switches') ~= 0 then
		callMethod('btn_switch.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
		setProperty('btn_switch.color', 0xFFFFFF)
	end

	

	if not getVar('fighterSing') and songName ~= 'PRACTICE' then -- character icon
		playAnim('icon', getVar('characterActive'))

		setProperty('icon.y', 5.6 - 15); doTweenY('icony', 'icon', 5.6, .5, 'elasticOut')
		scaleObject('icon', .32*.8, .32*1.2, false)
		startTween('icon', 'icon.scale', {x = .32, y = .32}, .5, {ease = 'elasticOut'})
	end

	local conditions = {getVar('characterActive'), 'fighter', 'singer'}

	if getVar('fighterSing') then
		conditions = {getVar('fighterState'), 'fight', 'sing'}
	end


	if loadedSongName == 'arena' then return end

	if conditions[1] == conditions[3] then -- switch to SINGER

		setProperty('tbg_block.alpha', 0); setProperty('tbg_special.alpha', 0)
		setProperty('txt_block.alpha', 0); setProperty('txt_special.alpha', 0)


		if order ~= 'switch' then
			cancelTween('cbtn_special'); setProperty('btn_special.color', 0xFFFFFF)
		end

		if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
			doTweenAlpha('basic-a', 'btn_basic', 0, .2, 'expoOut')
			doTweenAlpha('sec-a', 'btn_sec', 0, .2, 'expoOut')
		else
			doTweenAlpha('block-a', 'btn_block', 0, .2, 'expoOut')

			doTweenAlpha('switch-a', 'btn_switch', 0, 0.2, 'expoOut')
			doTweenAlpha('bg_nums-a', 'bg_nums', 0, 0.2, 'expoOut')
			doTweenAlpha('txt_nums-a', 'txt_nums', 0, 0.2, 'expoOut')

			setProperty('txt_switch.alpha', 0); setProperty('tbg_switch.alpha', 0)
		end 

		doTweenAlpha('special-a', 'btn_special', 0, 0.2, 'expoOut')
		doTweenAlpha('special-ab', 'special_bar', 0, 0.2, 'expoOut')
		doTweenAlpha('special-aa', 'active_special', 0, 0.2, 'expoOut')


		

		



		if getVar('fighterName') == 'mei' or getVar('fighter2Name') == 'mei' then
			local meibtntags = {'btn_mei1', 'btn_mei2', 'btn_mei3', 'ico_mei2u', 'ico_mei3u', 'ico_mei2', 'ico_mei3'}
			for m = 1, #meibtntags do
				doTweenAlpha(meibtntags[m]..'-a', meibtntags[m], 0, .2, 'expoOut')
			end
		end

		cancelTween('colorpassive'); setProperty('btn_passive.color', 0xFFFFFF)
		doTweenAlpha('passive-a', 'btn_passive', 0, .2, 'expoOut')
		doTweenAlpha('active_passive-a', 'active_passive', 0, .2, 'expoOut')

		for i = 1, 4 do
			doTweenAlpha('a-note_' .. i, 'btn_note' .. i, 1, .2, 'expoOut')
			setProperty('tbg_note' .. i .. '.alpha', 1)
			setProperty('txt_note' .. i .. '.alpha', 1)
			if getDataFromSave('TH2L', 'opponentNotes') then
				noteTweenAlpha('oppa' .. i, i - 1, .4, .3, 'circOut') -- notes
			end
			noteTweenAlpha('notea' .. i, 3 + i, 1, .3, 'circOut'); 
		end

		if songName ~= 'PRACTICE' and loadedSongName ~= 'arena' and not getVar('fighterSing') then
			playAnim('item1', getDataFromSave('TH2L', 'slot3'))
			playAnim('item2', getDataFromSave('TH2L', 'slot4'))
		end

		cancelTween('banA'); cancelTween('banX')


	elseif conditions[1] == conditions[2] then -- switch to FIGHTER

		setProperty('tbg_block.alpha', 1); setProperty('tbg_switch.alpha', 1); setProperty('tbg_special.alpha', 1)
		setProperty('txt_block.alpha', 1); setProperty('txt_switch.alpha', 1); setProperty('txt_special.alpha', 1)

		doTweenAlpha('active_passive-a', 'active_passive', 1, 0.2, 'expoOut')

		for i = 1, 4 do	
			doTweenAlpha('a-note_' .. i, 'btn_note' .. i, 0, 0.2, 'expoOut')

			setProperty('tbg_note' .. i .. '.alpha', 0)
			setProperty('txt_note' .. i .. '.alpha', 0)

			if songName ~= 'PRACTICE' then
				noteTweenAlpha('notea' .. i, 3 + i, 0.5, 0.3, 'circOut')
			else
				noteTweenAlpha('notea' .. i, 3 + i, 0, 0.3, 'circOut')
			end
			
			noteTweenAlpha('oppa' .. i, i - 1, 0, 0.3, 'circOut') -- notes
		end

		if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
			doTweenAlpha('basic-a', 'btn_basic', getVar('special_alpha'), .2, 'expoOut')
			doTweenAlpha('sec-a', 'btn_sec', getVar('special_alpha'), .2, 'expoOut')
		end 


		doTweenAlpha('block-a', 'btn_block', getVar('special_alpha') or 1, 0.2, 'expoOut')

		doTweenAlpha('special-a', 'btn_special', getVar('special_alpha') or 1, .2, 'expoOut')
		doTweenAlpha('special-ab', 'special_bar', getVar('special_alpha') or 1, .2, 'expoOut')
		doTweenAlpha('special-aa', 'active_special', getVar('special_alpha') or 1, .2, 'expoOut')

		if getVar('fighterName') == 'mei' or getVar('fighter2Name') == 'mei' then
			local meibtntags = {'btn_mei1', 'btn_mei2', 'btn_mei3', 'ico_mei2u', 'ico_mei3u', 'ico_mei2', 'ico_mei3'}
			for m = 1, #meibtntags do
				doTweenAlpha(meibtntags[m]..'-a', meibtntags[m], getVar('special_alpha') or 1, .2, 'expoOut')
			end
		end

		doTweenAlpha('passive-a', 'btn_passive', 1, 0.2, 'expoOut')
		doTweenAlpha('active_passive-a', 'active_passive', 1, 0.2, 'expoOut')

		doTweenAlpha('switch-a', 'btn_switch', getVar('special_alpha') or 1, .2, 'expoOut')
		doTweenAlpha('bg_nums-a', 'bg_nums', getVar('special_alpha') or 1, .2, 'expoOut')
		doTweenAlpha('txt_nums-a', 'txt_nums', getVar('special_alpha') or 1, .2, 'expoOut')

		if songName ~= 'PRACTICE' and loadedSongName ~= 'arena' and not getVar('fighterSing') then
			playAnim('item1', getDataFromSave('TH2L', 'slot1'))
			playAnim('item2', getDataFromSave('TH2L', 'slot2'))
		end


		cancelTween('banA'); cancelTween('banX')
	end
end








function specialBtnAnim()
	if order == 'switch' then return end

	if getVar(getVar('characterActive')..'Name') ~= 'mei' then
		setProperty('active_special.visible', false)
		setProperty('btn_special.visible', true)

		for i = 1,2 do
			setProperty('sa_'..i..'.color', 0xCBF97B)
			scaleObject('sa_'..i, (getVar('special_scale') or gScale)-.1, (getVar('special_scale') or gScale)-.1, false)
			startTween('sa_'..i, 'sa_'..i..'.scale', {x = (getVar('special_scale') or gScale)*1.4, y = (getVar('special_scale') or gScale)*1.4}, .4, {ease = 'expoOut'})
			doTweenColor('asa_'..i, 'sa_'..i, '000000', .6, 'circInOut')
		end

		scaleObject('btn_special', 1.1 * (getVar('special_scale') or gScale), 1.1 * (getVar('special_scale') or gScale), false)
		startTween('btn_special', 'btn_special.scale', {x = getVar('special_scale'), y = getVar('special_scale')}, 1, {ease = 'elasticOut'})
		setProperty('btn_special.color', 0xFFFFFF)


	else
		local meimode = getVar('meiMode')+1
		scaleObject('btn_mei'..meimode, (getVar('special_scale') or gScale) * .9 , (getVar('special_scale') or gScale) * 1.2, false)
		startTween('btn_mei'..meimode, 'btn_mei'..meimode..'.scale', {x = getVar('special_scale') or gScale, y = getVar('special_scale') or gScale}, .5, {ease = 'elasticOut'})

		setProperty('btn_mei'..meimode..'.angle', getRandomFloat(-6,6))
		doTweenAngle('abtn_mei'..meimode, 'btn_mei'..meimode, 0, .5, 'elasticOut')
	end
end





function onItemUsed(num)

	if songName == 'PRACTICE' then return end

	if num < 3 then
		playAnim('item' .. num, getDataFromSave('TH2L', 'slot' .. num))
	else playAnim('item'.. (num - 2), getDataFromSave('TH2L', 'slot' .. num)) end
end



function goodNoteHit(id, dir, noteType, isSustainNote)
	
	local animName = getPropertyFromGroup('notes', id, 'animation.curAnim.name')

	callMethod('btn_note'..(dir+1)..'.setColorTransform', {1, 1, 1, 1, 70, 70, 70, 0})
    
    if isSustainNote and animName ~= nil and string.find(animName, 'holdend') then
        onSplashAnim(dir)

        note_combo = note_combo + 1
		setTextString('rating', dialogTable['FLAWLESS'] .. ' x'..note_combo); onSplashAnim(dir)
		doTweenColor('ratingc', 'rating', 'FFDE54', 0.7, 'expoOut')

		setProperty('rating.alpha', 1); scaleObject('rating', 1.1, 1.1, false); setProperty('rating.angle', getRandomFloat(-3,3))

		doTweenAngle('aarating', 'rating', 0, 0.4, 'elasticOut')

		startTween('ratingsc', 'rating.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
		doTweenAlpha('ratinga', 'rating', 0, 1, 'circIn')

        scaleObject('btn_note'..dir+1, 1.15*getVar('btn_note_scale'), 1.15*getVar('btn_note_scale'), false)
		startTween('btn_note' .. dir, 'btn_note'.. dir + 1 ..'.scale', {x = getVar('btn_note_scale'), y = getVar('btn_note_scale')}, 0.4, {ease = 'elasticOut'})
    end

	if not isSustainNote then
		scaleObject('btn_note'..dir+1, 1.15*(getVar('btn_note_scale')), 1.15*(getVar('btn_note_scale')), false)
		startTween('btn_note' .. dir, 'btn_note'.. dir + 1 ..'.scale', {x = (getVar('btn_note_scale')), y = (getVar('btn_note_scale'))}, 0.4, {ease = 'expoOut'})

		note_combo = note_combo + 1
		setProperty('rating.alpha', 1)
		setProperty('rating.color', 0xFFFFFF); cancelTween('ratinga')

		if note_combo > getVar('maxCombo') then
			setVar('maxCombo', note_combo)
		end
		
		if getPropertyFromGroup('notes',id,'rating') == 'sick' then
			practice.singer.sicks = practice.singer.sicks + 1; playAnim('anim_note'..dir + 1, 'anim', true)
			setTextString('rating', dialogTable['FLAWLESS'] .. ' x'..note_combo); --onSplashAnim(dir)
			doTweenColor('ratingc', 'rating', 'FFDE54', 0.7, 'expoOut')
		elseif getPropertyFromGroup('notes',id,'rating') == 'good' then
			setTextString('rating', dialogTable['DECENT'] .. ' x'..note_combo); playAnim('anim_note'..dir + 1, 'anim', true)
			doTweenColor('ratingc', 'rating', '76FF54', 0.7, 'expoOut')
		elseif getPropertyFromGroup('notes',id,'rating') == 'bad' then
			setTextString('rating', dialogTable['GOOD'] .. ' x'..note_combo)
			doTweenColor('ratingc', 'rating', '54DAFF', 0.7, 'expoOut')
		elseif getPropertyFromGroup('notes',id,'rating') == 'shit' then
			setTextString('rating', dialogTable['MEH'] .. ' x'..note_combo)
			doTweenColor('ratingc', 'rating', '7454FF', 0.7, 'expoOut')
		end

		setProperty('rating.alpha', 1); scaleObject('rating', 1.1, 1.1, false); setProperty('rating.angle', getRandomFloat(-3,3))

		doTweenAngle('aarating', 'rating', 0, 0.4, 'elasticOut')

		startTween('ratingsc', 'rating.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
		doTweenAlpha('ratinga', 'rating', 0, 1, 'circIn')

		if songName == 'PRACTICE' then
			
			practice.singer.combo = practice.singer.combo + 1 if practice.singer.maxcombo < practice.singer.combo then practice.singer.maxcombo = practice.singer.combo end
			practice.singer.total = practice.singer.total + 1

			setTextString('singer_info', dialogTable['ACCURACY']..': '..string.format("%.1f", practice.singer.sicks * 100 / practice.singer.total)..'% / '..dialogTable['MAXCOMBO']..': '..practice.singer.maxcombo..' / '..dialogTable['TOTAL']..': '..practice.singer.total)

		end
	else
		setProperty('btn_note'..dir+1 ..'.x', getVar('btn_note_pos'..dir+1) + getRandomFloat(-4,4))
		setProperty('btn_note'..dir+1 ..'.y', hudPos.y + getRandomFloat(-4,4))
		startTween('btn_note'..dir+1 ..'pos', 'btn_note'..dir+1, {x = getVar('btn_note_pos'..dir+1), y = hudPos.y}, 0.32, {ease = 'elasticOut'})
	end
end

function noteMissPress(dir)

	scaleObject('btn_note'..dir+1, .9*(getVar('btn_note_scale')), .9*(getVar('btn_note_scale')), false)
	startTween('btn_note' .. dir, 'btn_note'.. dir + 1 ..'.scale', {x = 1 * (getVar('btn_note_scale')), y = 1 * (getVar('btn_note_scale'))}, 0.6, {ease = 'expoOut'})

	setProperty('btn_note'..dir+1 ..'.x', getVar('btn_note_pos'..dir+1) + getRandomFloat(-4,4))
	setProperty('btn_note'..dir+1 ..'.y', hudPos.y + getRandomFloat(-4,4))
	startTween('btn_note'..dir+1 ..'pos', 'btn_note'..dir+1, {x = getVar('btn_note_pos'..dir+1), y = hudPos.y}, 0.32, {ease = 'elasticOut'})
end


function noteMiss(id, direction, noteType, isSustainNote)

	if not isSustainNote and getVar('characterActive') == 'singer' then 
		practice.singer.combo = 0

		if note_combo > 10 then
			setTextString('rating', dialogTable['COMBO_BREAK']);
			doTweenColor('ratingc', 'rating', 'FF5454', 0.7, 'expoOut')

			setProperty('rating.alpha', 1); scaleObject('rating', 1.1, 1.1, false)
			startTween('ratingsc', 'rating.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
			doTweenAlpha('ratinga', 'rating', 0, 1, 'circIn')
		end

		note_combo = 0
	end
end

function arenaInstances()

	threats = {'doppel', 'angel', 'sun', 'vora', 'bunjo', 'bloom'}

	if getDataFromSave('TH2L', 'mobile') then
		threats = {'doppel', 'angel', 'sun', 'vora', 'bloom'}
	end

	but_group = 0
	buttoms = {0,0,0,0,0}

	createInstance('blackrec', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
	loadGraphic('blackrec', 'game_interface/arena/backdrop'); addLuaSprite('blackrec')
	setObjectCamera('blackrec', 'other'); setProperty('blackrec.alpha', 0)
	scaleObject('blackrec', 1.1, 1.1); setProperty('blackrec.antialiasing', false)
	setProperty('blackrec.velocity.y', 60)

	-- hide vanilla time
	setProperty('txt_time.visible', false); setProperty('sdw_time.visible', false)
	setProperty('txt_miltime.visible', false); setProperty('sdw_left.visible', false)
	setProperty('txt_left.visible', false)
	-- arena time left
	arenaTime = 50.25; runTimer('arenaTime', 1)
	makeTxt('time_d', math.floor(arenaTime % 100 / 10)..' ', 100, 64, 555 - 80, 51)
	setTextAlignment('time_d', 'right')
	setTextBorder('time_d', 5, '181821')
	setTextFont('time_d', 'rapid.otf')

	makeTxt('time_u', math.floor(arenaTime % 10)..' ', 100, 64, 555, 51)
	setTextAlignment('time_u', 'left')
	setTextBorder('time_u', 5, '181821')
	setTextFont('time_u', 'rapid.otf')

	makeTxt('floor', '', 1280, 64, 10, 51); setProperty('floor.letterSpacing', 5)
	setTextBorder('floor', 5, '181821')
	setTextFont('floor', 'rapid.otf')
	setObjectCamera('floor', 'other')
	-- arena info
	makeTxt('enemy_left', getVar('arenaEnemies')..' '..dialogTable['eLeft']..' ', 1280, 30, 10, 40)
	setTextBorder('enemy_left', 4, '181821'); setProperty('enemy_left.letterSpacing', -1)
	setTextFont('enemy_left', 'rapid.otf')

	makeTxt('pattern_diff', 'x'..getVar('patternDiff')..' ', 1280, 26, -32, 32)
	setTextAlignment('pattern_diff', 'right')
	setTextBorder('pattern_diff', 4, '181821')
	setTextFont('pattern_diff', 'rapid.otf')

	if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
		setProperty('pattern_diff.x', -200)
		setProperty('pattern_diff.y', 61)
	end

	-- intermision

	makeTxt('card_desc', '', 1280, 26, 0, 550); setProperty('card_desc.letterSpacing', 1)
	setTextBorder('card_desc', 4, '181821')
	setObjectCamera('card_desc', 'other')
	setTextFont('card_desc', 'righteous.ttf')

	makeTxt('cd1', '', 1280, 26, 0, 600); setProperty('cd1.letterSpacing', 1)
	setTextBorder('cd1', 0, '181821')
	setObjectCamera('cd1', 'other')
	setTextFont('cd1', 'righteous.ttf')

	makeTxt('cd2', '', 1280, 26, 0, 600); setProperty('cd2.letterSpacing', 1)
	setTextBorder('cd2', 0, '181821')
	setObjectCamera('cd2', 'other')
	setTextFont('cd2', 'righteous.ttf')

	setProperty('cd1.alpha', 0.3); setProperty('cd2.alpha', 0.3)

	makeTxt('card_mec', '', 1280, 26, 0, 600); setProperty('card_mec.letterSpacing', 1)
	setTextBorder('card_mec', 0, '000000'); setProperty('card_mec.alpha', 0.5)
	setObjectCamera('card_mec', 'other')
	setTextFont('card_mec', 'righteous.ttf')

	makeAnimatedLuaSprite('a_cds', 'game_interface/arena/cd', 30, 610); addLuaSprite('a_cds')
	addAnimationByPrefix('a_cds', 'idle', 'idle', 12, true); setObjectCamera('a_cds', 'other')

	makeTxt('a_cdt', '1200', 0, 26, 100, 625)
	setObjectCamera('a_cdt', 'other'); setTextFont('a_cdt', 'fugaz.ttf')

	makeAnimatedLuaSprite('a_shr', 'game_interface/arena/shard', 30, 540); addLuaSprite('a_shr')
	addAnimationByPrefix('a_shr', 'idle', 'idle', 12, true); setObjectCamera('a_shr', 'other')

	makeTxt('a_sht', '12', 0, 26, 100, 555)
	setObjectCamera('a_sht', 'other'); setTextFont('a_sht', 'fugaz.ttf')

	makeAnimatedLuaSprite('a_hp1', 'game_interface/arena/hp', 30, 30); addLuaSprite('a_hp1')
	addAnimationByPrefix('a_hp1', 'idle', 'idle', 12, true); setObjectCamera('a_hp1', 'other')

	makeTxt('a_hp1t', '', 0, 26, 100, 45)
	setObjectCamera('a_hp1t', 'other'); setTextFont('a_hp1t', 'fugaz.ttf')

	makeAnimatedLuaSprite('a_hp2', 'game_interface/arena/hp', 30, 90); addLuaSprite('a_hp2')
	addAnimationByPrefix('a_hp2', 'idle', '2idle', 13, true); setObjectCamera('a_hp2', 'other')

	makeTxt('a_hp2t', '', 0, 26, 100, 105)
	setObjectCamera('a_hp2t', 'other'); setTextFont('a_hp2t', 'fugaz.ttf')

	setProperty('a_cds.alpha', 0)
	setProperty('a_cdt.alpha', 0)
	setProperty('a_shr.alpha', 0)
	setProperty('a_sht.alpha', 0)
	setProperty('a_hp1.alpha', 0)
	setProperty('a_hp1t.alpha', 0)
	setProperty('a_hp2.alpha', 0)
	setProperty('a_hp2t.alpha', 0)

	

	makeTxt('arena_cursor', 'x', 0, 24, 50, 50); setProperty('arena_cursor.antialiasing', false)
	setObjectCamera('arena_cursor', 'other')
	setProperty('arena_cursor.visible', false)

	if getDataFromSave('TH2L', 'mobile') then setTextString('arena_cursor', '') end
	if getDataFromSave('TH2L', 'device') == 'gamepad' then setTextString('arena_cursor', '+') end

	for i = 0, 5 do
		makeAnimatedLuaSprite('gbut'..i, 'game_interface/arena/buttom', getRandomFloat(30, 1130), getRandomFloat(200, 500)); addLuaSprite('gbut'..i)
		addAnimationByPrefix('gbut'..i, 'idle', 'idle', getRandomInt(9,12)); setObjectCamera('gbut'..i, 'other')
		addAnimationByPrefix('gbut'..i, 'anim', 'anim', 10, false)
		setProperty('gbut'..i..'.alpha', 0); setProperty('gbut'..i..'.antialiasing', false)
	end

	makeAnimatedLuaSprite('gcon', 'game_interface/arena/container', getRandomFloat(30, 1130), getRandomFloat(200, 500)); addLuaSprite('gcon')
	addAnimationByPrefix('gcon', 'idle', 'idle', getRandomInt(9,12)); setObjectCamera('gcon', 'other')
	addAnimationByPrefix('gcon', 'anim', 'anim', 10, false); setProperty('gcon.antialiasing', false)

	makeAnimatedLuaSprite('gsun', 'game_interface/arena/container', getRandomFloat(30, 1130), getRandomFloat(200, 500)); addLuaSprite('gsun')
	addAnimationByPrefix('gsun', 'sun', 'sun', 10, true); setObjectCamera('gsun', 'other')
	addAnimationByPrefix('gsun', 'take', 'take'); setProperty('gsun.antialiasing', false)

	setProperty('gcon.alpha', 0)
	setProperty('gsun.alpha', 0)

	makeAnimatedLuaSprite('erazor_clock', 'game_interface/arena/clock', 0, 0); addLuaSprite('erazor_clock')
	addAnimationByPrefix('erazor_clock', 'idle', 'idle', 12, true); setObjectCamera('erazor_clock', 'other')
	setProperty('erazor_clock.alpha', 0); setProperty('erazor_clock.antialiasing', false)
	
end



function arenaRoundEnd()
	-- back to default
	setVar('extraDmg', 0)
	setVar('absortion', false)
	setVar('healing', false)
	setVar('enemyPoison', false); cancelTimer('arenaPoison')
	setVar('switchExtraDmg', false)
	setVar('switchDmg', false)

	setVar('enemyDMG', 2)
	setVar('enemyHeal', false)
	setVar('enemyExtraHP', 0)
	setProperty('blindfx.visible', false)

	setVar('switches', 3)

	--

	playSound('crushing', getDataFromSave('TH2L', 'sound') * 0.6)

	setObjectOrder('blackrec', getObjectOrder('time_d') - 1)

	doTweenAlpha('camHUD', 'camHUD', 0, 0.4)
	doTweenAlpha('blackrec', 'blackrec', 0.7, 0.4)
	-- texts
	setObjectCamera('time_d', 'other')
	setObjectCamera('time_u', 'other')
	setObjectCamera('enemy_left', 'other')
	-- arena cursor
	setProperty('arena_cursor.visible', true)
	setProperty('arena_cursor.alpha', 0)
	doTweenAlpha('arenac', 'arena_cursor', 1, 0.4)

	-- generator buttoms

	if getRandomBool(25) and getVar('arenaWave') > 3 then
		doTweenAlpha('erazor_clock', 'erazor_clock', 1, 1)
	end

	if getVar('arenaWave') == 1 then
		setTextString('time_d', '')
		setTextString('time_u', '')
	end

	vlang = '-'..string.lower(getDataFromSave('TH2L', 'voices-lang'))
	playSound('ambient/arenaAnnouncer/deactivate'..vlang, getDataFromSave('TH2L', 'dialog') * 0.6, 'announcerD')

	if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
		callOnLuas('visibleBtn', {0})
	end

	arenaRandomize()
end

function arenaRandomize()
	cancelTween('ygcon')

	buttoms = 0
	for i = 1, 5 do
		cancelTween('ygbut'..i)

		setProperty('erazor_clock.x', 600)
		setProperty('erazor_clock.y', -300)

		setProperty('gbut'..i..'.x', getRandomFloat(30, 1130))
		setProperty('gbut'..i..'.y', getRandomFloat(200, 500))

		playAnim('gbut'..i, 'idle', true)

		scaleObject('gbut'..i, 0, 0, false)
		startTween('gbut'..i, 'gbut'..i..'.scale', {x = 1, y = 1}, 0.4, {ease = 'expoOut'})

		setProperty('gbut'..i..'.alpha', 0)
		doTweenAlpha('agbut'..i, 'gbut'..i, 1, 0.4)
	end

	setProperty('gcon.x', getRandomFloat(30, 1130))
	setProperty('gcon.y', getRandomFloat(200, 500))
	setProperty('gsun.x', getRandomFloat(30, 1130))
	setProperty('gsun.y', getRandomFloat(200, 500))

	playAnim('gcon', 'idle', true)
	scaleObject('gcon', 0, 0, false)
	startTween('gcon', 'gcon.scale', {x = 1, y = 1}, 0.4, {ease = 'expoOut'})

	playAnim('gsun', 'sun', true)
	scaleObject('gsun', 2, 2, false)
	startTween('gsun', 'gsun.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})

	setProperty('gcon.alpha', 0); setProperty('gsun.alpha', 0)
	doTweenAlpha('agcon', 'gcon', 1, 0.4)
	doTweenAlpha('agsun', 'gsun', 1, 0.4)

	setObjectOrder('arena_cursor', getObjectOrder('gsun') + 1)

	setTextString('enemy_left', dialogTable['eBomb']..' ')
end


function arenaCleared()
	buttoms = 0
	but_group = 4
	doTweenAlpha('erazor_clock', 'erazor_clock', 0, 1, 'expoOut')

	callOnLuas('flashFX')
	playSound('ambient/arenaAnnouncer/clear'..vlang, getDataFromSave('TH2L', 'dialog') * .6, 'announcer')

	playSound('ambient/cheers', .8 * getDataFromSave('TH2L', 'sound'), 'cheers')
    setSoundPitch('cheers', getRandomFloat(.95,1.15))

    makeLuaSprite('clearbg', 'clearbg'); addLuaSprite('clearbg')
	setObjectCamera('clearbg', 'other'); makeGraphic('clearbg', 1280, 720, '000000')

	makeLuaSprite('clear', 'clear'); screenCenter('clear'); addLuaSprite('clear')
	setObjectCamera('clear', 'other'); setProperty('clear.antialiasing', false)

	makeLuaSprite('clearbar1', 'clearbar1', 1280); addLuaSprite('clearbar1')
	setObjectCamera('clearbar1', 'other'); makeGraphic('clearbar1', 1280, 50)

	makeLuaSprite('clearbar2', 'clearbar2', -1280, 720-50); addLuaSprite('clearbar2')
	setObjectCamera('clearbar2', 'other'); makeGraphic('clearbar2', 1280, 50)


	doTweenX('clearbar1', 'clearbar1', -1300, 1.4, 'expoInOut')
	doTweenX('clearbar2', 'clearbar2', 1300, 1.4, 'expoInOut')

	setProperty('clearbg.alpha', 0)
	doTweenAlpha('clearbg', 'clearbg', 0.7, 1, 'expoOut')

	setProperty('clear.alpha', 0)
	doTweenAlpha('cleara', 'clear', 1, 1, 'expoOut')
	scaleObject('clear', 3,3, false)
	startTween('clear', 'clear.scale', {x = 1, y = 1}, 1, {ease = 'expoOut'})

	runTimer('acards', 1.5)
end

function arenaCards(type)
	setTextString('card_desc', '')
	setTextString('cd1', '')
	setTextString('cd2', '')

	if type == 'goods' then
		but_group = 5

		callOnLuas('flashFX')
		removeLuaSprite('clear')
		removeLuaSprite('clearbg')
		removeLuaSprite('clearbar1')
		removeLuaSprite('clearbar2')

		setProperty('a_cds.alpha', 1)
		setProperty('a_cdt.alpha', 1)
		setProperty('a_shr.alpha', 1)
		setProperty('a_sht.alpha', 1)
		setProperty('a_hp1.alpha', 1)
		setProperty('a_hp1t.alpha', 1)
		setProperty('a_hp2.alpha', 1)
		setProperty('a_hp2t.alpha', 1)

		setTextString('a_hp1t', math.floor(getVar('fighterHP')))
		setTextString('a_hp2t', math.floor(getVar('fighter2HP')))
		setTextString('a_cdt', math.floor(getVar('cds')))
		setTextString('a_sht', getVar('shards'))

		setProperty('erazor_clock.alpha', 0)

		setTextColor('card_desc', 'white')
		setTextBorder('card_desc', 2.4, 'black')
		setTextString('card_mec', dialogTable['cardMechanic'])

		setTextString('enemy_left', dialogTable['chooseA']..' ')

		setTextString('time_u', ''); setTextString('time_d', '')
		setTextString('floor', dialogTable['floor']..' '..getVar('arenaWave')..' ')

		cancelTimer('arenaTime')
		playSound('gas', getDataFromSave('TH2L', 'sound'))
		arenaTime = 20

		for i = 1, 5 do
			setProperty('gbut'..i..'.alpha', 0)
		end

		setProperty('gcon.alpha', 0)
		setProperty('gsun.alpha', 0)

		acards = {0,0,0}
		acards[1] = getRandomInt(0,7)
		acards[2] = getRandomInt(0,7, tostring(acards[1]))
		acards[3] = getRandomInt(0,7, acards[1] ..',' .. acards[2])

		for i = 0, 2 do
			makeLuaSprite('a_card'..i, 'game_interface/arena/a'..acards[i+1], 200 + (300 * i), 200)
			setProperty('a_card'..i..'.antialiasing', false)
			setObjectCamera('a_card'..i, 'other')
			addLuaSprite('a_card'..i); setProperty('a_card'..i..'.visible', false)

			setProperty('a_card'..i..'.visible', true)
			scaleObject('a_card'..i, -1, 1, false)
			startTween('a_card'..i, 'a_card'..i..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
		end

		setObjectOrder('arena_cursor', getObjectOrder('a_card2') + 1)

	elseif type == 'bads' then
		setTextString('a_hp1t', math.floor(getVar('fighterHP')))
		setTextString('a_hp2t', math.floor(getVar('fighter2HP')))
		
		setTextColor('card_desc', 'black')
		setTextBorder('card_desc', 2.4, 'white')

		setTextString('enemy_left', dialogTable['chooseB']..' ')

		bcards = {0,0,0}
		bcards[1] = getRandomInt(0,7)
		bcards[2] = getRandomInt(0,7, tostring(bcards[1]))
		bcards[3] = getRandomInt(0,7, bcards[1] ..',' .. bcards[2])

		for i = 0, 2 do
			setProperty('a_card'..i..'.visible', false)
			acards = {0,0,0}

			makeLuaSprite('b_card'..i, 'game_interface/arena/b'..bcards[i+1], 200 + (300 * i), 200)
			setProperty('b_card'..i..'.antialiasing', false)
			setObjectCamera('b_card'..i, 'other')
			addLuaSprite('b_card'..i); setProperty('b_card'..i..'.visible', false)

			setProperty('b_card'..i..'.visible', true)
			scaleObject('b_card'..i, -1, 1, false)
			startTween('b_card'..i, 'b_card'..i..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
		end

		setObjectOrder('arena_cursor', getObjectOrder('b_card2') + 1)

		but_group = 6

	elseif type == 'threat' then

		-- esconde las cartas
		for i = 0, 2 do setProperty('b_card'..i..'.visible', false) end


		if #threats ~= 0 then -- si aun hay amenazas por spawnear
			callOnLuas('flashFX')

			playSound('ambient/arenaAnnouncer/new'..vlang, getDataFromSave('TH2L', 'dialog') * .6, 'announcerD')
			playSound('ui/arena_warn', getDataFromSave('TH2L', 'sound'), 'warn')

			canskip = false; runTimer('canskip', 3)
			but_group = 7
			threatSelect = getRandomInt(1,#threats)

			

			makeLuaSprite('warnbar', 'game_interface/arena/warnbar', 0, 0); addLuaSprite('warnbar')
			setProperty('warnbar.antialiasing', false); setObjectCamera('warnbar', 'other'); screenCenter('warnbar', 'y')
			setProperty('warnbar.scale.y', 0); doTweenY('warnbar', 'warnbar.scale', 1, .7, 'expoOut')

			makeLuaSprite('frame', 'game_interface/arena/frame', 432, 155); addLuaSprite('frame')
			setProperty('frame.antialiasing', false); setObjectCamera('frame', 'other')
			setProperty('frame.scale.x', 0); doTweenX('frame', 'frame.scale', 1, .4, 'elasticOut')
			setProperty('frame.angle', -15); doTweenAngle('frameang', 'frame', 0, .4, 'elasticOut')

			makeLuaSprite('frameimg', 'game_interface/arena/frame_'..threats[threatSelect], 432+31, 155+26); addLuaSprite('frameimg')
			setProperty('frameimg.antialiasing', false); setObjectCamera('frameimg', 'other')
			setProperty('frameimg.scale.x', 0); doTweenX('frameimg', 'frameimg.scale', 1, .4, 'elasticOut')
			setProperty('frameimg.angle', -15); doTweenAngle('frameimgang', 'frameimg', 0, .4, 'elasticOut')

			setObjectOrder('arena_cursor', getObjectOrder('frameimg') + 1)

			setTextString('enemy_left', dialogTable['newThreat']..' ')
			callOnLuas('objectFlickerFX', {'enemy_left'})
			runTimer('elflicker', 0.15, 5)

			setTextString('card_mec', dialogTable[threats[threatSelect]])
			setProperty('card_mec.alpha', 1)


			-- añade la nueva amenaza
			if threats[threatSelect] ~= 'angel' and threats[threatSelect] ~= 'doppel' then
				callOnLuas('addThreat', {threats[threatSelect], 'entity'})
			else
				callOnLuas('addThreat', {threats[threatSelect], 'enemy'})
			end
			
			
			table.remove(threats, threatSelect)

		else -- si ya estan todas
			arenaCards('close')
		end


	elseif type == 'close' then
		if but_group == 7 then
			removeLuaSprite('warnbar'); removeLuaSprite('frame'); removeLuaSprite('frameimg')
		end

		but_group = 0

		setTextString('card_mec', '')

		setProperty('a_cds.alpha', 0)
		setProperty('a_cdt.alpha', 0)
		setProperty('a_shr.alpha', 0)
		setProperty('a_sht.alpha', 0)
		setProperty('a_hp1.alpha', 0)
		setProperty('a_hp1t.alpha', 0)
		setProperty('a_hp2.alpha', 0)
		setProperty('a_hp2t.alpha', 0)

		setTextString('floor', '')

		doTweenAlpha('camHUD', 'camHUD', 1, 0.4)
		doTweenAlpha('blackrec', 'blackrec', 0, 0.4)
		-- texts
		setObjectCamera('time_d', 'hud')
		setObjectCamera('time_u', 'hud')
		setObjectCamera('enemy_left', 'hud')
		-- arena cursor

		setVar('arenaEnemies', 6)
		callOnLuas('arenaCrush')
		setVar('stopGame', false)
		setProperty('arena_cursor.visible', false)
		runTimer('arenaTime', .1)

		if getVar('enemyPoison') then
			runTimer('arenaPoison', 2, 99)
		end

		if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
			callOnLuas('visibleBtn', {1})
		end

	end
end

function loadCard(type, n)
	if type == 'a' then
		if acards[n] == 0 then
			setVar('extraDmg', 1.5)
		elseif acards[n] == 1 then
			if getVar('fighterHP') ~= 0 then
				setVar('fighterHP', getVar('fighterMaxHP'))
			end

			if getVar('fighter2HP') ~= 0 then
				setVar('fighter2HP', getVar('fighter2MaxHP'))
			end
			playSound('heal', getDataFromSave('TH2L', 'sound'))
		elseif acards[n] == 2 then
			setVar('absortion', true)
		elseif acards[n] == 3 then
			setVar('healing', true)
		elseif acards[n] == 4 then
			setVar('enemyPoison', true)
		elseif acards[n] == 5 then
			setVar('switchExtraDmg', true)
		elseif acards[n] == 6 then
			setVar('switchDmg', true)
		elseif acards[n] == 7 then
			callOnLuas('onItemUsed', {'juice', 1})
		end

	elseif type == 'b' then
		if bcards[n] == 0 then
			arenaTime = 12
		elseif bcards[n] == 1 then
			setVar('patternDiff', getVar('patternDiff') + 1)
			callOnLuas('hitPattern', {getVar('patternDiff')})
		elseif bcards[n] == 2 then
			setVar('fighterHP', getVar('fighterHP') / 2)
			setVar('fighter2HP', getVar('fighter2HP') / 2)
		elseif bcards[n] == 3 then
			loadCard('b', getRandomInt(0,7,'3'))
		elseif bcards[n] == 4 then
			setVar('enemyExtraHP', 30)
		elseif bcards[n] == 5 then
			setVar('enemyDMG', 4)
		elseif bcards[n] == 6 then
			setVar('enemyHeal', true)
		elseif bcards[n] == 7 then
			setProperty('blindfx.visible', true)
		end	
	end
end

function arenaCrush()
	if getVar('arenaEnemies') > 0 then
		arenaTime = arenaTime + 5
		setTextString('enemy_left', getVar('arenaEnemies')..' '..dialogTable['eLeft']..' ')
		callOnLuas('objectFlickerFX', {'enemy_left'})
		runTimer('elflicker', 0.15, 5)
	end
end

function onUpdate(elapsed)

	if loadedSongName == 'arena' and not getVar('stopArena') then

		if getProperty('arena_cursor.visible') == true then
			if getProperty('vocals.volume') == 0 and getVar('arenaWave') ~= 2 then
				setProperty('vocals.volume', getDataFromSave('TH2L', 'music'))
				setProperty('inst.volume', 0)
			end

			if getDataFromSave('TH2L', 'device') ~= 'gamepad' then
				setProperty('arena_cursor.x', getMouseX('other'))
				setProperty('arena_cursor.y', getMouseY('other'))
			else

				if gamepadPressed(0, 'LEFT_STICK_CLICK') or gamepadPressed(0, 'RIGHT_STICK_CLICK') or gamepadPressed(0, 'LEFT_TRIGGER') or gamepadPressed(0, 'RIGHT_TRIGGER') then
					elapsed = elapsed * 1.6
				end

				if gamepadPressed(0, 'DPAD_RIGHT') or gamepadPressed(0, 'LEFT_STICK_DIGITAL_RIGHT') and getProperty('arena_cursor.x') < 1255 then
					setProperty('arena_cursor.x', getProperty('arena_cursor.x')+(730*elapsed))
				end

				if gamepadPressed(0, 'DPAD_LEFT') or gamepadPressed(0, 'LEFT_STICK_DIGITAL_LEFT') and getProperty('arena_cursor.x') > 0 then
					setProperty('arena_cursor.x', getProperty('arena_cursor.x')-(730*elapsed))
				end

				if gamepadPressed(0, 'DPAD_DOWN') or gamepadPressed(0, 'LEFT_STICK_DIGITAL_DOWN') and getProperty('arena_cursor.y') < 695 then
					setProperty('arena_cursor.y', getProperty('arena_cursor.y')+(620*elapsed))
				end

				if gamepadPressed(0, 'DPAD_UP') or gamepadPressed(0, 'LEFT_STICK_DIGITAL_UP') and getProperty('arena_cursor.y') > 0 then
					setProperty('arena_cursor.y', getProperty('arena_cursor.y')-(620*elapsed))
				end
			end




			if not getDataFromSave('TH2L', 'reducedmove') and getVar('arenaWave') ~= 2 then
				setProperty('cd1.x', getRandomFloat(-8,2))
				setProperty('cd1.y', getProperty('card_desc.y') + getRandomFloat(-8,2))
				setProperty('cd2.x', getRandomFloat(-2,8))
				setProperty('cd2.y', getProperty('card_desc.y') + getRandomFloat(-2,8))
				setProperty('card_mec.x', getRandomInt(-1,1,'0'))
				setProperty('card_mec.y', 600 + getRandomInt(-1,1,'0'))
			end

			if getProperty('erazor_clock.alpha') == 1 then
				doTweenX('erazor_clockx', 'erazor_clock', getProperty('arena_cursor.x') - 60, 9, 'expoOut')
				doTweenY('erazor_clocky', 'erazor_clock', getProperty('arena_cursor.y') - 60, 9, 'expoOut')

				if mouseOverlaps('erazor_clock') then
					callOnLuas('flashFX')
					playSound('beam-old', getDataFromSave('TH2L', 'sound'))

					setVar('stopArena', true)
					
					addLuaScript('assets/modpack/scripts/thwl/thwl-end')
					callOnLuas('endingType', {'finish'})
				end
			end

			if but_group < 3 then -- deactivate bomb

				for i = 1, 5 do
					if getProperty('gsun.animation.name') ~= 'take' and mouseOverlaps('gbut'..i) and getProperty('gbut'..i..'.animation.name') == 'idle' then
						if mousePressed() or gamepadPressed(0, 'A') then
							playSound('e-bomb_but', getDataFromSave('TH2L', 'sound'), 'ebombbut')
							setSoundPitch('ebombbut', 1 + (buttoms / 10))

							--

							playAnim('gbut'..i, 'anim', true)
							doTweenY('ygbut'..i, 'gbut'..i, getProperty('gbut'..i..'.y')+15, .4, 'elasticOut')

							scaleObject('gbut'..i, .9, .9, false)
							startTween('gbut'..i, 'gbut'..i..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
							buttoms = buttoms + 1
						end
					end

					if mouseOverlaps('gsun') and getProperty('gsun.alpha') == 1 then
						if mouseClicked() or gamepadJustPressed(0, 'A') then
							scaleObject('gsun', 1.42, 1.42, false)
							startTween('gsun', 'gsun.scale', {x = 1.3, y = 1.3}, 0.6, {ease = 'expoOut'})

							playAnim('gsun', 'take', true)
							playSound('pop', getDataFromSave('TH2L', 'sound'), 'pop')
							setSoundPitch('pop', getRandomFloat(1,1.4))
						end
					end

					if getProperty('gsun.animation.name') == 'take' then
						if mousePressed() or gamepadPressed(0, 'A') then
							setProperty('gsun.angle', getRandomFloat(-1,1))
							setProperty('gsun.x', getProperty('arena_cursor.x') - 30); setProperty('gsun.y', getProperty('arena_cursor.y') - 30)
						end

						if mouseReleased() or gamepadReleased(0, 'A') then
							playAnim('gsun', 'sun', true)
							startTween('gsun', 'gsun.scale', {x = 1, y = 1}, .3, {ease = 'elasticOut'})

							if mouseOverlaps('gcon') and getProperty('gsun.alpha') == 1 and getProperty('gsun.animation.name') == 'sun' then
								setProperty('gsun.alpha', 0)

								playAnim('gcon', 'anim', true)
								doTweenY('ygcon', 'gcon', getProperty('gcon.y')+15, .4, 'elasticOut')

								scaleObject('gcon', .9, .9, false)
								startTween('gcon', 'gcon.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
								callOnLuas('gcon', {'gbut'..i})

								playSound('inventory', getDataFromSave('TH2L', 'sound'), 'inventory')
								setSoundPitch('inventory', getRandomFloat(1, 1.1))

								buttoms = buttoms + 1
							end
						end
					end

					if buttoms == 6 then
						callOnLuas('flashFX')

						playSound('rankup', getDataFromSave('TH2L', 'sound'))
						playSound('e-bomb_close', getDataFromSave('TH2L', 'sound'))

						but_group = but_group + 1

						if but_group == 3 then arenaCleared()
						else arenaRandomize() end
					end
				end



			elseif but_group == 5 then -- good cards
				for i = 0, 2 do
					if mouseOverlaps('a_card'..i) and getProperty('a_card'..i..'.scale.x') < 1.02 then
						playSound('card', getDataFromSave('TH2L', 'sound'), 'ebombscroll')
						setSoundPitch('ebombscroll', 1.8 + getRandomFloat(-0.1, 0.1))

						setProperty('a_card'..i..'.angle', -5)
						doTweenAngle('ang_a_card'..i, 'a_card'..i, 0, 0.3, 'elasticOut')
						scaleObject('a_card'..i, 1.15, 1.15, false)
						startTween('a_card'..i, 'a_card'..i..'.scale', {x = 1.1, y = 1.1}, 0.3, {ease = 'elasticOut'})
						card_desc = 'acard'..acards[i+1]
						setTextString('card_desc', dialogTable[card_desc])

						if getVar('arenaWave') ~= 2 then
							setTextString('cd1', dialogTable[card_desc])
							setTextString('cd2', dialogTable[card_desc])
						end

					elseif not mouseOverlaps('a_card'..i) and getProperty('a_card'..i..'.scale.x') > 1.08 then
						setProperty('a_card'..i..'.angle', 5)
						doTweenAngle('ang_a_card'..i, 'a_card'..i, 0, 0.4, 'elasticOut')
						startTween('a_card'..i, 'a_card'..i..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})

					end

					if not getDataFromSave('TH2L', 'reducedmove') and getVar('arenaWave') ~= 2 then
						setProperty('a_card'..i..'.x', 200 + (300 * i) + getRandomFloat(-1,1))
						setProperty('a_card'..i..'.y', 200 + getRandomFloat(-1,1))
					end

					if (mouseClicked() or gamepadJustPressed(0, 'A')) and mouseOverlaps('a_card'..i) then
						but_group = 6
						loadCard('a', i + 1); arenaCards('bads')
					end
				end

			elseif but_group == 6 then -- bad cards
				for i = 0, 2 do
					if mouseOverlaps('b_card'..i) and getProperty('b_card'..i..'.scale.x') < 1.02 then
						playSound('card', getDataFromSave('TH2L', 'sound'), 'ebombscroll')
						setSoundPitch('ebombscroll', 1.4 + getRandomFloat(-0.1, 0.1))

						setProperty('b_card'..i..'.angle', -5)
						doTweenAngle('ang_b_card'..i, 'b_card'..i, 0, 0.3, 'elasticOut')
						scaleObject('b_card'..i, 1.15, 1.15, false)
						startTween('b_card'..i, 'b_card'..i..'.scale', {x = 1.1, y = 1.1}, 0.3, {ease = 'elasticOut'})

						card_desc = 'bcard'..bcards[i+1]
						setTextString('card_desc', dialogTable[card_desc])

						if getVar('arenaWave') ~= 2 then
							setTextString('cd1', dialogTable[card_desc])
							setTextString('cd2', dialogTable[card_desc])
						end

					elseif not mouseOverlaps('b_card'..i) and getProperty('b_card'..i..'.scale.x') > 1.08 then
						setProperty('b_card'..i..'.angle', 5)
						doTweenAngle('ang_b_card'..i, 'b_card'..i, 0, 0.4, 'elasticOut')
						startTween('b_card'..i, 'b_card'..i..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})

					end

					if not getDataFromSave('TH2L', 'reducedmove') and getVar('arenaWave') ~= 2 then
						setProperty('b_card'..i..'.x', 200 + (300 * i) + getRandomFloat(-1,1))
						setProperty('b_card'..i..'.y', 200 + getRandomFloat(-1,1))
					end

					if (mouseClicked() or gamepadJustPressed(0, 'A')) and mouseOverlaps('b_card'..i) then
						arenaCards('threat')
						loadCard('b', i + 1);
					end
				end

			elseif but_group == 7 then
				setProperty('frameimg.x', 463 + getRandomFloat(-1,1))
				setProperty('frameimg.y', 181 + getRandomFloat(-1,1))
				setProperty('frameimg.alpha', getRandomFloat(1,.9))

				if (mouseClicked() or gamepadJustPressed(0, 'A')) and canskip then
					arenaCards('close')
				end
			end
		end
		

		
		if not getDataFromSave('TH2L', 'reducedmove') then
			if getVar('arenaWave') < 3 and getVar('stopGame') then return end
			local force = {
				x = getRandomInt(-1,1,'0') * ((35 - arenaTime) * 0.08),
				y = getRandomInt(-1,1,'0') * ((35 - arenaTime) * 0.08),
			}
			setProperty('time_d.x', 555 + force.x); setProperty('time_d.y', 59 + force.y)
			local force = {
				x = getRandomInt(-1,1,'0') * ((35 - arenaTime) * 0.08),
				y = getRandomInt(-1,1,'0') * ((35 - arenaTime) * 0.08),
			}
			setProperty('time_u.x', 635 + force.x); setProperty('time_u.y', 59 + force.y)
			setProperty('floor.x', 10 + getRandomFloat(-1,1)); setProperty('floor.y', 59 + getRandomFloat(-1,1))
			setProperty('enemy_left.x', 10 + getRandomFloat(-1,1)); setProperty('enemy_left.y', 32 + getRandomFloat(-1,1))
			setProperty('camHUD.x', getRandomFloat(-1,1))
			setProperty('camHUD.y', getRandomFloat(-1,1))

		else
			setProperty('time_d.x', 555); setProperty('time_u.x', 635)
		end
		

	end

end






function onTimerCompleted(tag)
	if tag == 'switches' and getTextString('txt_nums') ~= tostring(getVar('switches')) and songName ~= 'PRACTICE' and order ~= 'switch' then
		if getVar('characterActive') ~= 'singer' and not getDataFromSave('TH2L', 'mobile') then
			setTextString('txt_nums', getVar('switches'))
			cancelTween('switch-an')
			setProperty('btn_switch.angle', 20);
			doTweenAngle('switch-an', 'btn_switch', 0, .6, 'elasticInOut')

			playAnim('anim_switch', 'anim')

			runTimer('switchFlick', .2)
			callMethod('btn_switch.setColorTransform', {1, 1, 1, getProperty('btn_switch.alpha'), 180, 213, 255, 0})
		end
	end

	if tag == 'switchFlick' and getVar('characterActive') ~= 'singer' then
		callMethod('btn_switch.setColorTransform', {1, 1, 1, getProperty('btn_switch.alpha'), 0, 0, 0, 0})
	end



	if tag == 'canskip' then canskip = true end


	if tag == 'btn_specialflick' then
		callMethod('active_special.setColorTransform', {1, 1, 1, getProperty('active_special.alpha'), 255, 255, 255, 0})
		runTimer('btn_specialflick2', .1)
	end

	if tag == 'btn_specialflick2' then
		callMethod('active_special.setColorTransform', {1, 1, 1, getProperty('active_special.alpha'), 0, 0, 0, 0})
	end

	if tag == 'acards' then
		arenaCards('goods')
	end

	if tag == 'elflicker' then
		callOnLuas('objectFlickerFX', {'enemy_left'})
	end

	if tag == 'arenaTime' and getVar('arenaWave') > 1 and but_group < 4 and not getVar('stopArena') then
		arenaTime = arenaTime - 1

		if arenaTime < 10 and arenaTime > 0 then
			playSound('arenaBomb', getDataFromSave('TH2L', 'sound'), 'arenaBomb')
			setSoundPitch('arenaBomb', 1 + ((9 - arenaTime) * 0.06))

			setProperty('time_d.color', 0xFF0000)
			setProperty('time_u.color', 0xFF0000)
			doTweenColor('time_dc', 'time_d', 'FFFFFF', 0.5, 'expoOut')
			doTweenColor('time_uc', 'time_u', 'FFFFFF', 0.5, 'expoOut')
		end

		if math.floor(arenaTime % 100 / 10)..' ' ~= getTextString('time_d') then
			setTextString('time_d', math.floor(arenaTime % 100 / 10)..' ')
			scaleObject('time_d', .7, 1.3, false)
			startTween('time_d', 'time_d.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
		end

		if math.floor(arenaTime % 10)..' ' ~= getTextString('time_u') then
			setTextString('time_u', math.floor(arenaTime % 10)..' ')
			scaleObject('time_u', .7, 1.3, false)
			startTween('time_u', 'time_u.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
		end

		if arenaTime == 0 then
			callOnLuas('flashFX')
			playSound('beam-old', getDataFromSave('TH2L', 'sound'))
			
			addLuaScript('assets/modpack/scripts/thwl/thwl-end')
			callOnLuas('endingType', {'finish'})
		end

		runTimer('arenaTime', 1)
	end


	if tag == 'hpbar_red' then
		if not getVar('fighterSing') then
			if getVar(getVar('characterActive')..'HP') < (getVar(getVar('characterActive')..'MaxHP') / 2) then
				setProperty('hp_player.color', 0xFF0000)
				setProperty('txt_hp.color', 0xFF0000)
			end
		else
			if getVar('fighterHP') < (getVar('fighterMaxHP') / 2) then
				setProperty('hp_player.color', 0xFF0000)
				setProperty('txt_hp.color', 0xFF0000)
			end
		end

		runTimer('hpbar_white', 0.07)
	end

	if tag == 'hpbar_white' then
		setProperty('hp_player.color', 0xFFFFFF)
		setProperty('txt_hp.color', 0xFFFFFF)
		runTimer('hpbar_red', 0.1)
	end

	if tag == 'fight3anim_1' then runTimer('fight3anim_1', 0.5)

		if getVar('characterActive') == 'fighter' and getVar('fighterBar') == 10 then
			if getProperty('fight3_anim.alpha') == 0 then
				doTweenAlpha('fight3anim', 'fight3_anim', hudPos.alpha, 0.4, 'sineInOut')
			else doTweenAlpha('fight3anim', 'fight3_anim', 0, 0.4, 'sineInOut')
			end
		end

	end
end




function onTweenCompleted(tag)

	if tag == 'overkill1' then
		doTweenAlpha('overkill2', 'overkill', 0, 1, 'sineInOut')
	elseif tag == 'overkill2' then
		doTweenAlpha('overkill1', 'overkill', 1, 1, 'sineInOut')
	end

	if tag == 'ordersquare' then
		setProperty('ordersquare.angle', 0)
		doTweenAngle('ordersquare', 'ordersquare', 360, 5)
	end
	if tag == 'enemyDeco' then
		setProperty('enemyDeco.angle', 0)
		doTweenAngle('enemyDeco', 'enemyDeco', 180, 2)
	end

	if tag == 'splash2a'..splashThing then
		for i = 0, splashThing do
			removeLuaSprite('splash0'..i); removeLuaSprite('splash1'..i); removeLuaSprite('splash2'..i); removeLuaSprite('splash3'..i)
		end
	end
end



function animInfo(name)
	if name == 'switchBlock' then
		setProperty('camHUD.angle', getRandomInt(-1,1))
		doTweenAngle('camHUDang', 'camHUD', 0, 1, 'elasticOut')
		setProperty('camHUD.zoom', 1.05)
		doTweenZoom('camHUDzoom', 'camHUD', 1, 0.6, 'backOut')


		if order ~= 'switch' and songName ~= 'PRACTICE' then
			setTextString('txt_nums', getVar('switches'))
		end

		if getVar('switches') == 0 then
			setProperty('btn_switch.color', 0x666666)
		end

		if getVar('coopMode') then
			setProperty('btn_switch.angle', -360)
			doTweenAngle('switch-an', 'btn_switch', 0, 1, 'expoOut')
		end
	end
end

function onSpawnNote(note)
	if color == 0xFFFFFF then
		setPropertyFromGroup('notes', 0, 'color', 0xC9C9C9)
	else
		setPropertyFromGroup('notes', 0, 'color', notecolor)
	end
end

function onSplashAnim(splashID)

	if getDataFromSave('TH2L', 'reducedfx') then return end

	makeLuaSprite('splash0'..splashID, 'textures/circle', hudPos.x[splashID + 1], hudPos.y)
	setObjectCamera('splash0'..splashID, 'hud')
	addLuaSprite('splash0'..splashID, true)

	doTweenAlpha('splash0a'..splashID, 'splash0'..splashID, 0, 0.5, 'circOut')

	for i = 1, 4 do
		makeLuaSprite('splash'.. i ..''..splashID, 'textures/'..texture, hudPos.x[splashID + 1], hudPos.y)
		setObjectCamera('splash'.. i ..''..splashID, 'hud')
		addLuaSprite('splash'.. i ..''..splashID, true)

		doTweenAlpha('splash'..i..'a'..splashID, 'splash'.. i ..''..splashID, 0, 0.5, 'circOut')
	end

	if color ~= 0xFFFFFF then
		for i = 0, 4 do
			setProperty('splash'.. i ..''..splashID..'.color', color)
			setBlendMode('splash'.. i ..''..splashID, 'add')
		end
	end

	startTween('splash0s'..splashID, 'splash0'..splashID..'.scale', {x = 1.4, y = 1.4}, 0.4, {ease = 'circOut'})

	for i = 1, 4 do
		startTween('splash'..i..'s'..splashID, 'splash'..i..splashID..'.scale', {x = 0, y = 0}, .5, {ease = 'sineIn'})
		startTween('splash'..i..'x'..splashID, 'splash'..i..splashID, {x = hudPos.x[splashID + 1] + getRandomFloat(-70, 70), y = hudPos.y + getRandomInt(-70, 70)}, .3, {ease = 'circOut'})
	end

	--splashThing = splashThing + 1
end


function rankPoints(points, name, color)

	if loadedSongName == 'practice' then return end

	if color == nil then color = 0xFFFFFF end
	if not getProperty('overkill.visible') then details.ranks[8] = 'C+' end

	if getTextString('style') ~= details.ranks[getVar('rank')+1]..' ' then
		if getTextString('style') ~= '? ' and getTextString('style') == (details.ranks[getVar('rank')] or '?')..' ' then
			playAnim('anim_rank', 'anim')
			playSound('rankup', .5 * getDataFromSave('TH2L', 'sound'), 'rankup')
			setSoundPitch('rankup', getRandomFloat(.95, 1.05))
		end

		setProperty('style.alpha', 0); doTweenAlpha('stylea', 'style', 1, .5, 'expoOut')

		scaleObject('style', 1.4, 1.4, false); startTween('styles', 'style.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
		scaleObject('sdw_style', 1.4, 1.4, false); startTween('sdw_styles', 'sdw_style.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

		setTextString('style', details.ranks[getVar('rank')+1]..' ')
		setTextString('sdw_style', details.ranks[getVar('rank')+1]..' ')
	end

	scaleObject('rankBg', (1+(.03*points)) * gScale, (1+(.03*points)) * gScale, false)
	startTween('rankBgs', 'rankBg.scale', {x = gScale, y = gScale}, .5, {ease = 'expoOut'})

	scaleObject('overkill', (1+(.03*points)) * gScale, (1+(.03*points)) * gScale, false)
	startTween('overkills', 'overkill.scale', {x = gScale, y = gScale}, .5, {ease = 'expoOut'})

	if name ~= '' then
		if dialogTable[name] ~= getTextString('style3') then
			--
			setProperty('style0.color', getProperty('style1.color'))
			setTextString('style0', getTextString('style1')); cancelTween('style0y'); cancelTween('style0a')
			setProperty('style0.y', 504 + (24 * 1))
			doTweenY('style0y', 'style0', 504 + (24 * 0), .4, 'expoOut')
			setProperty('style0.alpha', .3); doTweenAlpha('style0a', 'style0', 0, 0.4, 'expoOut')

			--
			setProperty('style1.color', getProperty('style2.color'))
			setTextString('style1', getTextString('style2')); cancelTween('style1y'); cancelTween('style1a')
			setProperty('style1.y', 504 + (24 * 2)); doTweenY('style1y', 'style1', 504 + (24 * 1), .4, 'expoOut')
			setProperty('style1.alpha', .6); doTweenAlpha('style1a', 'style1', 0.3, 0.4, 'expoOut')
			
			--
			setProperty('style2.color', getProperty('style3.color'))
			setTextString('style2', getTextString('style3')); cancelTween('style2y'); cancelTween('style2a')
			setProperty('style2.y', 504 + (24 * 3)); doTweenY('style32y', 'style2', 504 + (24 * 2), .4, 'expoOut')
			setProperty('style2.alpha', .9); doTweenAlpha('style2a', 'style2', .6, .4, 'expoOut')
			
			--
			setProperty('style3.color', color)
			cancelTween('style3y'); cancelTween('style3a')
			setProperty('style3.y', 504 + (24 * 4)); doTweenY('style3y', 'style3', 504 + (24 * 3), .4, 'expoOut')
			setProperty('style3.alpha', 0); doTweenAlpha('style3a', 'style3', .9, .4, 'expoOut')
			
		end

		scaleObject('style3', 1.1, 1.1, false)
		startTween('style3scale', 'style3.scale', {x = 1, y =1}, 1, {ease = 'expoOut'})

		setTextString('style3', dialogTable[name])
	end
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




function newUI(tag, image, x, y)
	makeLuaSprite(tag, 'game_interface/'..image, x, y); addLuaSprite(tag)
	scaleObject(tag, gScale, gScale, true); setObjectCamera(tag, 'hud')
	setProperty(tag .. '.antialiasing', true)

	txtorder = getObjectOrder(tag)
end

function makeUI(tag, image, name, x, y)
	makeAnimatedLuaSprite(tag, image, x, y); addLuaSprite(tag)
	addAnimationByPrefix(tag, name, name); setObjectCamera(tag, 'hud')
	scaleObject(tag, gScale, gScale, true)
	setProperty(tag .. '.antialiasing', true)

	txtorder = getObjectOrder(tag)
end

function makeTxt(tag, text, width, size, x, y)
	makeLuaText(tag, text, width, x, y); addLuaText(tag); setProperty(tag .. '.antialiasing', true)
	setObjectCamera(tag, 'hud'); setTextSize(tag, size)
	setTextBorderQuality(tag, 0.3)

	setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
end

function mouseOverlaps(obj)
    mX = getProperty('arena_cursor.x')+8
    mY = getProperty('arena_cursor.y')+8
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
end