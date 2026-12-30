package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class StageEditorAnimationSubstate {

    function addAnimationsUI()
    	{
    		var tab_group = UI_animationbox.getTab('Animations').menu;

    		animationInputText = new PsychUIInputText(15, 85, 80, '', 8);
    		animationNameInputText = new PsychUIInputText(animationInputText.x, animationInputText.y + 35, 150, '', 8);
    		animationIndicesInputText = new PsychUIInputText(animationNameInputText.x, animationNameInputText.y + 40, 250, '', 8);
    		animationFramerate = new PsychUINumericStepper(animationInputText.x + 170, animationInputText.y, 1, 24, 0, 240, 0);
    		animationLoopCheckBox = new PsychUICheckBox(animationNameInputText.x + 170, animationNameInputText.y - 1, 'Should it Loop?', 100);

    		animationDropDown = new PsychUIDropDownMenu(15, animationInputText.y - 55, [''], function(selectedAnimation:Int, pressed:String) {
    			var anim:AnimArray = target.animations[selectedAnimation];
    			if(anim == null) return;

    			animationInputText.text = anim.anim;
    			animationNameInputText.text = anim.name;
    			animationLoopCheckBox.checked = anim.loop;
    			animationFramerate.value = anim.fps;

    			var indicesStr:String = anim.indices.toString();
    			animationIndicesInputText.text = indicesStr.substr(1, indicesStr.length - 2);
    		});

    		mainAnimTxt = new FlxText(160, animationDropDown.y - 18, 0, 'Main Anim.: ');
    		var initAnimButton:PsychUIButton = new PsychUIButton(160, animationDropDown.y, 'Main Animation', function() {
    			var anim:AnimArray = target.animations[curAnim];
    			if(anim == null) return;

    			mainAnimTxt.text = 'Main Anim.: ${anim.anim}';
    			target.firstAnimation = anim.anim;
    		});
    		tab_group.add(mainAnimTxt);
    		tab_group.add(initAnimButton);

    		var addUpdateButton:PsychUIButton = new PsychUIButton(40, animationIndicesInputText.y + 35, 'Add/Update', function() {
    			if(animationInputText.text == '') return;

    			var indices:Array<Int> = [];
    			var indicesStr:Array<String> = animationIndicesInputText.text.trim().split(',');
    			if(indicesStr.length > 1) {
    				for (i in 0...indicesStr.length) {
    					var index:Int = Std.parseInt(indicesStr[i]);
    					if(indicesStr[i] != null && indicesStr[i] != '' && !Math.isNaN(index) && index > -1) {
    						indices.push(index);
    					}
    				}
    			}

    			var lastAnim:String = (target.animations[curAnim] != null) ? target.animations[curAnim].anim : '';
    			var lastOffsets:Array<Int> = null;
    			for (anim in target.animations)
    				if(animationInputText.text == anim.anim)
    				{
    					lastOffsets = anim.offsets;
    					cast (target.sprite, ModchartSprite).animOffsets.remove(animationInputText.text);
    					target.sprite.animation.remove(animationInputText.text);
    					target.animations.remove(anim);
    				}

    			var addedAnim:AnimArray = {
    				anim: animationInputText.text,
    				name: animationNameInputText.text,
    				fps: Math.round(animationFramerate.value),
    				loop: animationLoopCheckBox.checked,
    				indices: indices,
    				offsets: lastOffsets
    			};

    			if(addedAnim.indices != null && addedAnim.indices.length > 0)
    				target.sprite.animation.addByIndices(addedAnim.anim, addedAnim.name, addedAnim.indices, '', addedAnim.fps, addedAnim.loop);
    			else
    				target.sprite.animation.addByPrefix(addedAnim.anim, addedAnim.name, addedAnim.fps, addedAnim.loop);

    			target.animations.push(addedAnim);
    			reloadAnimList();
    			playAnim(addedAnim.anim, true);

    			curAnim = target.animations.length - 1;
    			updateTextColors();
    			trace('Added/Updated animation: ' + animationInputText.text);
    		});

    		var removeButton:PsychUIButton = new PsychUIButton(160, animationIndicesInputText.y + 35, 'Remove', function()
    		{
    			for (anim in target.animations)
    			{
    				if(animationInputText.text == anim.anim)
    				{
    					var targetSprite:ModchartSprite = cast (target.sprite, ModchartSprite);
    					var resetAnim:Bool = false;
    					if(targetSprite.animation.curAnim != null && anim.anim == targetSprite.animation.curAnim.name) resetAnim = true;

    					if(targetSprite.animOffsets.exists(anim.anim))
    						targetSprite.animOffsets.remove(anim.anim);

    					target.animations.remove(anim);
    					targetSprite.animation.remove(anim.anim);

    					if(resetAnim && target.animations.length > 0)
    					{
    						curAnim = FlxMath.wrap(curAnim, 0, target.animations.length-1);
    						playAnim(target.animations[curAnim].anim, true);
    						updateTextColors();
    					}
    					else if(target.animations.length < 1)
    						target.sprite.animation.curAnim = null;

    					trace('Removed animation: ' + animationInputText.text);
    					reloadAnimList();
    					break;
    				}
    			}
    		});

    		tab_group.add(new FlxText(animationDropDown.x, animationDropDown.y - 18, 0, 'Animations:'));
    		tab_group.add(new FlxText(animationInputText.x, animationInputText.y - 18, 0, 'Animation name:'));
    		tab_group.add(new FlxText(animationFramerate.x, animationFramerate.y - 18, 0, 'Framerate:'));
    		tab_group.add(new FlxText(animationNameInputText.x, animationNameInputText.y - 18, 0, 'Animation Symbol Name/Tag:'));
    		tab_group.add(new FlxText(animationIndicesInputText.x, animationIndicesInputText.y - 18, 0, 'ADVANCED - Animation Indices:'));

    		tab_group.add(animationInputText);
    		tab_group.add(animationNameInputText);
    		tab_group.add(animationIndicesInputText);
    		tab_group.add(animationFramerate);
    		tab_group.add(animationLoopCheckBox);
    		tab_group.add(addUpdateButton);
    		tab_group.add(removeButton);
    		tab_group.add(animationDropDown);
    	}
    public function new(stageToLoad:String = 'stage', cachedJson:StageFile = null)
    	{
    		lastLoadedStage = stageToLoad;
    		stageJson = cachedJson;
    		super();
    	}
    function playAnim(name:String, force:Bool = false)
    	{
    		var spr:ModchartSprite = cast (target.sprite, ModchartSprite);
    		spr.playAnim(name, force);
    		if(!spr.animOffsets.exists(name)) spr.updateHitbox();
    	}
    function reloadAnimList()
    	{
    		if(target.animations == null) target.animations = [];
    		else if(target.animations.length > 0) playAnim(target.animations[0].anim, true);
    		curAnim = 0;

    		for (text in animsTxtGroup)
    			text.kill();

    		var spr:ModchartSprite = cast (target.sprite, ModchartSprite);
    		if(target.animations.length > 0)
    		{
    			if(target.firstAnimation == null || !target.sprite.animation.exists(target.firstAnimation))
    				target.firstAnimation = target.animations[0].anim;

    			mainAnimTxt.text = 'Main Anim.: ${target.firstAnimation}';
    		}
    		else
    		{
    			target.firstAnimation = null;
    			mainAnimTxt.text = '(No Main Animation)';
    		}

    		for (num => anim in target.animations)
    		{
    			var text:FlxText = animsTxtGroup.recycle(FlxText);
    			text.x = 10;
    			text.y = 32 + (20 * num);
    			text.fieldWidth = 400;
    			text.fieldHeight = 20;
    			if(anim.offsets != null)
    				text.text = '${anim.anim}: ${spr.animOffsets.get(anim.anim)}';
    			else
    				text.text = '${anim.anim}: No offsets';

    			text.setFormat(null, 16, FlxColor.WHITE, LEFT, OUTLINE_FAST, FlxColor.BLACK);
    			text.scrollFactor.set();
    			text.borderSize = 1;
    			animsTxtGroup.add(text);
    		}
    		updateTextColors();
    		reloadAnimationDropDown();
    	}
    function reloadAnimationDropDown() {
    		var animList:Array<String> = [];
    		for (anim in target.animations) animList.push(anim.anim);
    		if(animList.length < 1) animList.push('NO ANIMATIONS'); //Prevents crash

    		animationDropDown.list = animList;
    	}
    function update(elapsed:Float)
    	{
    		if(createPopup.visible && (FlxG.mouse.justPressedRight || (FlxG.mouse.justPressed && !FlxG.mouse.overlaps(createPopup, camHUD))))
    			createPopup.visible = createPopup.active = false;

    		for (basic in stageSprites)
    			basic.update(curFilters, elapsed);

    		this.update(elapsed);

    		outputTime = Math.max(0, outputTime - elapsed);
    		outputTxt.alpha = outputTime;

    		if(PsychUIInputText.focusOn != null) return;

    		if(FlxG.keys.justPressed.ESCAPE)
    		{
    			if(!unsavedProgress)
    			{
    				MusicBeatState.switchState(new states.editors.MasterEditorMenu());
    				FlxG.sound.playMusic(Paths.music('freakyMenu'));
    			}
    			else openSubState(new ExitConfirmationPrompt());
    			return;
    		}

    		if(FlxG.keys.justPressed.W)
    		{
    			spriteListRadioGroup.checked = FlxMath.wrap(spriteListRadioGroup.checked - 1, 0, spriteListRadioGroup.labels.length-1);
    			trace(spriteListRadioGroup.checked);
    			checkUIOnObject();
    			updateSelectedUI();
    		}
    		else if(FlxG.keys.justPressed.S)
    		{
    			spriteListRadioGroup.checked = FlxMath.wrap(spriteListRadioGroup.checked + 1, 0, spriteListRadioGroup.labels.length-1);
    			trace(spriteListRadioGroup.checked);
    			checkUIOnObject();
    			updateSelectedUI();
    		}

    		if(FlxG.keys.justPressed.F1 || (helpBg.visible && FlxG.keys.justPressed.ESCAPE))
    		{
    			helpBg.visible = !helpBg.visible;
    			helpTexts.visible = helpBg.visible;
    		}

    		#if FLX_DEBUG
    		if(FlxG.keys.justPressed.F3)
    		#else
    		if(FlxG.keys.justPressed.F2)
    		#end
    		{
    			UI_box.visible = !UI_box.visible;
    			UI_box.active = !UI_box.active;

    			var objs = [UI_stagebox, spriteListRadioGroup, spriteList_box];
    			for (obj in objs)
    			{
    				obj.visible = UI_box.visible;
    				if(!(obj is FlxText)) obj.active = UI_box.active;
    			}
    			spriteListRadioGroup.updateRadioItems();
    		}

    		if(FlxG.keys.justPressed.F12)
    			showSelectionQuad = !showSelectionQuad;

    		var shiftMult:Float = 1;
    		var ctrlMult:Float = 1;
    		if(FlxG.keys.pressed.SHIFT) shiftMult = 4;
    		if(FlxG.keys.pressed.CONTROL) ctrlMult = 0.25;

    		// CAMERA CONTROLS
    		var camX:Float = 0;
    		var camY:Float = 0;
    		var camMove:Float = elapsed * 500 * shiftMult * ctrlMult;
    		if (FlxG.keys.pressed.J) camX -= camMove;
    		if (FlxG.keys.pressed.K) camY += camMove;
    		if (FlxG.keys.pressed.L) camX += camMove;
    		if (FlxG.keys.pressed.I) camY -= camMove;

    		if(camX != 0 || camY != 0)
    		{
    			FlxG.camera.scroll.x += camX;
    			FlxG.camera.scroll.y += camY;
    			if(FlxG.camera.target != null) FlxG.camera.target = null;
    			if(focusRadioGroup.checked > -1) focusRadioGroup.checked = -1;
    		}

    		var lastZoom = FlxG.camera.zoom;
    		if(FlxG.keys.justPressed.R && !FlxG.keys.pressed.CONTROL)
    			FlxG.camera.zoom = stageJson.defaultZoom;
    		else if (FlxG.keys.pressed.E && FlxG.camera.zoom < maxZoom)
    			FlxG.camera.zoom = Math.min(maxZoom, FlxG.camera.zoom + elapsed * FlxG.camera.zoom * shiftMult * ctrlMult);
    		else if (FlxG.keys.pressed.Q && FlxG.camera.zoom > minZoom)
    			FlxG.camera.zoom = Math.max(minZoom, FlxG.camera.zoom - elapsed * FlxG.camera.zoom * shiftMult * ctrlMult);

    		// SPRITE X/Y
    		var shiftMult:Float = 1;
    		var ctrlMult:Float = 1;
    		if(FlxG.keys.pressed.SHIFT) shiftMult = 4;
    		if(FlxG.keys.pressed.CONTROL) ctrlMult = 0.2;

    		var moveX:Float = 0;
    		var moveY:Float = 0;
    		if (FlxG.keys.justPressed.LEFT) moveX -= 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.RIGHT) moveX += 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.UP) moveY -= 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.DOWN) moveY += 5 * shiftMult * ctrlMult;

    		if(FlxG.mouse.pressedRight && (FlxG.mouse.deltaScreenX != 0 || FlxG.mouse.deltaScreenY != 0))
    		{
    			moveX += FlxG.mouse.deltaScreenX * ctrlMult;
    			moveY += FlxG.mouse.deltaScreenY * ctrlMult;
    			_updateCamera();
    		}

    		if(moveX != 0 || moveY != 0)
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected < 0) return;

    			var spr = stageSprites[spriteListRadioGroup.labels.length - selected - 1];
    			if(spr != null)
    			{
    				var displayX:Float, displayY:Float;
    				spr.x = displayX = Math.round(spr.x + moveX);
    				spr.y = displayY = Math.round(spr.y + moveY);
    				var char:Character = cast spr.sprite;
    				switch(spr.type)
    				{
    					case 'boyfriend':
    						stageJson.boyfriend[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.boyfriend[1] = displayY = spr.y - char.positionArray[1];
    					case 'gf':
    						stageJson.girlfriend[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.girlfriend[1] = displayY = spr.y - char.positionArray[1];
    					case 'dad':
    						stageJson.opponent[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.opponent[1] = displayY = spr.y - char.positionArray[1];
    				}
    				posTxt.text = 'X: $displayX\nY: $displayY';
    			}
    		}
    	}
    inline function updateTextColors()
    	{
    		for (num => text in animsTxtGroup)
    		{
    			text.color = FlxColor.WHITE;
    			if(num == curAnim) text.color = FlxColor.LIME;
    		}
    	}
}
