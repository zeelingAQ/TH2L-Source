package gameplay;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PlayState {
    // ---- 字段（成员表实证，1 个）----
    public var health:Dynamic;

    // @ref psych.PlayState.fullComboFunction  相似度 0.76（语义参考，非原始实现）
    // @ref psych.PlayState.fullComboFunction  相似度 0.76（语义参考，非原始实现）
    public function __default_fullComboFunction():Dynamic {
        // @asm 0x140bba2b0  (官方  行 1551)
        throw new haxe.Exception("TODO gameplay.PlayState.__default_fullComboFunction");
    }
    // @ref psych.CharacterEditorState.updateHealthBar  相似度 0.75（语义参考，非原始实现）
    // @ref psych.CharacterEditorState.updateHealthBar  相似度 0.75（语义参考，非原始实现）
    public function __default_updateHealthBar():Dynamic {
        // @asm 0x140bba870  (官方  行 1417)
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateHealthBar");
    }
    // @ref psych.PlayState.updateIconsPosition  相似度 0.76（语义参考，非原始实现）
    // @ref psych.PlayState.updateIconsPosition  相似度 0.76（语义参考，非原始实现）
    public function __default_updateIconsPosition():Dynamic {
        // @asm 0x140bbb120  (官方  行 1408)
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateIconsPosition");
    }
    // @ref psych.PlayState.updateIconsScale  相似度 0.75（语义参考，非原始实现）
    // @ref psych.PlayState.updateIconsScale  相似度 0.75（语义参考，非原始实现）
    public function __default_updateIconsScale():Dynamic {
        // @asm 0x140bbb630  (官方  行 1396)
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateIconsScale");
    }
    // @ref psych.PlayState.updateScore  相似度 0.67（语义参考，非原始实现）
    // @ref psych.PlayState.updateScore  相似度 0.67（语义参考，非原始实现）
    public function __default_updateScore():Dynamic {
        // @asm 0x140bbbc30  (官方  行 1482)
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateScore");
    }
    // @ref psych.PlayState.updateScoreText  相似度 0.75（语义参考，非原始实现）
    // @ref psych.PlayState.updateScoreText  相似度 0.75（语义参考，非原始实现）
    public function __default_updateScoreText():Dynamic {
        // @asm 0x140bbbfe0  (官方  行 1518)
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateScoreText");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _softLoopSong():Dynamic {
        // @asm 0x140bc0820  (官方  行 2400)
        throw new haxe.Exception("TODO gameplay.PlayState._softLoopSong");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _triggerSongLoop():Dynamic {
        // @asm 0x140bc0930  (官方  行 2384)
        throw new haxe.Exception("TODO gameplay.PlayState._triggerSongLoop");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function applyStrumShake():Dynamic {
        // @asm 0x140bc0ae0  (官方  行 1372)
        throw new haxe.Exception("TODO gameplay.PlayState.applyStrumShake");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function beginScriptLoadingPhase1():Dynamic {
        // @asm 0x140bc0fa0  (官方  行 468)
        throw new haxe.Exception("TODO gameplay.PlayState.beginScriptLoadingPhase1");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x140bb6de0  (官方  行 81)
        throw new haxe.Exception("TODO gameplay.PlayState.boot");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function buildScriptQueuePhase1():Dynamic {
        // @asm 0x140bbdcc0  (官方  行 482)
        throw new haxe.Exception("TODO gameplay.PlayState.buildScriptQueuePhase1");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function buildScriptQueuePhase2():Dynamic {
        // @asm 0x140bbdec0  (官方  行 715)
        throw new haxe.Exception("TODO gameplay.PlayState.buildScriptQueuePhase2");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function buildScriptQueuePhase3():Dynamic {
        // @asm 0x140bbcc40  (官方  行 796)
        throw new haxe.Exception("TODO gameplay.PlayState.buildScriptQueuePhase3");
    }
    private function cachePopUpScore()
    	{
    		var uiFolder:String = "";
    		if (stageUI != "normal")
    			uiFolder = uiPrefix + "UI/";

    		for (rating in ratingsData)
    			Paths.image(uiFolder + rating.image + uiPostfix);
    		for (i in 0...10)
    			Paths.image(uiFolder + 'num' + i + uiPostfix);
    	}
    public function checkEventNote() {
    		while(eventNotes.length > 0) {
    			var leStrumTime:Float = eventNotes[0].strumTime;
    			if(Conductor.songPosition < leStrumTime) {
    				return;
    			}

    			var value1:String = '';
    			if(eventNotes[0].value1 != null)
    				value1 = eventNotes[0].value1;

    			var value2:String = '';
    			if(eventNotes[0].value2 != null)
    				value2 = eventNotes[0].value2;

    			triggerEvent(eventNotes[0].event, value1, value2, leStrumTime);
    			eventNotes.shift();
    		}
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function computeInitialCamPos():Dynamic {
        // @asm 0x140bc42a0  (官方  行 602)
        throw new haxe.Exception("TODO gameplay.PlayState.computeInitialCamPos");
    }
    override public function create()
    	{
    		//trace('Playback Rate: ' + playbackRate);
    		_lastLoadedModDirectory = Mods.currentModDirectory;
    		Paths.clearStoredMemory();
    		if(nextReloadAll)
    		{
    			Paths.clearUnusedMemory();
    			Language.reloadPhrases();
    		}
    		nextReloadAll = false;

    		startCallback = startCountdown;
    		endCallback = endSong;

    		// for lua
    		instance = this;

    		PauseSubState.songName = null; //Reset to default
    		playbackRate = ClientPrefs.getGameplaySetting('songspeed');

    		keysArray = [
    			'note_left',
    			'note_down',
    			'note_up',
    			'note_right'
    		];

    		if(FlxG.sound.music != null)
    			FlxG.sound.music.stop();

    		// Gameplay settings
    		healthGain = ClientPrefs.getGameplaySetting('healthgain');
    		healthLoss = ClientPrefs.getGameplaySetting('healthloss');
    		instakillOnMiss = ClientPrefs.getGameplaySetting('instakill');
    		practiceMode = ClientPrefs.getGameplaySetting('practice');
    		cpuControlled = ClientPrefs.getGameplaySetting('botplay');
    		guitarHeroSustains = ClientPrefs.data.guitarHeroSustains;

    		// var gameCam:FlxCamera = FlxG.camera;
    		camGame = initPsychCamera();
    		camHUD = new FlxCamera();
    		camOther = new FlxCamera();
    		camHUD.bgColor.alpha = 0;
    		camOther.bgColor.alpha = 0;

    		FlxG.cameras.add(camHUD, false);
    		FlxG.cameras.add(camOther, false);

    		persistentUpdate = true;
    		persistentDraw = true;

    		Conductor.mapBPMChanges(SONG);
    		Conductor.bpm = SONG.bpm;

    		#if DISCORD_ALLOWED
    		// String that contains the mode defined here so it isn't necessary to call changePresence for each mode
    		storyDifficultyText = Difficulty.getString();

    		if (isStoryMode)
    			detailsText = "Story Mode: " + WeekData.getCurrentWeek().weekName;
    		else
    			detailsText = "Freeplay";

    		// String for when the game is paused
    		detailsPausedText = "Paused - " + detailsText;
    		#end

    		GameOverSubstate.resetVariables();
    		songName = Paths.formatToSongPath(SONG.song);
    		if(SONG.stage == null || SONG.stage.length < 1)
    			SONG.stage = StageData.vanillaSongStage(Paths.formatToSongPath(Song.loadedSongName));

    		curStage = SONG.stage;

    		var stageData:StageFile = StageData.getStageFile(curStage);
    		defaultCamZoom = stageData.defaultZoom;

    		stageUI = "normal";
    		if (stageData.stageUI != null && stageData.stageUI.trim().length > 0)
    			stageUI = stageData.stageUI;
    		else if (stageData.isPixelStage == true) //Backward compatibility
    			stageUI = "pixel";

    		BF_X = stageData.boyfriend[0];
    		BF_Y = stageData.boyfriend[1];
    		GF_X = stageData.girlfriend[0];
    		GF_Y = stageData.girlfriend[1];
    		DAD_X = stageData.opponent[0];
    		DAD_Y = stageData.opponent[1];

    		if(stageData.camera_speed != null)
    			cameraSpeed = stageData.camera_speed;

    		boyfriendCameraOffset = stageData.camera_boyfriend;
    		if(boyfriendCameraOffset == null) //Fucks sake should have done it since the start :rolling_eyes:
    			boyfriendCameraOffset = [0, 0];

    		opponentCameraOffset = stageData.camera_opponent;
    		if(opponentCameraOffset == null)
    			opponentCameraOffset = [0, 0];

    		girlfriendCameraOffset = stageData.camera_girlfriend;
    		if(girlfriendCameraOffset == null)
    			girlfriendCameraOffset = [0, 0];

    		boyfriendGroup = new FlxSpriteGroup(BF_X, BF_Y);
    		dadGroup = new FlxSpriteGroup(DAD_X, DAD_Y);
    		gfGroup = new FlxSpriteGroup(GF_X, GF_Y);

    		switch (curStage)
    		{
    			case 'stage': new StageWeek1(); 			//Week 1
    			case 'spooky': new Spooky();				//Week 2
    			case 'philly': new Philly();				//Week 3
    			case 'limo': new Limo();					//Week 4
    			case 'mall': new Mall();					//Week 5 - Cocoa, Eggnog
    			case 'mallEvil': new MallEvil();			//Week 5 - Winter Horrorland
    			case 'school': new School();				//Week 6 - Senpai, Roses
    			case 'schoolEvil': new SchoolEvil();		//Week 6 - Thorns
    			case 'tank': new Tank();					//Week 7 - Ugh, Guns, Stress
    			case 'phillyStreets': new PhillyStreets(); 	//Weekend 1 - Darnell, Lit Up, 2Hot
    			case 'phillyBlazin': new PhillyBlazin();	//Weekend 1 - Blazin
    		}
    		if(isPixelStage) introSoundsSuffix = '-pixel';

    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		luaDebugGroup = new FlxTypedGroup<psychlua.DebugLuaText>();
    		luaDebugGroup.cameras = [camOther];
    		add(luaDebugGroup);
    		#end

    		if (!stageData.hide_girlfriend)
    		{
    			if(SONG.gfVersion == null || SONG.gfVersion.length < 1) SONG.gfVersion = 'gf'; //Fix for the Chart Editor
    			gf = new Character(0, 0, SONG.gfVersion);
    			startCharacterPos(gf);
    			gfGroup.scrollFactor.set(0.95, 0.95);
    			gfGroup.add(gf);
    		}

    		dad = new Character(0, 0, SONG.player2);
    		startCharacterPos(dad, true);
    		dadGroup.add(dad);

    		boyfriend = new Character(0, 0, SONG.player1, true);
    		startCharacterPos(boyfriend);
    		boyfriendGroup.add(boyfriend);

    		if(stageData.objects != null && stageData.objects.length > 0)
    		{
    			var list:Map<String, FlxSprite> = StageData.addObjectsToState(stageData.objects, !stageData.hide_girlfriend ? gfGroup : null, dadGroup, boyfriendGroup, this);
    			for (key => spr in list)
    				if(!StageData.reservedNames.contains(key))
    					variables.set(key, spr);
    		}
    		else
    		{
    			add(gfGroup);
    			add(dadGroup);
    			add(boyfriendGroup);
    		}

    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		// "SCRIPTS FOLDER" SCRIPTS
    		for (folder in Mods.directoriesWithFile(Paths.getSharedPath(), 'scripts/'))
    			for (file in FileSystem.readDirectory(folder))
    			{
    				#if LUA_ALLOWED
    				if(file.toLowerCase().endsWith('.lua'))
    					new FunkinLua(folder + file);
    				#end

    				#if HSCRIPT_ALLOWED
    				if(file.toLowerCase().endsWith('.hx'))
    					initHScript(folder + file);
    				#end
    			}
    		#end

    		var camPos:FlxPoint = FlxPoint.get(girlfriendCameraOffset[0], girlfriendCameraOffset[1]);
    		if(gf != null)
    		{
    			camPos.x += gf.getGraphicMidpoint().x + gf.cameraPosition[0];
    			camPos.y += gf.getGraphicMidpoint().y + gf.cameraPosition[1];
    		}

    		if(dad.curCharacter.startsWith('gf')) {
    			dad.setPosition(GF_X, GF_Y);
    			if(gf != null)
    				gf.visible = false;
    		}

    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		// STAGE SCRIPTS
    		#if LUA_ALLOWED startLuasNamed('stages/' + curStage + '.lua'); #end
    		#if HSCRIPT_ALLOWED startHScriptsNamed('stages/' + curStage + '.hx'); #end

    		// CHARACTER SCRIPTS
    		if(gf != null) startCharacterScripts(gf.curCharacter);
    		startCharacterScripts(dad.curCharacter);
    		startCharacterScripts(boyfriend.curCharacter);
    		#end

    		uiGroup = new FlxSpriteGroup();
    		comboGroup = new FlxSpriteGroup();
    		noteGroup = new FlxTypedGroup<FlxBasic>();
    		add(comboGroup);
    		add(uiGroup);
    		add(noteGroup);

    		Conductor.songPosition = -Conductor.crochet * 5 + Conductor.offset;
    		var showTime:Bool = (ClientPrefs.data.timeBarType != 'Disabled');
    		timeTxt = new FlxText(STRUM_X + (FlxG.width / 2) - 248, 19, 400, "", 32);
    		timeTxt.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		timeTxt.scrollFactor.set();
    		timeTxt.alpha = 0;
    		timeTxt.borderSize = 2;
    		timeTxt.visible = updateTime = showTime;
    		if(ClientPrefs.data.downScroll) timeTxt.y = FlxG.height - 44;
    		if(ClientPrefs.data.timeBarType == 'Song Name') timeTxt.text = SONG.song;

    		timeBar = new Bar(0, timeTxt.y + (timeTxt.height / 4), 'timeBar', function() return songPercent, 0, 1);
    		timeBar.scrollFactor.set();
    		timeBar.screenCenter(X);
    		timeBar.alpha = 0;
    		timeBar.visible = showTime;
    		uiGroup.add(timeBar);
    		uiGroup.add(timeTxt);

    		noteGroup.add(strumLineNotes);

    		if(ClientPrefs.data.timeBarType == 'Song Name')
    		{
    			timeTxt.size = 24;
    			timeTxt.y += 3;
    		}

    		generateSong();

    		noteGroup.add(grpNoteSplashes);

    		camFollow = new FlxObject();
    		camFollow.setPosition(camPos.x, camPos.y);
    		camPos.put();

    		if (prevCamFollow != null)
    		{
    			camFollow = prevCamFollow;
    			prevCamFollow = null;
    		}
    		add(camFollow);

    		FlxG.camera.follow(camFollow, LOCKON, 0);
    		FlxG.camera.zoom = defaultCamZoom;
    		FlxG.camera.snapToTarget();

    		FlxG.worldBounds.set(0, 0, FlxG.width, FlxG.height);
    		moveCameraSection();

    		healthBar = new Bar(0, FlxG.height * (!ClientPrefs.data.downScroll ? 0.89 : 0.11), 'healthBar', function() return health, 0, 2);
    		healthBar.screenCenter(X);
    		healthBar.leftToRight = false;
    		healthBar.scrollFactor.set();
    		healthBar.visible = !ClientPrefs.data.hideHud;
    		healthBar.alpha = ClientPrefs.data.healthBarAlpha;
    		reloadHealthBarColors();
    		uiGroup.add(healthBar);

    		iconP1 = new HealthIcon(boyfriend.healthIcon, true);
    		iconP1.y = healthBar.y - 75;
    		iconP1.visible = !ClientPrefs.data.hideHud;
    		iconP1.alpha = ClientPrefs.data.healthBarAlpha;
    		uiGroup.add(iconP1);

    		iconP2 = new HealthIcon(dad.healthIcon, false);
    		iconP2.y = healthBar.y - 75;
    		iconP2.visible = !ClientPrefs.data.hideHud;
    		iconP2.alpha = ClientPrefs.data.healthBarAlpha;
    		uiGroup.add(iconP2);

    		scoreTxt = new FlxText(0, healthBar.y + 40, FlxG.width, "", 20);
    		scoreTxt.setFormat(Paths.font("vcr.ttf"), 20, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		scoreTxt.scrollFactor.set();
    		scoreTxt.borderSize = 1.25;
    		scoreTxt.visible = !ClientPrefs.data.hideHud;
    		uiGroup.add(scoreTxt);

    		botplayTxt = new FlxText(400, healthBar.y - 90, FlxG.width - 800, Language.getPhrase("Botplay").toUpperCase(), 32);
    		botplayTxt.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		botplayTxt.scrollFactor.set();
    		botplayTxt.borderSize = 1.25;
    		botplayTxt.visible = cpuControlled;
    		uiGroup.add(botplayTxt);
    		if(ClientPrefs.data.downScroll)
    			botplayTxt.y = healthBar.y + 70;

    		uiGroup.cameras = [camHUD];
    		noteGroup.cameras = [camHUD];
    		comboGroup.cameras = [camHUD];

    		startingSong = true;

    		#if LUA_ALLOWED
    		for (notetype in noteTypes)
    			startLuasNamed('custom_notetypes/' + notetype + '.lua');
    		for (event in eventsPushed)
    			startLuasNamed('custom_events/' + event + '.lua');
    		#end

    		#if HSCRIPT_ALLOWED
    		for (notetype in noteTypes)
    			startHScriptsNamed('custom_notetypes/' + notetype + '.hx');
    		for (event in eventsPushed)
    			startHScriptsNamed('custom_events/' + event + '.hx');
    		#end
    		noteTypes = null;
    		eventsPushed = null;

    		// SONG SPECIFIC SCRIPTS
    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		for (folder in Mods.directoriesWithFile(Paths.getSharedPath(), 'data/$songName/'))
    			for (file in FileSystem.readDirectory(folder))
    			{
    				#if LUA_ALLOWED
    				if(file.toLowerCase().endsWith('.lua'))
    					new FunkinLua(folder + file);
    				#end

    				#if HSCRIPT_ALLOWED
    				if(file.toLowerCase().endsWith('.hx'))
    					initHScript(folder + file);
    				#end
    			}
    		#end

    		if(eventNotes.length > 0)
    		{
    			for (event in eventNotes) event.strumTime -= eventEarlyTrigger(event);
    			eventNotes.sort(sortByTime);
    		}

    		startCallback();
    		RecalculateRating(false, false);

    		FlxG.stage.addEventListener(KeyboardEvent.KEY_DOWN, onKeyPress);
    		FlxG.stage.addEventListener(KeyboardEvent.KEY_UP, onKeyRelease);

    		//PRECACHING THINGS THAT GET USED FREQUENTLY TO AVOID LAGSPIKES
    		if(ClientPrefs.data.hitsoundVolume > 0) Paths.sound('hitsound');
    		if(!ClientPrefs.data.ghostTapping) for (i in 1...4) Paths.sound('missnote$i');
    		Paths.image('alphabet');

    		if (PauseSubState.songName != null)
    			Paths.music(PauseSubState.songName);
    		else if(Paths.formatToSongPath(ClientPrefs.data.pauseMusic) != 'none')
    			Paths.music(Paths.formatToSongPath(ClientPrefs.data.pauseMusic));

    		resetRPC();

    		stagesFunc(function(stage:BaseStage) stage.createPost());
    		callOnScripts('onCreatePost');

    		var splash:NoteSplash = new NoteSplash();
    		grpNoteSplashes.add(splash);
    		splash.alpha = 0.000001; //cant make it invisible or it won't allow precaching

    		this.create();
    		Paths.clearUnusedMemory();

    		cacheCountdown();
    		cachePopUpScore();

    		if(eventNotes.length < 1) checkEventNote();
    	}
    function destroy() {
    		if (psychlua.CustomSubstate.instance != null)
    		{
    			closeSubState();
    			resetSubState();
    		}

    		#if LUA_ALLOWED
    		for (lua in luaArray)
    		{
    			lua.call('onDestroy', []);
    			lua.stop();
    		}
    		luaArray = null;
    		FunkinLua.customFunctions.clear();
    		#end

    		#if HSCRIPT_ALLOWED
    		for (script in hscriptArray)
    			if(script != null)
    			{
    				if(script.exists('onDestroy')) script.call('onDestroy');
    				script.destroy();
    			}

    		hscriptArray = null;
    		#end
    		stagesFunc(function(stage:BaseStage) stage.destroy());

    		#if VIDEOS_ALLOWED
    		if(videoCutscene != null)
    		{
    			videoCutscene.destroy();
    			videoCutscene = null;
    		}
    		#end

    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_DOWN, onKeyPress);
    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_UP, onKeyRelease);

    		FlxG.camera.setFilters([]);

    		#if FLX_PITCH FlxG.sound.music.pitch = 1; #end
    		FlxG.animationTimeScale = 1;

    		Note.globalRgbShaders = [];
    		backend.NoteTypesConfig.clearNoteTypesData();

    		NoteSplash.configs.clear();
    		instance = null;
    		this.destroy();
    	}
    function doDeathCheck(?skipHealthCheck:Bool = false) {
    		if (((skipHealthCheck && instakillOnMiss) || health <= 0) && !practiceMode && !isDead && gameOverTimer == null)
    		{
    			var ret:Dynamic = callOnScripts('onGameOver', null, true);
    			if(ret != LuaUtils.Function_Stop)
    			{
    				FlxG.animationTimeScale = 1;
    				boyfriend.stunned = true;
    				deathCounter++;

    				paused = true;
    				canResync = false;
    				canPause = false;
    				#if VIDEOS_ALLOWED
    				if(videoCutscene != null)
    				{
    					videoCutscene.destroy();
    					videoCutscene = null;
    				}
    				#end

    				persistentUpdate = false;
    				persistentDraw = false;
    				FlxTimer.globalManager.clear();
    				FlxTween.globalManager.clear();
    				FlxG.camera.setFilters([]);

    				if(GameOverSubstate.deathDelay > 0)
    				{
    					gameOverTimer = new FlxTimer().start(GameOverSubstate.deathDelay, function(_)
    					{
    						vocals.stop();
    						opponentVocals.stop();
    						FlxG.sound.music.stop();
    						openSubState(new GameOverSubstate(boyfriend));
    						gameOverTimer = null;
    					});
    				}
    				else
    				{
    					vocals.stop();
    					opponentVocals.stop();
    					FlxG.sound.music.stop();
    					openSubState(new GameOverSubstate(boyfriend));
    				}

    				// MusicBeatState.switchState(new GameOverState(boyfriend.getScreenPosition().x, boyfriend.getScreenPosition().y));

    				#if DISCORD_ALLOWED
    				// Game Over doesn't get his its variable because it's only used here
    				if(autoUpdateRPC) DiscordClient.changePresence("Game Over - " + detailsText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter());
    				#end
    				isDead = true;
    				return true;
    			}
    		}
    		return false;
    	}
    public function doScoreBop():Void {
    		if(!ClientPrefs.data.scoreZoom)
    			return;

    		if(scoreTxtTween != null)
    			scoreTxtTween.cancel();

    		scoreTxt.scale.x = 1.075;
    		scoreTxt.scale.y = 1.075;
    		scoreTxtTween = FlxTween.tween(scoreTxt.scale, {x: 1, y: 1}, 0.2, {
    			onComplete: function(twn:FlxTween) {
    				scoreTxtTween = null;
    			}
    		});
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function dynamicCamera():Dynamic {
        // @asm 0x140bca810  (官方  行 2373)
        throw new haxe.Exception("TODO gameplay.PlayState.dynamicCamera");
    }
    public function endSong()
    	{
    		//Should kill you if you tried to cheat
    		if(!startingSong)
    		{
    			notes.forEachAlive(function(daNote:Note)
    			{
    				if(daNote.strumTime < songLength - Conductor.safeZoneOffset)
    					health -= 0.05 * healthLoss;
    			});
    			for (daNote in unspawnNotes)
    			{
    				if(daNote != null && daNote.strumTime < songLength - Conductor.safeZoneOffset)
    					health -= 0.05 * healthLoss;
    			}

    			if(doDeathCheck()) {
    				return false;
    			}
    		}

    		timeBar.visible = false;
    		timeTxt.visible = false;
    		canPause = false;
    		endingSong = true;
    		camZooming = false;
    		inCutscene = false;
    		updateTime = false;

    		deathCounter = 0;
    		seenCutscene = false;

    		#if ACHIEVEMENTS_ALLOWED
    		var weekNoMiss:String = WeekData.getWeekFileName() + '_nomiss';
    		checkForAchievement([weekNoMiss, 'ur_bad', 'ur_good', 'hype', 'two_keys', 'toastie' #if BASE_GAME_FILES, 'debugger' #end]);
    		#end

    		var ret:Dynamic = callOnScripts('onEndSong', null, true);
    		if(ret != LuaUtils.Function_Stop && !transitioning)
    		{
    			#if !switch
    			var percent:Float = ratingPercent;
    			if(Math.isNaN(percent)) percent = 0;
    			Highscore.saveScore(Song.loadedSongName, songScore, storyDifficulty, percent);
    			#end
    			playbackRate = 1;

    			if (chartingMode)
    			{
    				openChartEditor();
    				return false;
    			}

    			if (isStoryMode)
    			{
    				campaignScore += songScore;
    				campaignMisses += songMisses;

    				storyPlaylist.remove(storyPlaylist[0]);

    				if (storyPlaylist.length <= 0)
    				{
    					Mods.loadTopMod();
    					FlxG.sound.playMusic(Paths.music('freakyMenu'));
    					#if DISCORD_ALLOWED DiscordClient.resetClientID(); #end

    					canResync = false;
    					MusicBeatState.switchState(new StoryMenuState());

    					// if ()
    					if(!ClientPrefs.getGameplaySetting('practice') && !ClientPrefs.getGameplaySetting('botplay')) {
    						StoryMenuState.weekCompleted.set(WeekData.weeksList[storyWeek], true);
    						Highscore.saveWeekScore(WeekData.getWeekFileName(), campaignScore, storyDifficulty);

    						FlxG.save.data.weekCompleted = StoryMenuState.weekCompleted;
    						FlxG.save.flush();
    					}
    					changedDifficulty = false;
    				}
    				else
    				{
    					var difficulty:String = Difficulty.getFilePath();

    					trace('LOADING NEXT SONG');
    					trace(Paths.formatToSongPath(PlayState.storyPlaylist[0]) + difficulty);

    					FlxTransitionableState.skipNextTransIn = true;
    					FlxTransitionableState.skipNextTransOut = true;
    					prevCamFollow = camFollow;

    					Song.loadFromJson(PlayState.storyPlaylist[0] + difficulty, PlayState.storyPlaylist[0]);
    					FlxG.sound.music.stop();

    					canResync = false;
    					LoadingState.prepareToSong();
    					LoadingState.loadAndSwitchState(new PlayState(), false, false);
    				}
    			}
    			else
    			{
    				trace('WENT BACK TO FREEPLAY??');
    				Mods.loadTopMod();
    				#if DISCORD_ALLOWED DiscordClient.resetClientID(); #end

    				canResync = false;
    				MusicBeatState.switchState(new FreeplayState());
    				FlxG.sound.playMusic(Paths.music('freakyMenu'));
    				changedDifficulty = false;
    			}
    			transitioning = true;
    		}
    		return true;
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function ensureBadAppleBG():Dynamic {
        // @asm 0x140bcbed0  (官方  行 1453)
        throw new haxe.Exception("TODO gameplay.PlayState.ensureBadAppleBG");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function finishCreateAfterScriptsPhase1():Dynamic {
        // @asm 0x140bcc570  (官方  行 626)
        throw new haxe.Exception("TODO gameplay.PlayState.finishCreateAfterScriptsPhase1");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function finishCreateAfterScriptsPhase2():Dynamic {
        // @asm 0x140bcd570  (官方  行 774)
        throw new haxe.Exception("TODO gameplay.PlayState.finishCreateAfterScriptsPhase2");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function finishCreateAfterScriptsPhase3():Dynamic {
        // @asm 0x140bbcf90  (官方  行 960)
        throw new haxe.Exception("TODO gameplay.PlayState.finishCreateAfterScriptsPhase3");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function finishNoteGeneration():Dynamic {
        // @asm 0x140bcea00  (官方  行 699)
        throw new haxe.Exception("TODO gameplay.PlayState.finishNoteGeneration");
    }
    // @ref flixel.LogStyle.get_color  相似度 0.66（语义参考，非原始实现）
    // @ref flixel.LogStyle.get_color  相似度 0.66（语义参考，非原始实现）
    public function getAccuracyColor():Dynamic {
        // @asm 0x140bceba0  (官方  行 1507)
        throw new haxe.Exception("TODO gameplay.PlayState.getAccuracyColor");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function getAccuracyTag():Dynamic {
        // @asm 0x140bced90  (官方  行 1497)
        throw new haxe.Exception("TODO gameplay.PlayState.getAccuracyTag");
    }
    public static function getKeyFromEvent(arr:Array<String>, key:FlxKey):Int
    	{
    		if(key != NONE)
    		{
    			for (i in 0...arr.length)
    			{
    				var note:Array<FlxKey> = Controls.instance.keyboardBinds[arr[i]];
    				for (noteKey in note)
    					if(key == noteKey)
    						return i;
    			}
    		}
    		return -1;
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function getScriptPathsFromFolder():Dynamic {
        // @asm 0x140bcf330  (官方  行 863)
        throw new haxe.Exception("TODO gameplay.PlayState.getScriptPathsFromFolder");
    }
    // @ref openfl.LocaleID.getScript  相似度 0.54（语义参考，非原始实现）
    // @ref openfl.LocaleID.getScript  相似度 0.54（语义参考，非原始实现）
    public function getSongScriptFolders():Dynamic {
        // @asm 0x140bcfee0  (官方  行 824)
        throw new haxe.Exception("TODO gameplay.PlayState.getSongScriptFolders");
    }
    static function get_isPixelStage():Bool
    		return stageUI == "pixel" || stageUI.endsWith("-pixel");

    	public static var SONG:SwagSong = null;
    	public static var isStoryMode:Bool = false;
    	public static var storyWeek:Int = 0;
    	public static var storyPlaylist:Array<String> = [];
    	public static var storyDifficulty:Int = 1;

    	public var spawnTime:Float = 2000;

    	public var inst:FlxSound;
    	public var vocals:FlxSound;
    	public var opponentVocals:FlxSound;

    	public var dad:Character = null;
    	public var gf:Character = null;
    	public var boyfriend:Character = null;

    	public var notes:FlxTypedGroup<Note>;
    	public var unspawnNotes:Array<Note> = [];
    	public var eventNotes:Array<EventNote> = [];

    	public var camFollow:FlxObject;
    	private static var prevCamFollow:FlxObject;

    	public var strumLineNotes:FlxTypedGroup<StrumNote> = new FlxTypedGroup<StrumNote>();
    	public var opponentStrums:FlxTypedGroup<StrumNote> = new FlxTypedGroup<StrumNote>();
    	public var playerStrums:FlxTypedGroup<StrumNote> = new FlxTypedGroup<StrumNote>();
    	public var grpNoteSplashes:FlxTypedGroup<NoteSplash> = new FlxTypedGroup<NoteSplash>();

    	public var camZooming:Bool = false;
    	public var camZoomingMult:Float = 1;
    	public var camZoomingDecay:Float = 1;
    	private var curSong:String = "";

    	public var gfSpeed:Int = 1;
    	public var health(default, set):Float = 1;
    	public var combo:Int = 0;

    	public var healthBar:Bar;
    	public var timeBar:Bar;
    	var songPercent:Float = 0;

    	public var ratingsData:Array<Rating> = Rating.loadDefault();

    	private var generatedMusic:Bool = false;
    	public var endingSong:Bool = false;
    	public var startingSong:Bool = false;
    	private var updateTime:Bool = true;
    	public static var changedDifficulty:Bool = false;
    	public static var chartingMode:Bool = false;

    	//Gameplay settings
    	public var healthGain:Float = 1;
    	public var healthLoss:Float = 1;

    	public var guitarHeroSustains:Bool = false;
    	public var instakillOnMiss:Bool = false;
    	public var cpuControlled:Bool = false;
    	public var practiceMode:Bool = false;
    	public var pressMissDamage:Float = 0.05;

    	public var botplaySine:Float = 0;
    	public var botplayTxt:FlxText;

    	public var iconP1:HealthIcon;
    	public var iconP2:HealthIcon;
    	public var camHUD:FlxCamera;
    	public var camGame:FlxCamera;
    	public var camOther:FlxCamera;
    	public var cameraSpeed:Float = 1;

    	public var songScore:Int = 0;
    	public var songHits:Int = 0;
    	public var songMisses:Int = 0;
    	public var scoreTxt:FlxText;
    	var timeTxt:FlxText;
    	var scoreTxtTween:FlxTween;

    	public static var campaignScore:Int = 0;
    	public static var campaignMisses:Int = 0;
    	public static var seenCutscene:Bool = false;
    	public static var deathCounter:Int = 0;

    	public var defaultCamZoom:Float = 1.05;

    	// how big to stretch the pixel art assets
    	public static var daPixelZoom:Float = 6;
    	private var singAnimations:Array<String> = ['singLEFT', 'singDOWN', 'singUP', 'singRIGHT'];

    	public var inCutscene:Bool = false;
    	public var skipCountdown:Bool = false;
    	var songLength:Float = 0;

    	public var boyfriendCameraOffset:Array<Float> = null;
    	public var opponentCameraOffset:Array<Float> = null;
    	public var girlfriendCameraOffset:Array<Float> = null;

    	#if DISCORD_ALLOWED
    	// Discord RPC variables
    	var storyDifficultyText:String = "";
    	var detailsText:String = "";
    	var detailsPausedText:String = "";
    	#end

    	//Achievement shit
    	var keysPressed:Array<Int> = [];
    	var boyfriendIdleTime:Float = 0.0;
    	var boyfriendIdled:Bool = false;

    	// Lua shit
    	public static var instance:PlayState;
    	#if LUA_ALLOWED public var luaArray:Array<FunkinLua> = []; #end

    	#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    	private var luaDebugGroup:FlxTypedGroup<psychlua.DebugLuaText>;
    	#end
    	public var introSoundsSuffix:String = '';

    	// Less laggy controls
    	private var keysArray:Array<String>;
    	public var songName:String;

    	// Callbacks for stages
    	public var startCallback:Void->Void = null;
    	public var endCallback:Void->Void = null;

    	private static var _lastLoadedModDirectory:String = '';
    	public static var nextReloadAll:Bool = false;
    	override public function create()
    	{
    		//trace('Playback Rate: ' + playbackRate);
    		_lastLoadedModDirectory = Mods.currentModDirectory;
    		Paths.clearStoredMemory();
    		if(nextReloadAll)
    		{
    			Paths.clearUnusedMemory();
    			Language.reloadPhrases();
    		}
    		nextReloadAll = false;

    		startCallback = startCountdown;
    		endCallback = endSong;

    		// for lua
    		instance = this;

    		PauseSubState.songName = null; //Reset to default
    		playbackRate = ClientPrefs.getGameplaySetting('songspeed');

    		keysArray = [
    			'note_left',
    			'note_down',
    			'note_up',
    			'note_right'
    		];

    		if(FlxG.sound.music != null)
    			FlxG.sound.music.stop();

    		// Gameplay settings
    		healthGain = ClientPrefs.getGameplaySetting('healthgain');
    		healthLoss = ClientPrefs.getGameplaySetting('healthloss');
    		instakillOnMiss = ClientPrefs.getGameplaySetting('instakill');
    		practiceMode = ClientPrefs.getGameplaySetting('practice');
    		cpuControlled = ClientPrefs.getGameplaySetting('botplay');
    		guitarHeroSustains = ClientPrefs.data.guitarHeroSustains;

    		// var gameCam:FlxCamera = FlxG.camera;
    		camGame = initPsychCamera();
    		camHUD = new FlxCamera();
    		camOther = new FlxCamera();
    		camHUD.bgColor.alpha = 0;
    		camOther.bgColor.alpha = 0;

    		FlxG.cameras.add(camHUD, false);
    		FlxG.cameras.add(camOther, false);

    		persistentUpdate = true;
    		persistentDraw = true;

    		Conductor.mapBPMChanges(SONG);
    		Conductor.bpm = SONG.bpm;

    		#if DISCORD_ALLOWED
    		// String that contains the mode defined here so it isn't necessary to call changePresence for each mode
    		storyDifficultyText = Difficulty.getString();

    		if (isStoryMode)
    			detailsText = "Story Mode: " + WeekData.getCurrentWeek().weekName;
    		else
    			detailsText = "Freeplay";

    		// String for when the game is paused
    		detailsPausedText = "Paused - " + detailsText;
    		#end

    		GameOverSubstate.resetVariables();
    		songName = Paths.formatToSongPath(SONG.song);
    		if(SONG.stage == null || SONG.stage.length < 1)
    			SONG.stage = StageData.vanillaSongStage(Paths.formatToSongPath(Song.loadedSongName));

    		curStage = SONG.stage;

    		var stageData:StageFile = StageData.getStageFile(curStage);
    		defaultCamZoom = stageData.defaultZoom;

    		stageUI = "normal";
    		if (stageData.stageUI != null && stageData.stageUI.trim().length > 0)
    			stageUI = stageData.stageUI;
    		else if (stageData.isPixelStage == true) //Backward compatibility
    			stageUI = "pixel";

    		BF_X = stageData.boyfriend[0];
    		BF_Y = stageData.boyfriend[1];
    		GF_X = stageData.girlfriend[0];
    		GF_Y = stageData.girlfriend[1];
    		DAD_X = stageData.opponent[0];
    		DAD_Y = stageData.opponent[1];

    		if(stageData.camera_speed != null)
    			cameraSpeed = stageData.camera_speed;

    		boyfriendCameraOffset = stageData.camera_boyfriend;
    		if(boyfriendCameraOffset == null) //Fucks sake should have done it since the start :rolling_eyes:
    			boyfriendCameraOffset = [0, 0];

    		opponentCameraOffset = stageData.camera_opponent;
    		if(opponentCameraOffset == null)
    			opponentCameraOffset = [0, 0];

    		girlfriendCameraOffset = stageData.camera_girlfriend;
    		if(girlfriendCameraOffset == null)
    			girlfriendCameraOffset = [0, 0];

    		boyfriendGroup = new FlxSpriteGroup(BF_X, BF_Y);
    		dadGroup = new FlxSpriteGroup(DAD_X, DAD_Y);
    		gfGroup = new FlxSpriteGroup(GF_X, GF_Y);

    		switch (curStage)
    		{
    			case 'stage': new StageWeek1(); 			//Week 1
    			case 'spooky': new Spooky();				//Week 2
    			case 'philly': new Philly();				//Week 3
    			case 'limo': new Limo();					//Week 4
    			case 'mall': new Mall();					//Week 5 - Cocoa, Eggnog
    			case 'mallEvil': new MallEvil();			//Week 5 - Winter Horrorland
    			case 'school': new School();				//Week 6 - Senpai, Roses
    			case 'schoolEvil': new SchoolEvil();		//Week 6 - Thorns
    			case 'tank': new Tank();					//Week 7 - Ugh, Guns, Stress
    			case 'phillyStreets': new PhillyStreets(); 	//Weekend 1 - Darnell, Lit Up, 2Hot
    			case 'phillyBlazin': new PhillyBlazin();	//Weekend 1 - Blazin
    		}
    		if(isPixelStage) introSoundsSuffix = '-pixel';

    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		luaDebugGroup = new FlxTypedGroup<psychlua.DebugLuaText>();
    		luaDebugGroup.cameras = [camOther];
    		add(luaDebugGroup);
    		#end

    		if (!stageData.hide_girlfriend)
    		{
    			if(SONG.gfVersion == null || SONG.gfVersion.length < 1) SONG.gfVersion = 'gf'; //Fix for the Chart Editor
    			gf = new Character(0, 0, SONG.gfVersion);
    			startCharacterPos(gf);
    			gfGroup.scrollFactor.set(0.95, 0.95);
    			gfGroup.add(gf);
    		}

    		dad = new Character(0, 0, SONG.player2);
    		startCharacterPos(dad, true);
    		dadGroup.add(dad);

    		boyfriend = new Character(0, 0, SONG.player1, true);
    		startCharacterPos(boyfriend);
    		boyfriendGroup.add(boyfriend);

    		if(stageData.objects != null && stageData.objects.length > 0)
    		{
    			var list:Map<String, FlxSprite> = StageData.addObjectsToState(stageData.objects, !stageData.hide_girlfriend ? gfGroup : null, dadGroup, boyfriendGroup, this);
    			for (key => spr in list)
    				if(!StageData.reservedNames.contains(key))
    					variables.set(key, spr);
    		}
    		else
    		{
    			add(gfGroup);
    			add(dadGroup);
    			add(boyfriendGroup);
    		}

    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		// "SCRIPTS FOLDER" SCRIPTS
    		for (folder in Mods.directoriesWithFile(Paths.getSharedPath(), 'scripts/'))
    			for (file in FileSystem.readDirectory(folder))
    			{
    				#if LUA_ALLOWED
    				if(file.toLowerCase().endsWith('.lua'))
    					new FunkinLua(folder + file);
    				#end

    				#if HSCRIPT_ALLOWED
    				if(file.toLowerCase().endsWith('.hx'))
    					initHScript(folder + file);
    				#end
    			}
    		#end

    		var camPos:FlxPoint = FlxPoint.get(girlfriendCameraOffset[0], girlfriendCameraOffset[1]);
    		if(gf != null)
    		{
    			camPos.x += gf.getGraphicMidpoint().x + gf.cameraPosition[0];
    			camPos.y += gf.getGraphicMidpoint().y + gf.cameraPosition[1];
    		}

    		if(dad.curCharacter.startsWith('gf')) {
    			dad.setPosition(GF_X, GF_Y);
    			if(gf != null)
    				gf.visible = false;
    		}

    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		// STAGE SCRIPTS
    		#if LUA_ALLOWED startLuasNamed('stages/' + curStage + '.lua'); #end
    		#if HSCRIPT_ALLOWED startHScriptsNamed('stages/' + curStage + '.hx'); #end

    		// CHARACTER SCRIPTS
    		if(gf != null) startCharacterScripts(gf.curCharacter);
    		startCharacterScripts(dad.curCharacter);
    		startCharacterScripts(boyfriend.curCharacter);
    		#end

    		uiGroup = new FlxSpriteGroup();
    		comboGroup = new FlxSpriteGroup();
    		noteGroup = new FlxTypedGroup<FlxBasic>();
    		add(comboGroup);
    		add(uiGroup);
    		add(noteGroup);

    		Conductor.songPosition = -Conductor.crochet * 5 + Conductor.offset;
    		var showTime:Bool = (ClientPrefs.data.timeBarType != 'Disabled');
    		timeTxt = new FlxText(STRUM_X + (FlxG.width / 2) - 248, 19, 400, "", 32);
    		timeTxt.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		timeTxt.scrollFactor.set();
    		timeTxt.alpha = 0;
    		timeTxt.borderSize = 2;
    		timeTxt.visible = updateTime = showTime;
    		if(ClientPrefs.data.downScroll) timeTxt.y = FlxG.height - 44;
    		if(ClientPrefs.data.timeBarType == 'Song Name') timeTxt.text = SONG.song;

    		timeBar = new Bar(0, timeTxt.y + (timeTxt.height / 4), 'timeBar', function() return songPercent, 0, 1);
    		timeBar.scrollFactor.set();
    		timeBar.screenCenter(X);
    		timeBar.alpha = 0;
    		timeBar.visible = showTime;
    		uiGroup.add(timeBar);
    		uiGroup.add(timeTxt);

    		noteGroup.add(strumLineNotes);

    		if(ClientPrefs.data.timeBarType == 'Song Name')
    		{
    			timeTxt.size = 24;
    			timeTxt.y += 3;
    		}

    		generateSong();

    		noteGroup.add(grpNoteSplashes);

    		camFollow = new FlxObject();
    		camFollow.setPosition(camPos.x, camPos.y);
    		camPos.put();

    		if (prevCamFollow != null)
    		{
    			camFollow = prevCamFollow;
    			prevCamFollow = null;
    		}
    		add(camFollow);

    		FlxG.camera.follow(camFollow, LOCKON, 0);
    		FlxG.camera.zoom = defaultCamZoom;
    		FlxG.camera.snapToTarget();

    		FlxG.worldBounds.set(0, 0, FlxG.width, FlxG.height);
    		moveCameraSection();

    		healthBar = new Bar(0, FlxG.height * (!ClientPrefs.data.downScroll ? 0.89 : 0.11), 'healthBar', function() return health, 0, 2);
    		healthBar.screenCenter(X);
    		healthBar.leftToRight = false;
    		healthBar.scrollFactor.set();
    		healthBar.visible = !ClientPrefs.data.hideHud;
    		healthBar.alpha = ClientPrefs.data.healthBarAlpha;
    		reloadHealthBarColors();
    		uiGroup.add(healthBar);

    		iconP1 = new HealthIcon(boyfriend.healthIcon, true);
    		iconP1.y = healthBar.y - 75;
    		iconP1.visible = !ClientPrefs.data.hideHud;
    		iconP1.alpha = ClientPrefs.data.healthBarAlpha;
    		uiGroup.add(iconP1);

    		iconP2 = new HealthIcon(dad.healthIcon, false);
    		iconP2.y = healthBar.y - 75;
    		iconP2.visible = !ClientPrefs.data.hideHud;
    		iconP2.alpha = ClientPrefs.data.healthBarAlpha;
    		uiGroup.add(iconP2);

    		scoreTxt = new FlxText(0, healthBar.y + 40, FlxG.width, "", 20);
    		scoreTxt.setFormat(Paths.font("vcr.ttf"), 20, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		scoreTxt.scrollFactor.set();
    		scoreTxt.borderSize = 1.25;
    		scoreTxt.visible = !ClientPrefs.data.hideHud;
    		uiGroup.add(scoreTxt);

    		botplayTxt = new FlxText(400, healthBar.y - 90, FlxG.width - 800, Language.getPhrase("Botplay").toUpperCase(), 32);
    		botplayTxt.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		botplayTxt.scrollFactor.set();
    		botplayTxt.borderSize = 1.25;
    		botplayTxt.visible = cpuControlled;
    		uiGroup.add(botplayTxt);
    		if(ClientPrefs.data.downScroll)
    			botplayTxt.y = healthBar.y + 70;

    		uiGroup.cameras = [camHUD];
    		noteGroup.cameras = [camHUD];
    		comboGroup.cameras = [camHUD];

    		startingSong = true;

    		#if LUA_ALLOWED
    		for (notetype in noteTypes)
    			startLuasNamed('custom_notetypes/' + notetype + '.lua');
    		for (event in eventsPushed)
    			startLuasNamed('custom_events/' + event + '.lua');
    		#end

    		#if HSCRIPT_ALLOWED
    		for (notetype in noteTypes)
    			startHScriptsNamed('custom_notetypes/' + notetype + '.hx');
    		for (event in eventsPushed)
    			startHScriptsNamed('custom_events/' + event + '.hx');
    		#end
    		noteTypes = null;
    		eventsPushed = null;

    		// SONG SPECIFIC SCRIPTS
    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		for (folder in Mods.directoriesWithFile(Paths.getSharedPath(), 'data/$songName/'))
    			for (file in FileSystem.readDirectory(folder))
    			{
    				#if LUA_ALLOWED
    				if(file.toLowerCase().endsWith('.lua'))
    					new FunkinLua(folder + file);
    				#end

    				#if HSCRIPT_ALLOWED
    				if(file.toLowerCase().endsWith('.hx'))
    					initHScript(folder + file);
    				#end
    			}
    		#end

    		if(eventNotes.length > 0)
    		{
    			for (event in eventNotes) event.strumTime -= eventEarlyTrigger(event);
    			eventNotes.sort(sortByTime);
    		}

    		startCallback();
    		RecalculateRating(false, false);

    		FlxG.stage.addEventListener(KeyboardEvent.KEY_DOWN, onKeyPress);
    		FlxG.stage.addEventListener(KeyboardEvent.KEY_UP, onKeyRelease);

    		//PRECACHING THINGS THAT GET USED FREQUENTLY TO AVOID LAGSPIKES
    		if(ClientPrefs.data.hitsoundVolume > 0) Paths.sound('hitsound');
    		if(!ClientPrefs.data.ghostTapping) for (i in 1...4) Paths.sound('missnote$i');
    		Paths.image('alphabet');

    		if (PauseSubState.songName != null)
    			Paths.music(PauseSubState.songName);
    		else if(Paths.formatToSongPath(ClientPrefs.data.pauseMusic) != 'none')
    			Paths.music(Paths.formatToSongPath(ClientPrefs.data.pauseMusic));

    		resetRPC();

    		stagesFunc(function(stage:BaseStage) stage.createPost());
    		callOnScripts('onCreatePost');

    		var splash:NoteSplash = new NoteSplash();
    		grpNoteSplashes.add(splash);
    		splash.alpha = 0.000001; //cant make it invisible or it won't allow precaching

    		this.create();
    		Paths.clearUnusedMemory();

    		cacheCountdown();
    		cachePopUpScore();

    		if(eventNotes.length < 1) checkEventNote();
    	}
    public function goodNoteHit(note:Note):Void
    	{
    		if(note.wasGoodHit) return;
    		if(cpuControlled && note.ignoreNote) return;

    		var isSus:Bool = note.isSustainNote; //GET OUT OF MY HEAD, GET OUT OF MY HEAD, GET OUT OF MY HEAD
    		var leData:Int = Math.round(Math.abs(note.noteData));
    		var leType:String = note.noteType;

    		var result:Dynamic = callOnLuas('goodNoteHitPre', [notes.members.indexOf(note), leData, leType, isSus]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) result = callOnHScript('goodNoteHitPre', [note]);

    		if(result == LuaUtils.Function_Stop) return;

    		note.wasGoodHit = true;

    		if (note.hitsoundVolume > 0 && !note.hitsoundDisabled)
    			FlxG.sound.play(Paths.sound(note.hitsound), note.hitsoundVolume);

    		if(!note.hitCausesMiss) //Common notes
    		{
    			if(!note.noAnimation)
    			{
    				var animToPlay:String = singAnimations[Std.int(Math.abs(Math.min(singAnimations.length-1, note.noteData)))] + note.animSuffix;

    				var char:Character = boyfriend;
    				var animCheck:String = 'hey';
    				if(note.gfNote)
    				{
    					char = gf;
    					animCheck = 'cheer';
    				}

    				if(char != null)
    				{
    					var canPlay:Bool = true;
    					if(note.isSustainNote)
    					{
    						var holdAnim:String = animToPlay + '-hold';
    						if(char.animation.exists(holdAnim)) animToPlay = holdAnim;
    						if(char.getAnimationName() == holdAnim || char.getAnimationName() == holdAnim + '-loop') canPlay = false;
    					}

    					if(canPlay) char.playAnim(animToPlay, true);
    					char.holdTimer = 0;

    					if(note.noteType == 'Hey!')
    					{
    						if(char.hasAnimation(animCheck))
    						{
    							char.playAnim(animCheck, true);
    							char.specialAnim = true;
    							char.heyTimer = 0.6;
    						}
    					}
    				}
    			}

    			if(!cpuControlled)
    			{
    				var spr = playerStrums.members[note.noteData];
    				if(spr != null) spr.playAnim('confirm', true);
    			}
    			else strumPlayAnim(false, Std.int(Math.abs(note.noteData)), Conductor.stepCrochet * 1.25 / 1000 / playbackRate);
    			vocals.volume = 1;

    			if (!note.isSustainNote)
    			{
    				combo++;
    				if(combo > 9999) combo = 9999;
    				popUpScore(note);
    			}
    			var gainHealth:Bool = true; // prevent health gain, *if* sustains are treated as a singular note
    			if (guitarHeroSustains && note.isSustainNote) gainHealth = false;
    			if (gainHealth) health += note.hitHealth * healthGain;

    		}
    		else //Notes that count as a miss if you hit them (Hurt notes for example)
    		{
    			if(!note.noMissAnimation)
    			{
    				switch(note.noteType)
    				{
    					case 'Hurt Note':
    						if(boyfriend.hasAnimation('hurt'))
    						{
    							boyfriend.playAnim('hurt', true);
    							boyfriend.specialAnim = true;
    						}
    				}
    			}

    			noteMiss(note);
    			if(!note.noteSplashData.disabled && !note.isSustainNote) spawnNoteSplashOnNote(note);
    		}

    		stagesFunc(function(stage:BaseStage) stage.goodNoteHit(note));
    		var result:Dynamic = callOnLuas('goodNoteHit', [notes.members.indexOf(note), leData, leType, isSus]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) callOnHScript('goodNoteHit', [note]);
    		if(!note.isSustainNote) invalidateNote(note);
    	}
    // @ref psych.PhillyStreets.transitionState  相似度 0.57（语义参考，非原始实现）
    // @ref psych.PhillyStreets.transitionState  相似度 0.57（语义参考，非原始实现）
    public function isFadeTransitionSubState():Dynamic {
        // @asm 0x140bd2080  (官方  行 976)
        throw new haxe.Exception("TODO gameplay.PlayState.isFadeTransitionSubState");
    }
    public function moveCamera(isDad:Bool)
    	{
    		if(isDad)
    		{
    			if(dad == null) return;
    			camFollow.setPosition(dad.getMidpoint().x + 150, dad.getMidpoint().y - 100);
    			camFollow.x += dad.cameraPosition[0] + opponentCameraOffset[0];
    			camFollow.y += dad.cameraPosition[1] + opponentCameraOffset[1];
    			tweenCamIn();
    		}
    		else
    		{
    			if(boyfriend == null) return;
    			camFollow.setPosition(boyfriend.getMidpoint().x - 100, boyfriend.getMidpoint().y - 100);
    			camFollow.x -= boyfriend.cameraPosition[0] - boyfriendCameraOffset[0];
    			camFollow.y += boyfriend.cameraPosition[1] + boyfriendCameraOffset[1];

    			if (songName == 'tutorial' && cameraTwn == null && FlxG.camera.zoom != 1)
    			{
    				cameraTwn = FlxTween.tween(FlxG.camera, {zoom: 1}, (Conductor.stepCrochet * 4 / 1000), {ease: FlxEase.elasticInOut, onComplete:
    					function (twn:FlxTween)
    					{
    						cameraTwn = null;
    					}
    				});
    			}
    		}
    	}
    public function new() {
        // @asm 0x140bb9300  (官方  行 79)
        throw new haxe.Exception("TODO gameplay.PlayState.new");
    }
    function noteMiss(daNote:Note):Void { //You didn't hit the key and let it go offscreen, also used by Hurt Notes
    		//Dupe note remove
    		notes.forEachAlive(function(note:Note) {
    			if (daNote != note && daNote.mustPress && daNote.noteData == note.noteData && daNote.isSustainNote == note.isSustainNote && Math.abs(daNote.strumTime - note.strumTime) < 1)
    				invalidateNote(note);
    		});

    		noteMissCommon(daNote.noteData, daNote);
    		stagesFunc(function(stage:BaseStage) stage.noteMiss(daNote));
    		var result:Dynamic = callOnLuas('noteMiss', [notes.members.indexOf(daNote), daNote.noteData, daNote.noteType, daNote.isSustainNote]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) callOnHScript('noteMiss', [daNote]);
    	}
    function noteMissCommon(direction:Int, note:Note = null)
    	{
    		// score and data
    		var subtract:Float = pressMissDamage;
    		if(note != null) subtract = note.missHealth;

    		// GUITAR HERO SUSTAIN CHECK LOL!!!!
    		if (note != null && guitarHeroSustains && note.parent == null) {
    			if(note.tail.length > 0) {
    				note.alpha = 0.35;
    				for(childNote in note.tail) {
    					childNote.alpha = note.alpha;
    					childNote.missed = true;
    					childNote.canBeHit = false;
    					childNote.ignoreNote = true;
    					childNote.tooLate = true;
    				}
    				note.missed = true;
    				note.canBeHit = false;

    				//subtract += 0.385; // you take more damage if playing with this gameplay changer enabled.
    				// i mean its fair :p -Crow
    				subtract *= note.tail.length + 1;
    				// i think it would be fair if damage multiplied based on how long the sustain is -[REDACTED]
    			}

    			if (note.missed)
    				return;
    		}
    		if (note != null && guitarHeroSustains && note.parent != null && note.isSustainNote) {
    			if (note.missed)
    				return;

    			var parentNote:Note = note.parent;
    			if (parentNote.wasGoodHit && parentNote.tail.length > 0) {
    				for (child in parentNote.tail) if (child != note) {
    					child.missed = true;
    					child.canBeHit = false;
    					child.ignoreNote = true;
    					child.tooLate = true;
    				}
    			}
    		}

    		if(instakillOnMiss)
    		{
    			vocals.volume = 0;
    			opponentVocals.volume = 0;
    			doDeathCheck(true);
    		}

    		var lastCombo:Int = combo;
    		combo = 0;

    		health -= subtract * healthLoss;
    		songScore -= 10;
    		if(!endingSong) songMisses++;
    		totalPlayed++;
    		RecalculateRating(true);

    		// play character anims
    		var char:Character = boyfriend;
    		if((note != null && note.gfNote) || (SONG.notes[curSection] != null && SONG.notes[curSection].gfSection)) char = gf;

    		if(char != null && (note == null || !note.noMissAnimation) && char.hasMissAnimations)
    		{
    			var postfix:String = '';
    			if(note != null) postfix = note.animSuffix;

    			var animToPlay:String = singAnimations[Std.int(Math.abs(Math.min(singAnimations.length-1, direction)))] + 'miss' + postfix;
    			char.playAnim(animToPlay, true);

    			if(char != gf && lastCombo > 5 && gf != null && gf.hasAnimation('sad'))
    			{
    				gf.playAnim('sad');
    				gf.specialAnim = true;
    			}
    		}
    		vocals.volume = 0;
    	}
    function noteMissPress(direction:Int = 1):Void //You pressed a key when there was no notes to press for this key
    	{
    		if(ClientPrefs.data.ghostTapping) return; //fuck it

    		noteMissCommon(direction);
    		FlxG.sound.play(Paths.soundRandom('missnote', 1, 3), FlxG.random.float(0.1, 0.2));
    		stagesFunc(function(stage:BaseStage) stage.noteMissPress(direction));
    		callOnScripts('noteMissPress', [direction]);
    	}
    // @ref psych.BaseStage.beatHit  相似度 0.92（语义参考，非原始实现）
    // @ref psych.BaseStage.beatHit  相似度 0.92（语义参考，非原始实现）
    public function onBeatHit():Dynamic {
        // @asm 0x140bd3cb0  (官方  行 1389)
        throw new haxe.Exception("TODO gameplay.PlayState.onBeatHit");
    }
    override public function onFocus():Void
    	{
    		this.onFocus();
    		if (!paused && health > 0)
    		{
    			resetRPC(Conductor.songPosition > 0.0);
    		}
    	}
    override public function onFocusLost():Void
    	{
    		this.onFocusLost();
    		if (!paused && health > 0 && autoUpdateRPC)
    		{
    			DiscordClient.changePresence(detailsPausedText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter());
    		}
    	}
    // @ref psych.MusicPlayer.pauseOrResume  相似度 0.59（语义参考，非原始实现）
    // @ref psych.MusicPlayer.pauseOrResume  相似度 0.59（语义参考，非原始实现）
    public function onResumeFromPause():Dynamic {
        // @asm 0x140bd44b0  (官方  行 2360)
        throw new haxe.Exception("TODO gameplay.PlayState.onResumeFromPause");
    }
    // @ref psych.BaseStage.startSong  相似度 0.82（语义参考，非原始实现）
    // @ref psych.BaseStage.startSong  相似度 0.82（语义参考，非原始实现）
    public function onSongStart():Dynamic {
        // @asm 0x140bd45e0  (官方  行 2347)
        throw new haxe.Exception("TODO gameplay.PlayState.onSongStart");
    }
    function openCharacterEditor()
    	{
    		canResync = false;
    		FlxG.camera.followLerp = 0;
    		persistentUpdate = false;
    		paused = true;

    		if(FlxG.sound.music != null)
    			FlxG.sound.music.stop();
    		if(vocals != null)
    			vocals.pause();
    		if(opponentVocals != null)
    			opponentVocals.pause();

    		#if DISCORD_ALLOWED DiscordClient.resetClientID(); #end
    		MusicBeatState.switchState(new CharacterEditorState(SONG.player2));
    	}
    function openChartEditor()
    	{
    		canResync = false;
    		FlxG.camera.followLerp = 0;
    		persistentUpdate = false;
    		chartingMode = true;
    		paused = true;

    		if(FlxG.sound.music != null)
    			FlxG.sound.music.stop();
    		if(vocals != null)
    			vocals.pause();
    		if(opponentVocals != null)
    			opponentVocals.pause();

    		#if DISCORD_ALLOWED
    		DiscordClient.changePresence("Chart Editor", null, null, true);
    		DiscordClient.resetClientID();
    		#end

    		MusicBeatState.switchState(new ChartingState());
    	}
    function openPauseMenu()
    	{
    		FlxG.camera.followLerp = 0;
    		persistentUpdate = false;
    		persistentDraw = true;
    		paused = true;

    		if(FlxG.sound.music != null) {
    			FlxG.sound.music.pause();
    			vocals.pause();
    			opponentVocals.pause();
    		}
    		if(!cpuControlled)
    		{
    			for (note in playerStrums)
    				if(note.animation.curAnim != null && note.animation.curAnim.name != 'static')
    				{
    					note.playAnim('static');
    					note.resetAnim = 0;
    				}
    		}
    		openSubState(new PauseSubState());

    		#if DISCORD_ALLOWED
    		if(autoUpdateRPC) DiscordClient.changePresence(detailsPausedText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter());
    		#end
    	}
    function openSubState(SubState:FlxSubState)
    	{
    		stagesFunc(function(stage:BaseStage) stage.openSubState(SubState));
    		if (paused)
    		{
    			if (FlxG.sound.music != null)
    			{
    				FlxG.sound.music.pause();
    				vocals.pause();
    				opponentVocals.pause();
    			}
    			FlxTimer.globalManager.forEach(function(tmr:FlxTimer) if(!tmr.finished) tmr.active = false);
    			FlxTween.globalManager.forEach(function(twn:FlxTween) if(!twn.finished) twn.active = false);
    		}

    		this.openSubState(SubState);
    	}
    function opponentNoteHit(note:Note):Void
    	{
    		var result:Dynamic = callOnLuas('opponentNoteHitPre', [notes.members.indexOf(note), Math.abs(note.noteData), note.noteType, note.isSustainNote]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) result = callOnHScript('opponentNoteHitPre', [note]);

    		if(result == LuaUtils.Function_Stop) return;

    		if (songName != 'tutorial')
    			camZooming = true;

    		if(note.noteType == 'Hey!' && dad.hasAnimation('hey'))
    		{
    			dad.playAnim('hey', true);
    			dad.specialAnim = true;
    			dad.heyTimer = 0.6;
    		}
    		else if(!note.noAnimation)
    		{
    			var char:Character = dad;
    			var animToPlay:String = singAnimations[Std.int(Math.abs(Math.min(singAnimations.length-1, note.noteData)))] + note.animSuffix;
    			if(note.gfNote) char = gf;

    			if(char != null)
    			{
    				var canPlay:Bool = true;
    				if(note.isSustainNote)
    				{
    					var holdAnim:String = animToPlay + '-hold';
    					if(char.animation.exists(holdAnim)) animToPlay = holdAnim;
    					if(char.getAnimationName() == holdAnim || char.getAnimationName() == holdAnim + '-loop') canPlay = false;
    				}

    				if(canPlay) char.playAnim(animToPlay, true);
    				char.holdTimer = 0;
    			}
    		}

    		if(opponentVocals.length <= 0) vocals.volume = 1;
    		strumPlayAnim(true, Std.int(Math.abs(note.noteData)), Conductor.stepCrochet * 1.25 / 1000 / playbackRate);
    		note.hitByOpponent = true;

    		stagesFunc(function(stage:BaseStage) stage.opponentNoteHit(note));
    		var result:Dynamic = callOnLuas('opponentNoteHit', [notes.members.indexOf(note), Math.abs(note.noteData), note.noteType, note.isSustainNote]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) callOnHScript('opponentNoteHit', [note]);

    		if (!note.isSustainNote) invalidateNote(note);
    	}
    private function popUpScore(note:Note = null):Void
    	{
    		var noteDiff:Float = Math.abs(note.strumTime - Conductor.songPosition + ClientPrefs.data.ratingOffset);
    		vocals.volume = 1;

    		if (!ClientPrefs.data.comboStacking && comboGroup.members.length > 0)
    		{
    			for (spr in comboGroup)
    			{
    				if(spr == null) continue;

    				comboGroup.remove(spr);
    				spr.destroy();
    			}
    		}

    		var placement:Float = FlxG.width * 0.35;
    		var rating:FlxSprite = new FlxSprite();
    		var score:Int = 350;

    		//tryna do MS based judgment due to popular demand
    		var daRating:Rating = Conductor.judgeNote(ratingsData, noteDiff / playbackRate);

    		totalNotesHit += daRating.ratingMod;
    		note.ratingMod = daRating.ratingMod;
    		if(!note.ratingDisabled) daRating.hits++;
    		note.rating = daRating.name;
    		score = daRating.score;

    		if(daRating.noteSplash && !note.noteSplashData.disabled)
    			spawnNoteSplashOnNote(note);

    		if(!cpuControlled) {
    			songScore += score;
    			if(!note.ratingDisabled)
    			{
    				songHits++;
    				totalPlayed++;
    				RecalculateRating(false);
    			}
    		}

    		var uiFolder:String = "";
    		var antialias:Bool = ClientPrefs.data.antialiasing;
    		if (stageUI != "normal")
    		{
    			uiFolder = uiPrefix + "UI/";
    			antialias = !isPixelStage;
    		}

    		rating.loadGraphic(Paths.image(uiFolder + daRating.image + uiPostfix));
    		rating.screenCenter();
    		rating.x = placement - 40;
    		rating.y -= 60;
    		rating.acceleration.y = 550 * playbackRate * playbackRate;
    		rating.velocity.y -= FlxG.random.int(140, 175) * playbackRate;
    		rating.velocity.x -= FlxG.random.int(0, 10) * playbackRate;
    		rating.visible = (!ClientPrefs.data.hideHud && showRating);
    		rating.x += ClientPrefs.data.comboOffset[0];
    		rating.y -= ClientPrefs.data.comboOffset[1];
    		rating.antialiasing = antialias;

    		var comboSpr:FlxSprite = new FlxSprite().loadGraphic(Paths.image(uiFolder + 'combo' + uiPostfix));
    		comboSpr.screenCenter();
    		comboSpr.x = placement;
    		comboSpr.acceleration.y = FlxG.random.int(200, 300) * playbackRate * playbackRate;
    		comboSpr.velocity.y -= FlxG.random.int(140, 160) * playbackRate;
    		comboSpr.visible = (!ClientPrefs.data.hideHud && showCombo);
    		comboSpr.x += ClientPrefs.data.comboOffset[0];
    		comboSpr.y -= ClientPrefs.data.comboOffset[1];
    		comboSpr.antialiasing = antialias;
    		comboSpr.y += 60;
    		comboSpr.velocity.x += FlxG.random.int(1, 10) * playbackRate;
    		comboGroup.add(rating);

    		if (!PlayState.isPixelStage)
    		{
    			rating.setGraphicSize(Std.int(rating.width * 0.7));
    			comboSpr.setGraphicSize(Std.int(comboSpr.width * 0.7));
    		}
    		else
    		{
    			rating.setGraphicSize(Std.int(rating.width * daPixelZoom * 0.85));
    			comboSpr.setGraphicSize(Std.int(comboSpr.width * daPixelZoom * 0.85));
    		}

    		comboSpr.updateHitbox();
    		rating.updateHitbox();

    		var daLoop:Int = 0;
    		var xThing:Float = 0;
    		if (showCombo)
    			comboGroup.add(comboSpr);

    		var separatedScore:String = Std.string(combo).lpad('0', 3);
    		for (i in 0...separatedScore.length)
    		{
    			var numScore:FlxSprite = new FlxSprite().loadGraphic(Paths.image(uiFolder + 'num' + Std.parseInt(separatedScore.charAt(i)) + uiPostfix));
    			numScore.screenCenter();
    			numScore.x = placement + (43 * daLoop) - 90 + ClientPrefs.data.comboOffset[2];
    			numScore.y += 80 - ClientPrefs.data.comboOffset[3];

    			if (!PlayState.isPixelStage) numScore.setGraphicSize(Std.int(numScore.width * 0.5));
    			else numScore.setGraphicSize(Std.int(numScore.width * daPixelZoom));
    			numScore.updateHitbox();

    			numScore.acceleration.y = FlxG.random.int(200, 300) * playbackRate * playbackRate;
    			numScore.velocity.y -= FlxG.random.int(140, 160) * playbackRate;
    			numScore.velocity.x = FlxG.random.float(-5, 5) * playbackRate;
    			numScore.visible = !ClientPrefs.data.hideHud;
    			numScore.antialiasing = antialias;

    			//if (combo >= 10 || combo == 0)
    			if(showComboNum)
    				comboGroup.add(numScore);

    			FlxTween.tween(numScore, {alpha: 0}, 0.2 / playbackRate, {
    				onComplete: function(tween:FlxTween)
    				{
    					numScore.destroy();
    				},
    				startDelay: Conductor.crochet * 0.002 / playbackRate
    			});

    			daLoop++;
    			if(numScore.x > xThing) xThing = numScore.x;
    		}
    		comboSpr.x = xThing + 50;
    		FlxTween.tween(rating, {alpha: 0}, 0.2 / playbackRate, {
    			startDelay: Conductor.crochet * 0.001 / playbackRate
    		});

    		FlxTween.tween(comboSpr, {alpha: 0}, 0.2 / playbackRate, {
    			onComplete: function(tween:FlxTween)
    			{
    				comboSpr.destroy();
    				rating.destroy();
    			},
    			startDelay: Conductor.crochet * 0.002 / playbackRate
    		});
    	}
    // @ref psych.PhillyTrain.restart  相似度 0.54（语义参考，非原始实现）
    // @ref psych.PhillyTrain.restart  相似度 0.54（语义参考，非原始实现）
    public function quickRestart():Dynamic {
        // @asm 0x140bd96c0  (官方  行 2378)
        throw new haxe.Exception("TODO gameplay.PlayState.quickRestart");
    }
    public function reloadHealthBarColors() {
    		healthBar.setColors(FlxColor.fromRGB(dad.healthColorArray[0], dad.healthColorArray[1], dad.healthColorArray[2]),
    			FlxColor.fromRGB(boyfriend.healthColorArray[0], boyfriend.healthColorArray[1], boyfriend.healthColorArray[2]));
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function resetDynamicCamera():Dynamic {
        // @asm 0x140bd9d90  (官方  行 2376)
        throw new haxe.Exception("TODO gameplay.PlayState.resetDynamicCamera");
    }
    function resetRPC(?showTime:Bool = false)
    	{
    		#if DISCORD_ALLOWED
    		if(!autoUpdateRPC) return;

    		if (showTime)
    			DiscordClient.changePresence(detailsText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter(), true, songLength - Conductor.songPosition - ClientPrefs.data.noteOffset);
    		else
    			DiscordClient.changePresence(detailsText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter());
    		#end
    	}
    // @ref psych.Paths.returnSound  相似度 0.45（语义参考，非原始实现）
    // @ref psych.Paths.returnSound  相似度 0.45（语义参考，非原始实现）
    public function returnStrum():Dynamic {
        // @asm 0x140bda030  (官方  行 1377)
        throw new haxe.Exception("TODO gameplay.PlayState.returnStrum");
    }
    function set_health(value:Float):Float // You can alter how icon animations work here
    	{
    		value = FlxMath.roundDecimal(value, 5); //Fix Float imprecision
    		if(!iconsAnimations || healthBar == null || !healthBar.enabled || healthBar.valueFunction == null)
    		{
    			health = value;
    			return health;
    		}

    		// update health bar
    		health = value;
    		var newPercent:Null<Float> = FlxMath.remapToRange(FlxMath.bound(healthBar.valueFunction(), healthBar.bounds.min, healthBar.bounds.max), healthBar.bounds.min, healthBar.bounds.max, 0, 100);
    		healthBar.percent = (newPercent != null ? newPercent : 0);

    		iconP1.animation.curAnim.curFrame = (healthBar.percent < 20) ? 1 : 0; //If health is under 20%, change player icon to frame 1 (losing icon), otherwise, frame 0 (normal)
    		iconP2.animation.curAnim.curFrame = (healthBar.percent > 80) ? 1 : 0; //If health is over 80%, change opponent icon to frame 1 (losing icon), otherwise, frame 0 (normal)
    		return health;
    	}
    public function skipDialogue() {
    		callOnScripts('onSkipDialogue', [dialogueCount]);
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function snapStrum():Dynamic {
        // @asm 0x140bdaaa0  (官方  行 1384)
        throw new haxe.Exception("TODO gameplay.PlayState.snapStrum");
    }
    public static function sortByTime(Obj1:Dynamic, Obj2:Dynamic):Int
    		return FlxSort.byValues(FlxSort.ASCENDING, Obj1.strumTime, Obj2.strumTime);

    	function makeEvent(event:Array<Dynamic>, i:Int)
    	{
    		var subEvent:EventNote = {
    			strumTime: event[0] + ClientPrefs.data.noteOffset,
    			event: event[1][i][0],
    			value1: event[1][i][1],
    			value2: event[1][i][2]
    		};
    		eventNotes.push(subEvent);
    		eventPushed(subEvent);
    		callOnScripts('onEventPushed', [subEvent.event, subEvent.value1 != null ? subEvent.value1 : '', subEvent.value2 != null ? subEvent.value2 : '', subEvent.strumTime]);
    	}
    public static function sortHitNotes(a:Note, b:Note):Int
    	{
    		if (a.lowPriority && !b.lowPriority)
    			return 1;
    		else if (!a.lowPriority && b.lowPriority)
    			return -1;

    		return FlxSort.byValues(FlxSort.ASCENDING, a.strumTime, b.strumTime);
    	}
    public function startDialogue(dialogueFile:DialogueFile, ?song:String = null):Void
    	{
    		// TO DO: Make this more flexible, maybe?
    		if(psychDialogue != null) return;

    		if(dialogueFile.dialogue.length > 0) {
    			inCutscene = true;
    			psychDialogue = new DialogueBoxPsych(dialogueFile, song);
    			psychDialogue.scrollFactor.set();
    			if(endingSong) {
    				psychDialogue.finishThing = function() {
    					psychDialogue = null;
    					endSong();
    				}
    			} else {
    				psychDialogue.finishThing = function() {
    					psychDialogue = null;
    					startCountdown();
    				}
    			}
    			psychDialogue.nextDialogueThing = startNextDialogue;
    			psychDialogue.skipDialogueThing = skipDialogue;
    			psychDialogue.cameras = [camHUD];
    			add(psychDialogue);
    		} else {
    			FlxG.log.warn('Your dialogue file is badly formatted!');
    			startAndEnd();
    		}
    	}
    public function startNextDialogue() {
    		dialogueCount++;
    		callOnScripts('onNextDialogue', [dialogueCount]);
    	}
    public function startVideo(name:String, forMidSong:Bool = false, canSkip:Bool = true, loop:Bool = false, playOnLoad:Bool = true)
    	{
    		#if VIDEOS_ALLOWED
    		inCutscene = !forMidSong;
    		canPause = forMidSong;

    		var foundFile:Bool = false;
    		var fileName:String = Paths.video(name);

    		#if sys
    		if (FileSystem.exists(fileName))
    		#else
    		if (OpenFlAssets.exists(fileName))
    		#end
    		foundFile = true;

    		if (foundFile)
    		{
    			videoCutscene = new VideoSprite(fileName, forMidSong, canSkip, loop);
    			if(forMidSong) videoCutscene.videoSprite.bitmap.rate = playbackRate;

    			// Finish callback
    			if (!forMidSong)
    			{
    				function onVideoEnd()
    				{
    					if (!isDead && generatedMusic && PlayState.SONG.notes[Std.int(curStep / 16)] != null && !endingSong && !isCameraOnForcedPos)
    					{
    						moveCameraSection();
    						FlxG.camera.snapToTarget();
    					}
    					videoCutscene = null;
    					canPause = true;
    					inCutscene = false;
    					startAndEnd();
    				}
    				videoCutscene.finishCallback = onVideoEnd;
    				videoCutscene.onSkip = onVideoEnd;
    			}
    			if (GameOverSubstate.instance != null && isDead) GameOverSubstate.instance.add(videoCutscene);
    			else add(videoCutscene);

    			if (playOnLoad)
    				videoCutscene.play();
    			return videoCutscene;
    		}
    		#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    		else addTextToDebug("Video not found: " + fileName, FlxColor.RED);
    		#else
    		else FlxG.log.error("Video not found: " + fileName);
    		#end
    		#else
    		FlxG.log.warn('Platform not supported!');
    		startAndEnd();
    		#end
    		return null;
    	}
    public function triggerEvent(eventName:String, value1:String, value2:String, strumTime:Float) {
    		var flValue1:Null<Float> = Std.parseFloat(value1);
    		var flValue2:Null<Float> = Std.parseFloat(value2);
    		if(Math.isNaN(flValue1)) flValue1 = null;
    		if(Math.isNaN(flValue2)) flValue2 = null;

    		switch(eventName) {
    			case 'Hey!':
    				var value:Int = 2;
    				switch(value1.toLowerCase().trim()) {
    					case 'bf' | 'boyfriend' | '0':
    						value = 0;
    					case 'gf' | 'girlfriend' | '1':
    						value = 1;
    				}

    				if(flValue2 == null || flValue2 <= 0) flValue2 = 0.6;

    				if(value != 0) {
    					if(dad.curCharacter.startsWith('gf')) { //Tutorial GF is actually Dad! The GF is an imposter!! ding ding ding ding ding ding ding, dindinding, end my suffering
    						dad.playAnim('cheer', true);
    						dad.specialAnim = true;
    						dad.heyTimer = flValue2;
    					} else if (gf != null) {
    						gf.playAnim('cheer', true);
    						gf.specialAnim = true;
    						gf.heyTimer = flValue2;
    					}
    				}
    				if(value != 1) {
    					boyfriend.playAnim('hey', true);
    					boyfriend.specialAnim = true;
    					boyfriend.heyTimer = flValue2;
    				}

    			case 'Set GF Speed':
    				if(flValue1 == null || flValue1 < 1) flValue1 = 1;
    				gfSpeed = Math.round(flValue1);

    			case 'Add Camera Zoom':
    				if(ClientPrefs.data.camZooms && FlxG.camera.zoom < 1.35) {
    					if(flValue1 == null) flValue1 = 0.015;
    					if(flValue2 == null) flValue2 = 0.03;

    					FlxG.camera.zoom += flValue1;
    					camHUD.zoom += flValue2;
    				}

    			case 'Play Animation':
    				//trace('Anim to play: ' + value1);
    				var char:Character = dad;
    				switch(value2.toLowerCase().trim()) {
    					case 'bf' | 'boyfriend':
    						char = boyfriend;
    					case 'gf' | 'girlfriend':
    						char = gf;
    					default:
    						if(flValue2 == null) flValue2 = 0;
    						switch(Math.round(flValue2)) {
    							case 1: char = boyfriend;
    							case 2: char = gf;
    						}
    				}

    				if (char != null)
    				{
    					char.playAnim(value1, true);
    					char.specialAnim = true;
    				}

    			case 'Camera Follow Pos':
    				if(camFollow != null)
    				{
    					isCameraOnForcedPos = false;
    					if(flValue1 != null || flValue2 != null)
    					{
    						isCameraOnForcedPos = true;
    						if(flValue1 == null) flValue1 = 0;
    						if(flValue2 == null) flValue2 = 0;
    						camFollow.x = flValue1;
    						camFollow.y = flValue2;
    					}
    				}

    			case 'Alt Idle Animation':
    				var char:Character = dad;
    				switch(value1.toLowerCase().trim()) {
    					case 'gf' | 'girlfriend':
    						char = gf;
    					case 'boyfriend' | 'bf':
    						char = boyfriend;
    					default:
    						var val:Int = Std.parseInt(value1);
    						if(Math.isNaN(val)) val = 0;

    						switch(val) {
    							case 1: char = boyfriend;
    							case 2: char = gf;
    						}
    				}

    				if (char != null)
    				{
    					char.idleSuffix = value2;
    					char.recalculateDanceIdle();
    				}

    			case 'Screen Shake':
    				var valuesArray:Array<String> = [value1, value2];
    				var targetsArray:Array<FlxCamera> = [camGame, camHUD];
    				for (i in 0...targetsArray.length) {
    					var split:Array<String> = valuesArray[i].split(',');
    					var duration:Float = 0;
    					var intensity:Float = 0;
    					if(split[0] != null) duration = Std.parseFloat(split[0].trim());
    					if(split[1] != null) intensity = Std.parseFloat(split[1].trim());
    					if(Math.isNaN(duration)) duration = 0;
    					if(Math.isNaN(intensity)) intensity = 0;

    					if(duration > 0 && intensity != 0) {
    						targetsArray[i].shake(intensity, duration);
    					}
    				}


    			case 'Change Character':
    				var charType:Int = 0;
    				switch(value1.toLowerCase().trim()) {
    					case 'gf' | 'girlfriend':
    						charType = 2;
    					case 'dad' | 'opponent':
    						charType = 1;
    					default:
    						charType = Std.parseInt(value1);
    						if(Math.isNaN(charType)) charType = 0;
    				}

    				switch(charType) {
    					case 0:
    						if(boyfriend.curCharacter != value2) {
    							if(!boyfriendMap.exists(value2)) {
    								addCharacterToList(value2, charType);
    							}

    							var lastAlpha:Float = boyfriend.alpha;
    							boyfriend.alpha = 0.00001;
    							boyfriend = boyfriendMap.get(value2);
    							boyfriend.alpha = lastAlpha;
    							iconP1.changeIcon(boyfriend.healthIcon);
    						}
    						setOnScripts('boyfriendName', boyfriend.curCharacter);

    					case 1:
    						if(dad.curCharacter != value2) {
    							if(!dadMap.exists(value2)) {
    								addCharacterToList(value2, charType);
    							}

    							var wasGf:Bool = dad.curCharacter.startsWith('gf-') || dad.curCharacter == 'gf';
    							var lastAlpha:Float = dad.alpha;
    							dad.alpha = 0.00001;
    							dad = dadMap.get(value2);
    							if(!dad.curCharacter.startsWith('gf-') && dad.curCharacter != 'gf') {
    								if(wasGf && gf != null) {
    									gf.visible = true;
    								}
    							} else if(gf != null) {
    								gf.visible = false;
    							}
    							dad.alpha = lastAlpha;
    							iconP2.changeIcon(dad.healthIcon);
    						}
    						setOnScripts('dadName', dad.curCharacter);

    					case 2:
    						if(gf != null)
    						{
    							if(gf.curCharacter != value2)
    							{
    								if(!gfMap.exists(value2)) {
    									addCharacterToList(value2, charType);
    								}

    								var lastAlpha:Float = gf.alpha;
    								gf.alpha = 0.00001;
    								gf = gfMap.get(value2);
    								gf.alpha = lastAlpha;
    							}
    							setOnScripts('gfName', gf.curCharacter);
    						}
    				}
    				reloadHealthBarColors();

    			case 'Change Scroll Speed':
    				if (songSpeedType != "constant")
    				{
    					if(flValue1 == null) flValue1 = 1;
    					if(flValue2 == null) flValue2 = 0;

    					var newValue:Float = SONG.speed * ClientPrefs.getGameplaySetting('scrollspeed') * flValue1;
    					if(flValue2 <= 0)
    						songSpeed = newValue;
    					else
    						songSpeedTween = FlxTween.tween(this, {songSpeed: newValue}, flValue2 / playbackRate, {ease: FlxEase.linear, onComplete:
    							function (twn:FlxTween)
    							{
    								songSpeedTween = null;
    							}
    						});
    				}

    			case 'Set Property':
    				try
    				{
    					var trueValue:Dynamic = value2.trim();
    					if (trueValue == 'true' || trueValue == 'false') trueValue = trueValue == 'true';
    					else if (flValue2 != null) trueValue = flValue2;
    					else trueValue = value2;

    					var split:Array<String> = value1.split('.');
    					if(split.length > 1) {
    						LuaUtils.setVarInArray(LuaUtils.getPropertyLoop(split), split[split.length-1], trueValue);
    					} else {
    						LuaUtils.setVarInArray(this, value1, trueValue);
    					}
    				}
    				catch(e:Dynamic)
    				{
    					var len:Int = e.message.indexOf('\n') + 1;
    					if(len <= 0) len = e.message.length;
    					#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    					addTextToDebug('ERROR ("Set Property" Event) - ' + e.message.substr(0, len), FlxColor.RED);
    					#else
    					FlxG.log.warn('ERROR ("Set Property" Event) - ' + e.message.substr(0, len));
    					#end
    				}

    			case 'Play Sound':
    				if(flValue2 == null) flValue2 = 1;
    				FlxG.sound.play(Paths.sound(value1), flValue2);
    		}

    		stagesFunc(function(stage:BaseStage) stage.eventCalled(eventName, value1, value2, flValue1, flValue2, strumTime));
    		callOnScripts('onEvent', [eventName, value1, value2, strumTime]);
    	}
    override public function update(elapsed:Float)
    	{
    		if(!inCutscene && !paused && !freezeCamera) {
    			FlxG.camera.followLerp = 0.04 * cameraSpeed * playbackRate;
    			var idleAnim:Bool = (boyfriend.getAnimationName().startsWith('idle') || boyfriend.getAnimationName().startsWith('danceLeft') || boyfriend.getAnimationName().startsWith('danceRight'));
    			if(!startingSong && !endingSong && idleAnim) {
    				boyfriendIdleTime += elapsed;
    				if(boyfriendIdleTime >= 0.15) { // Kind of a mercy thing for making the achievement easier to get as it's apparently frustrating to some playerss
    					boyfriendIdled = true;
    				}
    			} else {
    				boyfriendIdleTime = 0;
    			}
    		}
    		else FlxG.camera.followLerp = 0;
    		callOnScripts('onUpdate', [elapsed]);

    		this.update(elapsed);

    		setOnScripts('curDecStep', curDecStep);
    		setOnScripts('curDecBeat', curDecBeat);

    		if(botplayTxt != null && botplayTxt.visible) {
    			botplaySine += 180 * elapsed;
    			botplayTxt.alpha = 1 - Math.sin((Math.PI * botplaySine) / 180);
    		}

    		if (controls.PAUSE && startedCountdown && canPause)
    		{
    			var ret:Dynamic = callOnScripts('onPause', null, true);
    			if(ret != LuaUtils.Function_Stop) {
    				openPauseMenu();
    			}
    		}

    		if(!endingSong && !inCutscene && allowDebugKeys)
    		{
    			if (controls.justPressed('debug_1'))
    				openChartEditor();
    			else if (controls.justPressed('debug_2'))
    				openCharacterEditor();
    		}

    		if (healthBar.bounds.max != null && health > healthBar.bounds.max)
    			health = healthBar.bounds.max;

    		updateIconsScale(elapsed);
    		updateIconsPosition();

    		if (startedCountdown && !paused)
    		{
    			Conductor.songPosition += elapsed * 1000 * playbackRate;
    			if (Conductor.songPosition >= Conductor.offset)
    			{
    				Conductor.songPosition = FlxMath.lerp(FlxG.sound.music.time + Conductor.offset, Conductor.songPosition, Math.exp(-elapsed * 5));
    				var timeDiff:Float = Math.abs((FlxG.sound.music.time + Conductor.offset) - Conductor.songPosition);
    				if (timeDiff > 1000 * playbackRate)
    					Conductor.songPosition = Conductor.songPosition + 1000 * FlxMath.signOf(timeDiff);
    			}
    		}

    		if (startingSong)
    		{
    			if (startedCountdown && Conductor.songPosition >= Conductor.offset)
    				startSong();
    			else if(!startedCountdown)
    				Conductor.songPosition = -Conductor.crochet * 5 + Conductor.offset;
    		}
    		else if (!paused && updateTime)
    		{
    			var curTime:Float = Math.max(0, Conductor.songPosition - ClientPrefs.data.noteOffset);
    			songPercent = (curTime / songLength);

    			var songCalc:Float = (songLength - curTime);
    			if(ClientPrefs.data.timeBarType == 'Time Elapsed') songCalc = curTime;

    			var secondsTotal:Int = Math.floor(songCalc / 1000);
    			if(secondsTotal < 0) secondsTotal = 0;

    			if(ClientPrefs.data.timeBarType != 'Song Name')
    				timeTxt.text = FlxStringUtil.formatTime(secondsTotal, false);
    		}

    		if (camZooming)
    		{
    			FlxG.camera.zoom = FlxMath.lerp(defaultCamZoom, FlxG.camera.zoom, Math.exp(-elapsed * 3.125 * camZoomingDecay * playbackRate));
    			camHUD.zoom = FlxMath.lerp(1, camHUD.zoom, Math.exp(-elapsed * 3.125 * camZoomingDecay * playbackRate));
    		}

    		FlxG.watch.addQuick("secShit", curSection);
    		FlxG.watch.addQuick("beatShit", curBeat);
    		FlxG.watch.addQuick("stepShit", curStep);

    		// RESET = Quick Game Over Screen
    		if (!ClientPrefs.data.noReset && controls.RESET && canReset && !inCutscene && startedCountdown && !endingSong)
    		{
    			health = 0;
    			trace("RESET = True");
    		}
    		doDeathCheck();

    		if (unspawnNotes[0] != null)
    		{
    			var time:Float = spawnTime * playbackRate;
    			if(songSpeed < 1) time /= songSpeed;
    			if(unspawnNotes[0].multSpeed < 1) time /= unspawnNotes[0].multSpeed;

    			while (unspawnNotes.length > 0 && unspawnNotes[0].strumTime - Conductor.songPosition < time)
    			{
    				var dunceNote:Note = unspawnNotes[0];
    				notes.insert(0, dunceNote);
    				dunceNote.spawned = true;

    				callOnLuas('onSpawnNote', [notes.members.indexOf(dunceNote), dunceNote.noteData, dunceNote.noteType, dunceNote.isSustainNote, dunceNote.strumTime]);
    				callOnHScript('onSpawnNote', [dunceNote]);

    				var index:Int = unspawnNotes.indexOf(dunceNote);
    				unspawnNotes.splice(index, 1);
    			}
    		}

    		if (generatedMusic)
    		{
    			if(!inCutscene)
    			{
    				if(!cpuControlled)
    					keysCheck();
    				else
    					playerDance();

    				if(notes.length > 0)
    				{
    					if(startedCountdown)
    					{
    						var fakeCrochet:Float = (60 / SONG.bpm) * 1000;
    						var i:Int = 0;
    						while(i < notes.length)
    						{
    							var daNote:Note = notes.members[i];
    							if(daNote == null) continue;

    							var strumGroup:FlxTypedGroup<StrumNote> = playerStrums;
    							if(!daNote.mustPress) strumGroup = opponentStrums;

    							var strum:StrumNote = strumGroup.members[daNote.noteData];
    							daNote.followStrumNote(strum, fakeCrochet, songSpeed / playbackRate);

    							if(daNote.mustPress)
    							{
    								if(cpuControlled && !daNote.blockHit && daNote.canBeHit && (daNote.isSustainNote || daNote.strumTime <= Conductor.songPosition))
    									goodNoteHit(daNote);
    							}
    							else if (daNote.wasGoodHit && !daNote.hitByOpponent && !daNote.ignoreNote)
    								opponentNoteHit(daNote);

    							if(daNote.isSustainNote && strum.sustainReduce) daNote.clipToStrumNote(strum);

    							// Kill extremely late notes and cause misses
    							if (Conductor.songPosition - daNote.strumTime > noteKillOffset)
    							{
    								if (daNote.mustPress && !cpuControlled && !daNote.ignoreNote && !endingSong && (daNote.tooLate || !daNote.wasGoodHit))
    									noteMiss(daNote);

    								daNote.active = daNote.visible = false;
    								invalidateNote(daNote);
    							}
    							if(daNote.exists) i++;
    						}
    					}
    					else
    					{
    						notes.forEachAlive(function(daNote:Note)
    						{
    							daNote.canBeHit = false;
    							daNote.wasGoodHit = false;
    						});
    					}
    				}
    			}
    			checkEventNote();
    		}

    		#if debug
    		if(!endingSong && !startingSong) {
    			if (FlxG.keys.justPressed.ONE) {
    				KillNotes();
    				FlxG.sound.music.onComplete();
    			}
    			if(FlxG.keys.justPressed.TWO) { //Go 10 seconds into the future :O
    				setSongTime(Conductor.songPosition + 10000);
    				clearNotesBefore(Conductor.songPosition);
    			}
    		}
    		#end

    		setOnScripts('botPlay', cpuControlled);
    		callOnScripts('onUpdatePost', [elapsed]);
    	}
    // @ref psych.CustomFadeTransition.update  相似度 0.54（语义参考，非原始实现）
    // @ref psych.CustomFadeTransition.update  相似度 0.54（语义参考，非原始实现）
    public function updateShadows():Dynamic {
        // @asm 0x140bde2d0  (官方  行 1269)
        throw new haxe.Exception("TODO gameplay.PlayState.updateShadows");
    }
    // @ref flixel.FlxCamera.updateShake  相似度 0.71（语义参考，非原始实现）
    // @ref flixel.FlxCamera.updateShake  相似度 0.71（语义参考，非原始实现）
    public function updateStrumShake():Dynamic {
        // @asm 0x140bdfe20  (官方  行 1353)
        throw new haxe.Exception("TODO gameplay.PlayState.updateStrumShake");
    }
}
