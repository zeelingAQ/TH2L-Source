function onCreate()
	dialog = getSortedCSV('dialogs/tutorial.csv', getDataFromSave('TH2L', 'language'))

	makeLuaSprite('tutoBG', '', 0, 600); addLuaSprite('tutoBG'); setProperty('tutoBG.alpha', 0)
	makeGraphic('tutoBG', 0, 0, '000000'); setObjectCamera('tutoBG', 'other')

	makeLuaText('tutoDialog', '', screenWidth, 0, 600-5); addLuaText('tutoDialog'); setTextSize('tutoDialog', 24)
	setObjectCamera('tutoDialog', 'other'); setTextFont('tutoDialog', 'righteous.ttf')

	makeLuaText('tutoTask', '', screenWidth, 0, 600-5); addLuaText('tutoTask'); setTextSize('tutoTask', 24)
	setObjectCamera('tutoTask', 'other'); setTextFont('tutoTask', 'righteous.ttf')
	
	timing = {
		es = {
			class1 = {2.5, 3, 2, 4, 0, 5, 3, 2.3, 3.8, 2.7, 3, 3, 2.2, 3, 99},
			class2 = {2.3, 4.5, 2, 2.3, 3, 3.5, 0, 2, 5, 0, 1.3, 2.3, 4, 99},
			class3 = {2.5, 3, 2, 2, 0, 3, 0, 3.5, 4.4, 2.5, 4, 6, 0, 1, 5, 99},
			class4 = {2.5, 4.5, 2.3, 4, 0, 3.5, 2, 3.5, 3, 3, 0, 99},
		},
	}

	lang = getDataFromSave('TH2L', 'language')
	tutostage = 1

	switchcount = 0
end






function onTimerCompleted(tag)
	if tag == 'class1' then
		classid = 1
		tutostage = 0

		if getVar('characterActive') == 'singer' then
			callOnLuas('onSwitch')
		end

		setVar('disableSwitch', true)
		setVar('disableBasic', true)
		setVar('disableSec', true)

		playSound('ambient/tutorial/1class-0', getDataFromSave('TH2L', 'dialogs'), 'class')
		setTextString('tutoDialog', dialog['1class-0'])

		runTimer('hidetxt', timing.es.class1[1]-.1)
		runTimer('classtxt1', timing.es.class1[1])
		classtxt = 1

		runTimer('showtxt', .01)

		notecount = 0
		switchcount = 0
		basiccount = 0
	end



	if tag == 'class2' then
		classid = 2
		tutostage = 0

		if getVar('characterActive') == 'singer' then
			callOnLuas('onSwitch')
		end

		setVar('disableSwitch', true)
		setVar('disableBasic', true)
		setVar('disableSec', true)
		setVar('disablePBlock', true)

		playSound('ambient/tutorial/2class-0', getDataFromSave('TH2L', 'dialogs'), 'class')
		setTextString('tutoDialog', dialog['2class-0'])

		runTimer('hidetxt', timing.es.class2[1]-.1)
		runTimer('classtxt1', timing.es.class2[1])
		classtxt = 1

		runTimer('showtxt', .01)

		blockcount = 0
		perfectcount = 0
	end


	if tag == 'class3' then
		setVar('fighterBar', 0)
		callOnLuas('specialBtnAnim')

		classid = 3
		tutostage = 0

		if getVar('characterActive') == 'singer' then
			callOnLuas('onSwitch')
		end

		setVar('disableSwitch', true)
		setVar('disableBasic', true)
		setVar('disableSec', true)

		playSound('ambient/tutorial/3class-0', getDataFromSave('TH2L', 'dialogs'), 'class')
		setTextString('tutoDialog', dialog['3class-0'])

		runTimer('hidetxt', timing.es.class3[1]-.1)
		runTimer('classtxt1', timing.es.class3[1])
		classtxt = 1

		runTimer('showtxt', .01)

		basiccount = 0
		seccount = 0
		cancelcount = 0
	end


	if tag == 'class4' then
		setVar('fighterBar', 0)
		callOnLuas('specialBtnAnim')
		classid = 4
		tutostage = 0

		setVar('disableBasic', true)
		setVar('disableSec', true)

		playSound('ambient/tutorial/4class-0', getDataFromSave('TH2L', 'dialogs'), 'class')
		setTextString('tutoDialog', dialog['4class-0'])

		runTimer('hidetxt', timing.es.class4[1]-.1)
		runTimer('classtxt1', timing.es.class3[1])
		classtxt = 1

		runTimer('showtxt', .01)

		switchblockcount = 0
	end





	if tag == 'classtxt1' then
		classtxt = classtxt + 1

		if classid == 1 then

			if timing.es.class1[classtxt] == 0 then
				setTextString('tutoDialog', '')

				tutostage = 1
				setVar('disableSwitch', false)

				setTextString('tutoTask', dialog['1task-0']..' <'..(getDataFromSave('TH2L', 'key_switch') or 'SPACE')..'>')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return

			elseif classtxt == 7 then
				setVar('disableSwitch', false)
				callOnLuas('onSwitch')
				setVar('disableSwitch', true)

			elseif classtxt == 9 then
				setVar('fighterHP', 11)

			elseif classtxt == 12 then
				setVar('disableSwitch', false)
				callOnLuas('onSwitch')
				setVar('disableSwitch', true)
				setVar('disableBasic', false)

			elseif timing.es.class1[classtxt] == 99 then
				setDataFromSave('TH2L', 'check_class'..classid, true)
				runTimer('openState', .1)

				return
			end

		elseif classid == 2 then

			if timing.es.class2[classtxt] == 0 and tutostage == 0 then

				setTextString('tutoDialog', '')

				tutostage = 1

				setTextString('tutoTask', dialog['2task-0']..' <'..(getDataFromSave('TH2L', 'key_block') or 'CONTROL')..'> (0/5)')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return

			elseif timing.es.class2[classtxt] == 0 and tutostage == 2 then

				setTextString('tutoDialog', '')

				setVar('disablePBlock', false)

				tutostage = 3

				setTextString('tutoTask', dialog['2task-1']..' (0/5)')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return

			elseif timing.es.class2[classtxt] == 99 then
				setDataFromSave('TH2L', 'check_class'..classid, true)
				runTimer('openState', .1)

				return
			end


		elseif classid == 3 then

			if timing.es.class3[classtxt] == 0 and tutostage == 0 then
				setVar('disableBasic', false)

				setTextString('tutoDialog', '')

				tutostage = 1

				setTextString('tutoTask', dialog['3task-0']..' <'..(getDataFromSave('TH2L', 'key_basic') or 'Z')..'> (0/4)')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return

			elseif timing.es.class3[classtxt] == 0 and tutostage == 1 then
				setVar('disableSec', false)

				setTextString('tutoDialog', '')

				setTextString('tutoTask', dialog['3task-1']..' <'..(getDataFromSave('TH2L', 'key_sec') or 'X')..'> (0/2)')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return

			elseif timing.es.class3[classtxt] == 0 and tutostage == 2 then
				tutostage = 3

				setVar('disableBasic', false)
				setVar('disableSec', false)

				setTextString('tutoDialog', '')

				setTextString('tutoTask', dialog['3task-2']..' (0/8)')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return

			elseif timing.es.class3[classtxt] == 99 then
				setDataFromSave('TH2L', 'check_class'..classid, true)
				runTimer('openState', .1)

				return
			end

		elseif classid == 4 then

			if timing.es.class4[classtxt] == 0 and tutostage == 0 then
				setTextString('tutoDialog', '')

				tutostage = 1

				setTextString('tutoTask', dialog['4task-0']..' <'..(getDataFromSave('TH2L', 'key_switch') or 'SPACE')..'>')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return

			elseif timing.es.class4[classtxt] == 0 and tutostage == 2 then
				setTextString('tutoDialog', '')

				switchblockcount = 0
				tutostage = 3

				setTextString('tutoTask', dialog['4task-1']..' (0/5)')
				scaleObject('tutoTask', 1.1, 1.1, false)
				startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
				playSound('ui/select', getDataFromSave('TH2L', 'sound'))

				return
			end

		end

		setTextString('tutoDialog', dialog[classid..'class-'..classtxt-1])
		runTimer('hidetxt', timing.es['class'..classid][classtxt]-.16)
		runTimer('classtxt1', timing.es['class'..classid][classtxt])

		runTimer('showtxt', .01)
	end








	if tag == 'showtxt' then -- animacion del texto
		makeGraphic('tutoBG', getProperty('tutoDialog.width')+10, 32, '000000')
		screenCenter('tutoBG', 'x')

		doTweenY('tdy', 'tutoDialog', 600, .3, 'expoOut')
		doTweenAlpha('tda', 'tutoDialog', 1, .3, 'expoOut')

		doTweenY('tby', 'tutoDialog', 600, .3, 'expoOut')
		doTweenAlpha('tba', 'tutoBG', .5, .3, 'expoOut')
	end

	if tag == 'hidetxt' then -- animacion del texto
		doTweenY('tdy', 'tutoDialog', 600+10, .1, 'expoIn')
		doTweenAlpha('tda', 'tutoDialog', 0, .1, 'expoIn')

		doTweenY('tby', 'tutoDialog', 600+10, .1, 'expoIn')
		doTweenAlpha('tba', 'tutoBG', 0, .1, 'expoIn')
	end

	if tag == 'openState' then
		playAnim('enemy', 'idle', true)
		playAnim('fighter', 'idle', true)
		playAnim('singer', 'idle', true)
		classid = 0
		tutostage = 0
		classtxt = 0
		setVar('fighterHP', getVar('fighterMaxHP'))
	end




	if tag == 'class1thing' then
		playSound('ambient/tutorial/1class-1', getDataFromSave('TH2L', 'dialogs'), 'class')
	end

	if tag == 'class2thing_1' then
		playSound('ambient/tutorial/2class-1', getDataFromSave('TH2L', 'dialogs'), 'class')
	end

	if tag == 'class2thing_2' then
		playSound('ambient/tutorial/2class-2', getDataFromSave('TH2L', 'dialogs'), 'class')
	end

	if tag == 'class3thing_1' then
		playSound('ambient/tutorial/3class-1', getDataFromSave('TH2L', 'dialogs'), 'class')
	end

	if tag == 'class3thing_2' then
		playSound('ambient/tutorial/3class-2', getDataFromSave('TH2L', 'dialogs'), 'class')
	end

	if tag == 'class3thing_3' then
		playSound('ambient/tutorial/3class-3', getDataFromSave('TH2L', 'dialogs'), 'class')
	end

	if tag == 'class4thing' then
		playSound('ambient/tutorial/4class-1', getDataFromSave('TH2L', 'dialogs'), 'class')
	end





	if tag == 'countblock' and classid == 2 and tutostage == 1 then
		blockcount = blockcount + 1
		setTextString('tutoTask', dialog['2task-0']..' <'..(getDataFromSave('TH2L', 'key_block') or 'CONTROL')..'> ('..blockcount..'/5)')
		scaleObject('tutoTask', 1.1, 1.1, false)
		startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

		if blockcount == 5 then
			tutostage = 2
			runTimer('class2thing_1', .5)
			runTimer('classtxt1', .5)
			startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
		end
	end


	if tag == 'countpblock' and classid == 2 then
		perfectcount = perfectcount + 1
		setTextString('tutoTask', dialog['2task-1']..' ('..perfectcount..'/5)')
		scaleObject('tutoTask', 1.1, 1.1, false)
		startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

		if perfectcount == 5 then
			tutostage = 4
			runTimer('class2thing_2', .5)
			runTimer('classtxt1', .5)
			startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
		end
	end

	if tag == 'countcancel' and classid == 3 then
		cancelcount = cancelcount + 1
		setTextString('tutoTask', dialog['3task-2']..' ('..cancelcount..'/8)')
		scaleObject('tutoTask', 1.1, 1.1, false)
		startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

		if cancelcount == 8 then
			tutostage = 4
			runTimer('class3thing_3', .5)
			runTimer('classtxt1', .5)
			startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
		end
	end

	if tag == 'countsblock' and classid == 4 then
		if tutostage == 1 then
			tutostage = 2
			runTimer('class4thing', .5)
			runTimer('classtxt1', .5)
			startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})


		elseif tutostage == 3 then
			switchblockcount = switchblockcount + 1
			setTextString('tutoTask', dialog['4task-1']..' ('..switchblockcount..'/5)')
			scaleObject('tutoTask', 1.1, 1.1, false)
			startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

			if switchblockcount == 5 then
				setDataFromSave('TH2L', 'check_class'..classid, true)
				startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
				runTimer('openState', 1)
			end
		end
	end

end










function onStepHit()
	if classid == 2 and (tutostage == 1 or tutostage == 3) then -- single slow
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
	end

	if classid == 3 and tutostage == 3 then -- single slow
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
	end

	if classid == 4 and (tutostage == 1 or tutostage == 3) then -- single slow
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
	end

end



function goodNoteHit(id, direction, noteType, isSustainNote)
	if isSustainNote then return end

	if tutostage == 2 and classid == 1 then
		notecount = notecount + 1
		setTextString('tutoTask', dialog['1task-1']..' ('..notecount..'/50)')

		if notecount > 50 then
			tutostage = 3
			setVar('disableSwitch', false)

			setTextString('tutoTask', dialog['1task-2']..' <'..(getDataFromSave('TH2L', 'key_switch') or 'SPACE')..'>')
			scaleObject('tutoTask', 1.1, 1.1, false)
			startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
			playSound('ui/select', getDataFromSave('TH2L', 'sound'))
		end
	end
end

function onBasicATK()
	if (tutostage == 4 and classid == 1) then
		basiccount = basiccount + 1
		setTextString('tutoTask', dialog['1task-3']..' <'..(getDataFromSave('TH2L', 'key_basic') or 'Z')..'> ('..basiccount..'/50)')

		if basiccount > 50 then
			tutostage = 5
			setVar('disableSwitch', true)
			setVar('disableBasic', true)
			playSound('ui/select', getDataFromSave('TH2L', 'sound'))

			startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'expoOut'})
			
			runTimer('class1thing', .5)
			runTimer('classtxt1', .5)
		end
	end

	if (tutostage == 1 and classid == 3) then
		basiccount = basiccount + 1
		setTextString('tutoTask', dialog['3task-0']..' <'..(getDataFromSave('TH2L', 'key_basic') or 'Z')..'> ('..basiccount..'/4)')

		if basiccount > 4 then
			setVar('disableBasic', true)
			playSound('ui/select', getDataFromSave('TH2L', 'sound'))

			startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'expoOut'})
			
			runTimer('class3thing_1', .5)
			runTimer('classtxt1', .5)
		end
	end
end

function onSecATK()
	if (tutostage == 1 and classid == 3) then
		seccount = seccount + 1
		setTextString('tutoTask', dialog['3task-1']..' <'..(getDataFromSave('TH2L', 'key_sec') or 'X')..'> ('..seccount..'/2)')

		if seccount > 1 then
			tutostage = 2
			setVar('disableSec', true)
			playSound('ui/select', getDataFromSave('TH2L', 'sound'))

			startTween('tutoTask', 'tutoTask.scale', {x = 0, y = 0}, .5, {ease = 'expoOut'})
			
			runTimer('class3thing_2', .5)
			runTimer('classtxt1', .5)
		end
	end
end

function onSwitch()
	switchcount = switchcount + 1

	if tutostage == 1 and classid == 1 then
		tutostage = 2
		setVar('disableSwitch', true)

		setTextString('tutoTask', dialog['1task-1']..' (0/50)')
		scaleObject('tutoTask', 1.1, 1.1, false)
		startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
		playSound('ui/select', getDataFromSave('TH2L', 'sound'))

	elseif tutostage == 3 and classid == 1 then
		tutostage = 4
		setVar('disableSwitch', true)
		setVar('disableBasic', false)

		setTextString('tutoTask', dialog['1task-3']..' <'..(getDataFromSave('TH2L', 'key_basic') or 'Z')..'> (0/50)')
		scaleObject('tutoTask', 1.1, 1.1, false)
		startTween('tutoTask', 'tutoTask.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
		playSound('ui/select', getDataFromSave('TH2L', 'sound'))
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
        table.remove(rawTextFile, 1) --remove delimiter from the --table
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