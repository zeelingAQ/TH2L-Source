function onCreate()

yp = 240
xp = 80
scale = 1.25
scroll = 0.7

makeLuaSprite('2b', 'backgrounds/metro/2', xp + 1280, yp)
scaleObject('2b', scale, scale)
setScrollFactor('2b', scroll, scroll)
addLuaSprite('2b')
setProperty('2b.antialiasing', false)

makeLuaSprite('2a', 'backgrounds/metro/2', xp, yp)
scaleObject('2a', scale, scale)
setScrollFactor('2a', scroll, scroll)
addLuaSprite('2a')
setProperty('2a.antialiasing', false)

makeLuaSprite('1', 'backgrounds/metro/1', xp, yp)
scaleObject('1', scale, scale)
setScrollFactor('1', scroll, scroll)
addLuaSprite('1')
setBlendMode('1', 'add')
setProperty('1.antialiasing', false)

makeLuaSprite('0', 'backgrounds/metro/0', xp, yp)
scaleObject('0', scale, scale)
setScrollFactor('0', scroll, scroll)
addLuaSprite('0')
setProperty('0.antialiasing', false)

makeLuaSprite('beatShad', 'backgrounds/shad', 0, 140)
setScrollFactor('beatShad', 0, 1)
scaleObject('beatShad', 1.35, 1.35)
setBlendMode('beatShad', 'add')
addLuaSprite('beatShad')
doTweenAlpha('beatsss', 'beatShad', 0, 0.01)

makeLuaSprite('colorBG', '', 0, 0)
makeGraphic('colorBG', 1285, 725, 'FFFFFF')
setScrollFactor('colorBG', 0, 0)
addLuaSprite('colorBG')
setBlendMode('colorBG', 'lighten')
setProperty('colorBG.alpha', 0)

makeLuaSprite('soloBG', '', 0, 0)
makeGraphic('soloBG', 1285, 725, '000000')
setScrollFactor('soloBG', 0, 0)
addLuaSprite('soloBG')
setProperty('soloBG.alpha', 0)

doTweenX('2a1', '2a', xp - 1280, 0.2)
doTweenX('2b1', '2b', xp, 0.2)

end

function onCreatePost() 

makeLuaSprite('3', 'backgrounds/metro/3', xp, yp)
scaleObject('3', scale, scale)
setScrollFactor('3', scroll, scroll)
addLuaSprite('3', true)
setBlendMode('3', 'add')
setProperty('3.antialiasing', false)
setProperty('3.alpha', 0.7)
runTimer('lightThing', getRandomFloat(0.1, 2))

makeLuaSprite('4', 'backgrounds/metro/4', 0, 0)
setScrollFactor('4', 0, 0)
addLuaSprite('4', true)
setBlendMode('4', 'multiply')
setProperty('4.antialiasing', false)

 	

end

function onTimerCompleted(tag)
	if tag == 'lightThing' then
		setProperty('3.alpha', 0)
		doTweenAlpha('3', '3', 0.7, 0.6, 'sineOut')
		runTimer('lightThing', getRandomFloat(0.1, 2))
	end
end

function onTweenCompleted(tag)
	if tag == '2a1' then
		setProperty('2a.x', xp)
		setProperty('2b.x', xp + 1280)
		doTweenX('2a1', '2a', xp - 1280, 0.2)
		doTweenX('2b1', '2b', xp, 0.2)
	end
end

function onUpdate()
	if not getDataFromSave('TH2L', 'reducedfx') then
	setProperty('camGame.x', getRandomInt(-2, 2))
	setProperty('camGame.y', getRandomInt(-1, 1))
	end
end