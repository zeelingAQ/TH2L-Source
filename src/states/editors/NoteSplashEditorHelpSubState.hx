package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NoteSplashEditorHelpSubState {

    public function new()
        {
            super();

            var bg:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
            bg.alpha = 0.6;
            add(bg);

            var str:Array<String> = ["Click on a Strum or Press Space",
            "to spawn a Splash",
            "",
            "Arrow Keys - Move Offset",
            "Hold Shift - Move Offsets 10x faster",
            "",
            "Ctrl + C - Copy Current Offset",
            "Ctrl + V - Paste Copied Offset on Current Splash",
            "Ctrl + R - Reset Current Offset",
            "",
            "On every 4 subsequent note datas",
            "an extra set of animations will be added"];

            var helpTexts:FlxSpriteGroup = new FlxSpriteGroup();
            for (i => txt in str)
            {
                if(txt.length < 1) continue;

                var helpText:FlxText = new FlxText(0, 0, 0, txt, 24);
                helpText.setFormat(null, 24, FlxColor.WHITE, CENTER, OUTLINE_FAST, FlxColor.BLACK);
                helpText.borderColor = FlxColor.BLACK;
                helpText.scrollFactor.set();
                helpText.borderSize = 1;
                helpText.screenCenter();
                add(helpText);
                helpText.y += ((i - str.length/2) * 32) + 16;
                helpTexts.add(helpText);
            }
            add(helpTexts);

            var noteDataText:FlxText = new FlxText();
            noteDataText.setFormat(null, 24, FlxColor.WHITE, RIGHT, OUTLINE_FAST, FlxColor.BLACK);
            noteDataText.text = "NOTE DATAS:\nLEFT: 0\nDOWN: 1\nUP: 2\nRIGHT: 3";
            noteDataText.x = FlxG.width - noteDataText.width - 5;
            noteDataText.y = FlxG.height - noteDataText.height - 5;

            add(noteDataText);
        }
    function update(elapsed:Float)
        { 
            this.update(elapsed);

            errorText.x = FlxG.width - errorText.width - 5;

            curText.text = 'Copied Offsets: ${Std.string(copiedOffset).replace(',', ', ')}\n';
            curText.text += 'Current Animation: ${curAnim == null || curAnim.length < 1  ? "NONE" : curAnim}';

            if (config != null && !curText.text.contains('NONE'))
            {
                var offsets:Array<Float> = try config.animations.get(curAnim).offsets catch (e) [0, 0];
                curText.text += ' ($offsets)'.replace(',', ', ');
            }

            if (config != null)
            {
                var currentAnim:String = curAnimText.text;
                if (config.animations.exists(currentAnim) && config.animations.get(currentAnim) != null)
                    addButton.label = 'Update';
                else
                    addButton.label = 'Add';

                config.scale = scaleNumericStepper.value;
            }

            var blockInput:Bool = PsychUIInputText.focusOn != null;
            if (!blockInput && config != null && config.animations != null && config.animations.exists(curAnim) && curAnim != null && curAnim.length > 0)
            {
                function splash()
                {
                    if (config.animations.get(curAnim) != null)
                    {
                        playStrumAnim(curAnim, config.animations.get(curAnim).noteData);
                        FlxTween.cancelTweensOf(errorText);
                        errorText.alpha = 0;
                    }
                }

                var changedOffset = false;
                if (FlxG.keys.pressed.CONTROL && config.animations.get(curAnim) != null)
                {
                    if (FlxG.keys.justPressed.C)
                    {
                        copiedOffset = config.animations.get(curAnim).offsets.copy();
                    }
                    else if (FlxG.keys.justPressed.V)
                    {
                        var conf = config.animations.get(curAnim);
                        conf.offsets = copiedOffset.copy(); 
                        config.animations.set(curAnim, conf);
                        changedOffset = true;
                    }
                    else if(FlxG.keys.justPressed.R)
                    {
                        var conf = config.animations.get(curAnim);
                        conf.offsets = [0, 0];
                        config.animations.set(curAnim, conf);
                        changedOffset = true;
                    }
                }

                var multiplier:Int = (FlxG.keys.pressed.SHIFT || FlxG.gamepads.anyPressed(LEFT_SHOULDER)) ? 10 : 1;

                var moveKeysP = [FlxG.keys.justPressed.LEFT, FlxG.keys.justPressed.RIGHT, FlxG.keys.justPressed.UP, FlxG.keys.justPressed.DOWN];
                if(moveKeysP.contains(true))
                {
                    config.animations[curAnim].offsets[0] += ((moveKeysP[0] ? 1 : 0) - (moveKeysP[1] ? 1 : 0)) * multiplier;
                    config.animations[curAnim].offsets[1] += ((moveKeysP[2] ? 1 : 0) - (moveKeysP[3] ? 1 : 0)) * multiplier;
                    changedOffset = true;
                }

                var moveKeys = [FlxG.keys.pressed.LEFT, FlxG.keys.pressed.RIGHT, FlxG.keys.pressed.UP, FlxG.keys.pressed.DOWN];
                if(moveKeys.contains(true))
                {
                    holdingArrowsTime += elapsed;
                    if(holdingArrowsTime > 0.6)
                    {
                        holdingArrowsElapsed += elapsed;
                        while(holdingArrowsElapsed > (1/60))
                        {
                            config.animations[curAnim].offsets[0] += ((moveKeys[0] ? 1 : 0) - (moveKeys[1] ? 1 : 0)) * multiplier;
                            config.animations[curAnim].offsets[1] += ((moveKeys[2] ? 1 : 0) - (moveKeys[3] ? 1 : 0)) * multiplier;
                            holdingArrowsElapsed -= (1/60);
                            changedOffset = true;
                        }
                    }
                }
                else holdingArrowsTime = 0;

                if(changedOffset || FlxG.keys.justPressed.SPACE) splash();
            }

            if (!blockInput)
            {
                if (controls.BACK)
                    MusicBeatState.switchState(new MasterEditorMenu());
                if (FlxG.keys.justPressed.F1)
                    openSubState(new NoteSplashEditorHelpSubState());
            }

            if (FlxG.mouse.overlaps(strums))
            {
                strums.forEach(function(strum:StrumNote)
                {
                    if (FlxG.mouse.overlaps(strum))
                    {
                        if (!FlxG.mouse.justPressed)
                        {
                            if (strum.animation.curAnim.name != 'pressed' && strum.animation.curAnim.name != 'confirm')
                                strum.playAnim('pressed');
                        }
                        else
                        {
                            strum.playAnim('confirm', true);
                            //strum.holdTimer = Math.POSITIVE_INFINITY;

                            var splash:NoteSplash = new NoteSplash(0, 0, imageSkin);
                            splash.inEditor = true;
                            splash.config = config;
                            splash.babyArrow = strum;
                            splash.spawnSplashNote(0, 0, strum.ID % 4);
                            splashes.add(splash);
                        }
                    }
                    else strum.playAnim('static');
                });
            }
            else
            {
                for (strum in strums)
                    strum.playAnim('static');
            }
        }
}
