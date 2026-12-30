package states;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MenuButton extends FlxTypedSpriteGroup {
    // ---- 字段（成员表实证，2 个）----
    public var enabled:Dynamic;
    public var onFocus:Dynamic;

    public function centerOnBg(spr:FlxSprite)
    	{
    		spr.x = bg.width/2 - spr.width/2;
    		spr.y = bg.height/2 - spr.height/2;
    	}
    public function new(startMod:String = null)
    	{
    		this.startMod = startMod;
    		super();
    	}
    public function setButtonVisibility(focusVal:Bool)
    	{
    		alpha = 1;
    		bg.color = focusVal ? FlxColor.WHITE : FlxColor.BLACK;
    		bg.alpha = focusVal ? 0.8 : 0.6;

    		var focusAlpha = focusVal ? 1 : 0.6;
    		if(textOn != null && textOff != null)
    		{
    			textOn.alpha = textOff.alpha = focusAlpha;
    			textOn.visible = focusVal;
    			textOff.visible = !focusVal;
    		}
    		else if(icon != null)
    		{
    			icon.alpha = focusAlpha;
    			icon.color = focusVal ? FlxColor.BLACK : FlxColor.WHITE;
    		}

    		if(!enabled) alpha = 0.4;
    		if(focusChangeCallback != null) focusChangeCallback(focusVal);
    	}
    function set_enabled(newValue:Bool)
    	{
    		enabled = newValue;
    		setButtonVisibility(false);
    		alpha = enabled ? 1 : 0.4;

    		_needACheck = enabled;
    		return newValue;
    	}
    function set_onFocus(newValue:Bool)
    	{
    		var lastFocus:Bool = onFocus;
    		onFocus = newValue;
    		if(onFocus != lastFocus && enabled) setButtonVisibility(onFocus);
    		return newValue;
    	}
    function update(elapsed:Float)
    	{
    		if(controls.BACK && hoveringOnMods)
    		{
    			saveTxt();

    			FlxG.sound.play(Paths.sound('cancelMenu'));
    			if(waitingToRestart)
    			{
    				//MusicBeatState.switchState(new TitleState());
    				TitleState.initialized = false;
    				TitleState.closedState = false;
    				FlxG.sound.music.fadeOut(0.3);
    				if(FreeplayState.vocals != null)
    				{
    					FreeplayState.vocals.fadeOut(0.3);
    					FreeplayState.vocals = null;
    				}
    				FlxG.camera.fade(FlxColor.BLACK, 0.5, false, FlxG.resetGame, false);
    			}
    			else MusicBeatState.switchState(new MainMenuState());

    			persistentUpdate = false;
    			FlxG.autoPause = ClientPrefs.data.autoPause;
    			FlxG.mouse.visible = false;
    			return;
    		}

    		if(Math.abs(FlxG.mouse.deltaX) > 10 || Math.abs(FlxG.mouse.deltaY) > 10)
    		{
    			controls.controllerMode = false;
    			if(!FlxG.mouse.visible) FlxG.mouse.visible = true;
    		}

    		if(controls.controllerMode != _lastControllerMode)
    		{
    			if(controls.controllerMode) FlxG.mouse.visible = false;
    			_lastControllerMode = controls.controllerMode;
    		}

    		if(controls.UI_DOWN_R || controls.UI_UP_R) holdTime = 0;

    		if(modsList.all.length > 0)
    		{
    			if(controls.controllerMode && holdingMod)
    			{
    				holdingMod = false;
    				holdingElapsed = 0;
    				updateItemPositions();
    			}

    			var lastMode = hoveringOnMods;
    			if(modsList.all.length > 1)
    			{
    				if(FlxG.mouse.justPressed)
    				{
    					for (i in centerMod-2...centerMod+3)
    					{
    						var mod = modsGroup.members[i];
    						if(mod != null && mod.visible && FlxG.mouse.overlaps(mod))
    						{
    							hoveringOnMods = true;
    							var button = getButton();
    							button.ignoreCheck = button.onFocus = false;
    							mouseOffsets.x = FlxG.mouse.x - mod.x;
    							mouseOffsets.y = FlxG.mouse.y - mod.y;
    							curSelectedMod = i;
    							changeSelectedMod();
    							break;
    						}
    					}
    					hoveringOnMods = true;
    					var button = getButton();
    					button.ignoreCheck = button.onFocus = false;
    					gottaClickAgain = false;
    				}

    				if(hoveringOnMods)
    				{
    					var shiftMult:Int = (FlxG.keys.pressed.SHIFT || FlxG.gamepads.anyPressed(LEFT_SHOULDER) || FlxG.gamepads.anyPressed(RIGHT_SHOULDER)) ? 4 : 1;
    					if(controls.UI_DOWN_P)
    						changeSelectedMod(shiftMult);
    					else if(controls.UI_UP_P)
    						changeSelectedMod(-shiftMult);
    					else if(FlxG.mouse.wheel != 0)
    						changeSelectedMod(-FlxG.mouse.wheel * shiftMult, true);
    					else if(FlxG.keys.justPressed.HOME || FlxG.keys.justPressed.END ||
    						FlxG.gamepads.anyJustPressed(LEFT_TRIGGER) || FlxG.gamepads.anyJustPressed(RIGHT_TRIGGER))
    					{
    						if(FlxG.keys.justPressed.END || FlxG.gamepads.anyJustPressed(RIGHT_TRIGGER)) curSelectedMod = modsList.all.length-1;
    						else curSelectedMod = 0;
    						changeSelectedMod();
    					}
    					else if(controls.UI_UP || controls.UI_DOWN)
    					{
    						var lastHoldTime:Float = holdTime;
    						holdTime += elapsed;
    						if(holdTime > 0.5 && Math.floor(lastHoldTime * 8) != Math.floor(holdTime * 8)) changeSelectedMod(shiftMult * (controls.UI_UP ? -1 : 1));
    					}
    					else if(FlxG.mouse.pressed && !gottaClickAgain)
    					{
    						var curMod:ModItem = modsGroup.members[curSelectedMod];
    						if(curMod != null)
    						{
    							if(!holdingMod && FlxG.mouse.justMoved && FlxG.mouse.overlaps(curMod)) holdingMod = true;

    							if(holdingMod)
    							{
    								var moved:Bool = false;
    								for (i in centerMod-2...centerMod+3)
    								{
    									var mod = modsGroup.members[i];
    									if(mod != null && mod.visible && FlxG.mouse.overlaps(mod) && curSelectedMod != i)
    									{
    										moveModToPosition(i);
    										moved = true;
    										break;
    									}
    								}

    								if(!moved)
    								{
    									var factor:Float = -1;
    									if(FlxG.mouse.y < bgList.y)
    										factor = Math.abs(Math.max(0.2, Math.min(0.5, 0.5 - (bgList.y - FlxG.mouse.y) / 100)));
    									else if(FlxG.mouse.y > bgList.y + bgList.height)
    										factor = Math.abs(Math.max(0.2, Math.min(0.5, 0.5 - (FlxG.mouse.y - bgList.y - bgList.height) / 100)));

    									if(factor >= 0)
    									{
    										holdingElapsed += elapsed;
    										if(holdingElapsed >= factor)
    										{
    											holdingElapsed = 0;
    											var newPos = curSelectedMod;
    											if(FlxG.mouse.y < bgList.y) newPos--;
    											else newPos++;
    											moveModToPosition(Std.int(Math.max(0, Math.min(modsGroup.length - 1, newPos))));
    										}
    									}
    								}
    								curMod.x = FlxG.mouse.x - mouseOffsets.x;
    								curMod.y = FlxG.mouse.y - mouseOffsets.y;
    							}
    						}

    					}
    					else if(FlxG.mouse.justReleased && holdingMod)
    					{
    						holdingMod = false;
    						holdingElapsed = 0;
    						updateItemPositions();
    					}
    				}
    			}

    			if(lastMode == hoveringOnMods)
    			{
    				if(hoveringOnMods)
    				{
    					if(controls.UI_RIGHT_P)
    					{
    						hoveringOnMods = false;
    						var button = getButton();
    						button.ignoreCheck = button.onFocus = false;
    						curSelectedButton = 0;
    						changeSelectedButton();
    					}
    				}
    				else 
    				{
    					if(controls.BACK)
    					{
    						hoveringOnMods = true;
    						var button = getButton();
    						button.ignoreCheck = button.onFocus = false;
    						changeSelectedMod();
    					}
    					else if(controls.ACCEPT)
    					{
    						var button = getButton();
    						if(button.onClick != null) button.onClick();
    					}
    					else if(curSelectedButton < 0)
    					{
    						if(controls.UI_UP_P)
    						{
    							switch(curSelectedButton)
    							{
    								case -2:
    									curSelectedMod = 0;
    									hoveringOnMods = true;
    									var button = getButton();
    									button.ignoreCheck = button.onFocus = false;
    									changeSelectedMod();
    								case -1:
    									changeSelectedButton(-1);
    							}
    						}
    						else if(controls.UI_DOWN_P)
    						{
    							switch(curSelectedButton)
    							{
    								case -2:
    									changeSelectedButton(1);
    								case -1:
    									curSelectedMod = 0;
    									hoveringOnMods = true;
    									var button = getButton();
    									button.ignoreCheck = button.onFocus = false;
    									changeSelectedMod();
    							}
    						}
    						else if(controls.UI_RIGHT_P)
    						{
    							var button = getButton();
    							button.ignoreCheck = button.onFocus = false;
    							curSelectedButton = 0;
    							changeSelectedButton();
    						}
    					}
    					else if(controls.UI_LEFT_P)
    						changeSelectedButton(-1);
    					else if(controls.UI_RIGHT_P)
    						changeSelectedButton(1);
    				}
    			}
    		}
    		else
    		{
    			noModsSine += 180 * elapsed;
    			noModsTxt.alpha = 1 - Math.sin((Math.PI * noModsSine) / 180);

    			// Keep refreshing mods list every 2 seconds until you add a mod on the folder
    			nextAttempt -= elapsed;
    			if(nextAttempt < 0)
    			{
    				nextAttempt = 1;
    				@:privateAccess
    				Mods.updateModList();
    				modsList = Mods.parseList();
    				if(modsList.all.length > 0)
    				{
    					trace('mod(s) found! reloading');
    					reload();
    				}
    			}
    		}
    		this.update(elapsed);
    	}
}
