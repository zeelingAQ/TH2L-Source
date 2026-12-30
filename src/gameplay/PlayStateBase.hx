package gameplay;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PlayStateBase extends MusicBeatState {
    // ---- 字段（成员表实证，3 个）----
    public var playbackRate:Dynamic;
    public var songSpeed:Dynamic;
    public var loopSong:Dynamic;

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _triggerSongLoop():Dynamic {
        // @asm 0x1406f7930  (官方  行 246)
        throw new haxe.Exception("TODO gameplay.PlayStateBase._triggerSongLoop");
    }
    // @ref psych.BaseStage.addBehindGF  相似度 0.97（语义参考，非原始实现）
    // @ref psych.BaseStage.addBehindBF  相似度 1.00（语义参考，非原始实现）
    public function addBehindBF():Dynamic  
		var gfVersion:String = PlayState.SONG.gfVersion;
		if(gfVersion == null || gfVersion.length < 1)
		{
			gfVersion = name;
			PlayState.SONG.gfVersion = gfVersion;
		}
	
    // @ref psych.BaseStage.addBehindGF  相似度 0.70（语义参考，非原始实现）
    // @ref psych.BaseStage.addBehindDad  相似度 1.00（语义参考，非原始实现）
    public function addBehindDad():Dynamic  
		var gfVersion:String = PlayState.SONG.gfVersion;
		if(gfVersion == null || gfVersion.length < 1)
		{
			gfVersion = name;
			PlayState.SONG.gfVersion = gfVersion;
		}
	
    // @ref psych.BaseStage.addBehindBF  相似度 0.97（语义参考，非原始实现）
    // @ref psych.BaseStage.addBehindGF  相似度 1.00（语义参考，非原始实现）
    public function addBehindGF():Dynamic  
		var gfVersion:String = PlayState.SONG.gfVersion;
		if(gfVersion == null || gfVersion.length < 1)
		{
			gfVersion = name;
			PlayState.SONG.gfVersion = gfVersion;
		}
	
    // @ref psych.CharacterEditorState.addCharacter  相似度 0.71（语义参考，非原始实现）
    // @ref psych.PlayState.addCharacterToList  相似度 1.00（语义参考，非原始实现）
    public function addCharacterToList():Dynamic  
		switch(type) {
			case 0:
				if(!boyfriendMap.exists(newCharacter)) {
					var newBoyfriend:Character = new Character(0, 0, newCharacter, true);
					boyfriendMap.set(newCharacter, newBoyfriend);
					boyfriendGroup.add(newBoyfriend);
					startCharacterPos(newBoyfriend);
					newBoyfriend.alpha = 0.00001;
					startCharacterScripts(newBoyfriend.curCharacter);
				}

			case 1:
				if(!dadMap.exists(newCharacter)) {
					var newDad:Character = new Character(0, 0, newCharacter);
					dadMap.set(newCharacter, newDad);
					dadGroup.add(newDad);
					startCharacterPos(newDad, true);
					newDad.alpha = 0.00001;
					startCharacterScripts(newDad.curCharacter);
				}

			case 2:
				if(gf != null && !gfMap.exists(newCharacter)) {
					var newGf:Character = new Character(0, 0, newCharacter);
					newGf.scrollFactor.set(0.95, 0.95);
					gfMap.set(newCharacter, newGf);
					gfGroup.add(newGf);
					startCharacterPos(newGf);
					newGf.alpha = 0.00001;
					startCharacterScripts(newGf.curCharacter);
				}
		}
	
    // @ref flixel.FlxInputText.addText  相似度 0.67（语义参考，非原始实现）
    // @ref psych.PlayState.addTextToDebug  相似度 1.00（语义参考，非原始实现）
    public function addTextToDebug():Dynamic  
		var newText:psychlua.DebugLuaText = luaDebugGroup.recycle(psychlua.DebugLuaText);
		newText.text = text;
		newText.color = color;
		newText.disableTime = 6;
		newText.alpha = 1;
		newText.setPosition(10, 8 - newText.height);

		luaDebugGroup.forEachAlive(function(spr:psychlua.DebugLuaText) {
			spr.y += newText.height + 2;
		});
		luaDebugGroup.add(newText);

		Sys.println(text);
	
    // @ref 无相近实现，需按调用点重建
    // @ref psych.BaseStage.beatHit  相似度 1.00（语义参考，非原始实现）
    public function beatHit():Dynamic {
        // @asm 0x1406f6630  (官方  行 2205)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.beatHit");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function beginScriptLoadPhase():Dynamic {
        // @asm 0x1406f8df0  (官方  行 2259)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.beginScriptLoadPhase");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x1406f4180  (官方  行 73)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.boot");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function buildNoteGenTasks():Dynamic {
        // @asm 0x1406f8fd0  (官方  行 859)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.buildNoteGenTasks");
    }
    // @ref flixel.SoundFrontEnd.cache  相似度 0.51（语义参考，非原始实现）
    // @ref psych.PlayState.cacheCountdown  相似度 1.00（语义参考，非原始实现）
    public function cacheCountdown():Dynamic  
		var introAssets:Map<String, Array<String>> = new Map<String, Array<String>>();
		var introImagesArray:Array<String> = switch(stageUI) {
			case "pixel": ['pixelUI/ready-pixel', 'pixelUI/set-pixel', 'pixelUI/date-pixel'];
			case "normal": ["ready", "set" ,"go"];
			default: ['${uiPrefix}UI/ready${uiPostfix}', '${uiPrefix}UI/set${uiPostfix}', '${uiPrefix}UI/go${uiPostfix}'];
		}
		introAssets.set(stageUI, introImagesArray);
		var introAlts:Array<String> = introAssets.get(stageUI);
		for (asset in introAlts) Paths.image(asset);

		Paths.sound('intro3' + introSoundsSuffix);
		Paths.sound('intro2' + introSoundsSuffix);
		Paths.sound('intro1' + introSoundsSuffix);
		Paths.sound('introGo' + introSoundsSuffix);
	
    // @ref openfl.TextLayout.toHBScript  相似度 0.53（语义参考，非原始实现）
    // @ref psych.PlayState.callOnHScript  相似度 1.00（语义参考，非原始实现）
    public function callOnHScript():Dynamic  
		var returnVal:Dynamic = LuaUtils.Function_Continue;

		#if HSCRIPT_ALLOWED
		if(exclusions == null) exclusions = new Array();
		if(excludeValues == null) excludeValues = new Array();
		excludeValues.push(LuaUtils.Function_Continue);

		var len:Int = hscriptArray.length;
		if (len < 1)
			return returnVal;

		for(script in hscriptArray)
		{
			@:privateAccess
			if(script == null || !script.exists(funcToCall) || exclusions.contains(script.origin))
				continue;

			var callValue = script.call(funcToCall, args);
			if(callValue != null)
			{
				var myValue:Dynamic = callValue.returnValue;

				if((myValue == LuaUtils.Function_StopHScript || myValue == LuaUtils.Function_StopAll) && !excludeValues.contains(myValue) && !ignoreStops)
				{
					returnVal = myValue;
					break;
				}

				if(myValue != null && !excludeValues.contains(myValue))
					returnVal = myValue;
			}
		}
		#end

		return returnVal;
	
    // @ref psych.CallbackHandler.call  相似度 0.52（语义参考，非原始实现）
    // @ref psych.PlayState.callOnLuas  相似度 1.00（语义参考，非原始实现）
    public function callOnLuas():Dynamic  
		var returnVal:Dynamic = LuaUtils.Function_Continue;
		#if LUA_ALLOWED
		if(args == null) args = [];
		if(exclusions == null) exclusions = [];
		if(excludeValues == null) excludeValues = [LuaUtils.Function_Continue];

		var arr:Array<FunkinLua> = [];
		for (script in luaArray)
		{
			if(script.closed)
			{
				arr.push(script);
				continue;
			}

			if(exclusions.contains(script.scriptName))
				continue;

			var myValue:Dynamic = script.call(funcToCall, args);
			if((myValue == LuaUtils.Function_StopLua || myValue == LuaUtils.Function_StopAll) && !excludeValues.contains(myValue) && !ignoreStops)
			{
				returnVal = myValue;
				break;
			}

			if(myValue != null && !excludeValues.contains(myValue))
				returnVal = myValue;

			if(script.closed) arr.push(script);
		}

		if(arr.length > 0)
			for (script in arr)
				luaArray.remove(script);
		#end
		return returnVal;
	
    // @ref psych.PlayState.callOnHScript  相似度 0.51（语义参考，非原始实现）
    // @ref psych.PlayState.callOnScripts  相似度 1.00（语义参考，非原始实现）
    public function callOnScripts():Dynamic  
		var returnVal:Dynamic = LuaUtils.Function_Continue;
		if(args == null) args = [];
		if(exclusions == null) exclusions = [];
		if(excludeValues == null) excludeValues = [LuaUtils.Function_Continue];

		var result:Dynamic = callOnLuas(funcToCall, args, ignoreStops, exclusions, excludeValues);
		if(result == null || excludeValues.contains(result)) result = callOnHScript(funcToCall, args, ignoreStops, exclusions, excludeValues);
		return result;
	
    // @ref 无相近实现，需按调用点重建
    // @ref psych.PlayState.characterBopper  相似度 1.00（语义参考，非原始实现）
    public function characterBopper():Dynamic  
		if (gf != null && beat % Math.round(gfSpeed * gf.danceEveryNumBeats) == 0 && !gf.getAnimationName().startsWith('sing') && !gf.stunned)
			gf.dance();
		if (boyfriend != null && beat % boyfriend.danceEveryNumBeats == 0 && !boyfriend.getAnimationName().startsWith('sing') && !boyfriend.stunned)
			boyfriend.dance();
		if (dad != null && beat % dad.danceEveryNumBeats == 0 && !dad.getAnimationName().startsWith('sing') && !dad.stunned)
			dad.dance();
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function clearBotVirtualReleases():Dynamic {
        // @asm 0x1406fb5d0  (官方  行 258)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.clearBotVirtualReleases");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function clearLoadingOverlay():Dynamic {
        // @asm 0x1406fb780  (官方  行 2303)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.clearLoadingOverlay");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.PlayState.clearNotesBefore  相似度 1.00（语义参考，非原始实现）
    public function clearNotesBefore():Dynamic  
		var i:Int = unspawnNotes.length - 1;
		while (i >= 0) {
			var daNote:Note = unspawnNotes[i];
			if(daNote.strumTime - 350 < time)
			{
				daNote.active = false;
				daNote.visible = false;
				daNote.ignoreNote = true;

				daNote.kill();
				unspawnNotes.remove(daNote);
				daNote.destroy();
			}
			--i;
		}

		i = notes.length - 1;
		while (i >= 0) {
			var daNote:Note = notes.members[i];
			if(daNote.strumTime - 350 < time)
			{
				daNote.active = false;
				daNote.visible = false;
				daNote.ignoreNote = true;
				invalidateNote(daNote);
			}
			--i;
		}
	
    // @ref psych.BaseStage.openSubState  相似度 0.59（语义参考，非原始实现）
    // @ref psych.BaseStage.closeSubState  相似度 1.00（语义参考，非原始实现）
    public function closeSubState():Dynamic {
        // @asm 0x1406f60e0  (官方  行 1803)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.closeSubState");
    }
    // @ref psych.ChartingState.createNote  相似度 0.56（语义参考，非原始实现）
    // @ref psych.ChartingState.createNote  相似度 0.56（语义参考，非原始实现）
    public function createNoteFromDesc():Dynamic {
        // @asm 0x1406fc4e0  (官方  行 887)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.createNoteFromDesc");
    }
    // @ref lime.NativeOpenGLRenderContext.createShader  相似度 0.70（语义参考，非原始实现）
    // @ref psych.PlayState.createRuntimeShader  相似度 1.00（语义参考，非原始实现）
    public function createRuntimeShader():Dynamic  
		#if (!flash && sys)
		if(!ClientPrefs.data.shaders) return new ErrorHandledRuntimeShader(shaderName);

		if(!runtimeShaders.exists(shaderName) && !initLuaShader(shaderName))
		{
			FlxG.log.warn('Shader $shaderName is missing!');
			return new ErrorHandledRuntimeShader(shaderName);
		}

		var arr:Array<String> = runtimeShaders.get(shaderName);
		return new ErrorHandledRuntimeShader(shaderName, arr[0], arr[1]);
		#else
		FlxG.log.warn("Platform unsupported for Runtime Shaders!");
		return null;
		#end
	
    // @ref psych.LuaUtils.destroyObject  相似度 0.56（语义参考，非原始实现）
    // @ref psych.PsychUIBox.destroy  相似度 1.00（语义参考，非原始实现）
    public function destroy():Dynamic  
		tabs = null;
		selectedTab = null;
		this.destroy();
	
    // @ref flixel.FlxPathfinderTest.end  相似度 0.53（语义参考，非原始实现）
    // @ref psych.BaseStage.endSong  相似度 1.00（语义参考，非原始实现）
    public function endSong():Dynamic  
		game.inCutscene = value;
		return value;
	
    // @ref psych.PlayState.triggerEvent  相似度 0.61（语义参考，非原始实现）
    // @ref psych.PlayState.eventEarlyTrigger  相似度 1.00（语义参考，非原始实现）
    public function eventEarlyTrigger():Dynamic  
		var returnedValue:Null<Float> = callOnScripts('eventEarlyTrigger', [event.event, event.value1, event.value2, event.strumTime], true);
		if(returnedValue != null && returnedValue != 0) {
			return returnedValue;
		}

		switch(event.event) {
			case 'Kill Henchmen': //Better timing so that the kill sound matches the beat intended
				return 280; //Plays 280ms before the actual position
		}
		return 0;
	
    // @ref psych.BaseStage.eventPushedUnique  相似度 0.70（语义参考，非原始实现）
    // @ref psych.BaseStage.eventPushed  相似度 1.00（语义参考，非原始实现）
    public function eventPushed():Dynamic {
        // @asm 0x1406f6370  (官方  行 964)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.eventPushed");
    }
    // @ref flixel.FlxAnimation.finish  相似度 0.57（语义参考，非原始实现）
    // @ref psych.PlayState.finishSong  相似度 1.00（语义参考，非原始实现）
    public function finishSong():Dynamic  
		updateTime = false;
		FlxG.sound.music.volume = 0;

		vocals.volume = 0;
		vocals.pause();
		opponentVocals.volume = 0;
		opponentVocals.pause();

		if(ClientPrefs.data.noteOffset <= 0 || ignoreNoteOffset) {
			endCallback();
		} else {
			finishTimer = new FlxTimer().start(ClientPrefs.data.noteOffset / 1000, function(tmr:FlxTimer) {
				endCallback();
			});
		}
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function forcePauseAllVideos():Dynamic {
        // @asm 0x1406ed550  (官方  行 1763)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.forcePauseAllVideos");
    }
    // @ref psych.ChartingState.onSongComplete  相似度 0.70（语义参考，非原始实现）
    // @ref psych.ChartingState.onSongComplete  相似度 0.70（语义参考，非原始实现）
    public function generateSongComplete():Dynamic {
        // @asm 0x1406ffeb0  (官方  行 673)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.generateSongComplete");
    }
    // @ref psych.PlayState.generateSong  相似度 0.71（语义参考，非原始实现）
    // @ref psych.PlayState.generateSong  相似度 0.71（语义参考，非原始实现）
    public function generateSongSetup():Dynamic {
        // @asm 0x140700030  (官方  行 598)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.generateSongSetup");
    }
    // @ref psych.PlayState.generateSong  相似度 0.47（语义参考，非原始实现）
    // @ref psych.PlayState.generateSong  相似度 0.47（语义参考，非原始实现）
    public function generateSongSyncNotesOnly():Dynamic {
        // @asm 0x140702bf0  (官方  行 737)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.generateSongSyncNotesOnly");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.PlayState.generateStaticArrows  相似度 1.00（语义参考，非原始实现）
    public function generateStaticArrows():Dynamic  
		var strumLineX:Float = ClientPrefs.data.middleScroll ? STRUM_X_MIDDLESCROLL : STRUM_X;
		var strumLineY:Float = ClientPrefs.data.downScroll ? (FlxG.height - 150) : 50;
		for (i in 0...4)
		{
			// FlxG.log.add(i);
			var targetAlpha:Float = 1;
			if (player < 1)
			{
				if(!ClientPrefs.data.opponentStrums) targetAlpha = 0;
				else if(ClientPrefs.data.middleScroll) targetAlpha = 0.35;
			}

			var babyArrow:StrumNote = new StrumNote(strumLineX, strumLineY, i, player);
			babyArrow.downScroll = ClientPrefs.data.downScroll;
			if (!isStoryMode && !skipArrowStartTween)
			{
				//babyArrow.y -= 10;
				babyArrow.alpha = 0;
				FlxTween.tween(babyArrow, {/*y: babyArrow.y + 10,*/ alpha: targetAlpha}, 1, {ease: FlxEase.circOut, startDelay: 0.5 + (0.2 * i)});
			}
			else babyArrow.alpha = targetAlpha;

			if (player == 1)
				playerStrums.add(babyArrow);
			else
			{
				if(ClientPrefs.data.middleScroll)
				{
					babyArrow.x += 310;
					if(i > 1) { //Up and Right
						babyArrow.x += FlxG.width / 2 + 25;
					}
				}
				opponentStrums.add(babyArrow);
			}

			strumLineNotes.add(babyArrow);
			babyArrow.playerPosition();
		}
	
    // @ref flixel.FlxPath.get_object  相似度 0.68（语义参考，非原始实现）
    // @ref psych.PlayState.getLuaObject  相似度 1.00（语义参考，非原始实现）
    public function getLuaObject():Dynamic  
		if(gfCheck && char.curCharacter.startsWith('gf')) { //IF DAD IS GIRLFRIEND, HE GOES TO HER POSITION
			char.setPosition(GF_X, GF_Y);
			char.scrollFactor.set(0.95, 0.95);
			char.danceEveryNumBeats = 2;
		}
		char.x += char.positionArray[0];
		char.y += char.positionArray[1];
	
    // @ref psych.DarnellBlazinHandler.noteHit  相似度 0.67（语义参考，非原始实现）
    // @ref psych.BaseStage.goodNoteHit  相似度 1.00（语义参考，非原始实现）
    public function goodNoteHit():Dynamic {
        // @asm 0x1407058f0  (官方  行 1644)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.goodNoteHit");
    }
    // @ref psych.PlayState.onKeyRelease  相似度 0.47（语义参考，非原始实现）
    // @ref psych.PlayState.onKeyRelease  相似度 0.47（语义参考，非原始实现）
    public function hasBotVirtualKeyRelease():Dynamic {
        // @asm 0x140705a20  (官方  行 263)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.hasBotVirtualKeyRelease");
    }
    // @ref openfl.TextLayout.toHBScript  相似度 0.58（语义参考，非原始实现）
    // @ref psych.PlayState.initHScript  相似度 1.00（语义参考，非原始实现）
    public function initHScript():Dynamic  
		var newScript:HScript = null;
		try
		{
			newScript = new HScript(null, file);
			if (newScript.exists('onCreate')) newScript.call('onCreate');
			trace('initialized hscript interp successfully: $file');
			hscriptArray.push(newScript);
		}
		catch(e:IrisError)
		{
			var pos:HScriptInfos = cast {fileName: file, showLine: false};
			Iris.error(Printer.errorToString(e, false), pos);
			var newScript:HScript = cast (Iris.instances.get(file), HScript);
			if(newScript != null)
				newScript.destroy();
		}
	
    // @ref openfl.OpenGLRenderer.__initShader  相似度 0.71（语义参考，非原始实现）
    // @ref psych.FunkinLua.initLuaShader  相似度 1.00（语义参考，非原始实现）
    public function initLuaShader():Dynamic  
		if(!ClientPrefs.data.shaders) return false;

		#if (!flash && sys)
		if(runtimeShaders.exists(name))
		{
			var shaderData:Array<String> = runtimeShaders.get(name);
			if(shaderData != null && (shaderData[0] != null || shaderData[1] != null))
			{
				luaTrace('Shader $name was already initialized!');
				return true;
			}
		}

		var foldersToCheck:Array<String> = [Paths.getSharedPath('shaders/')];
		#if MODS_ALLOWED
		foldersToCheck.push(Paths.mods('shaders/'));
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
			foldersToCheck.insert(0, Paths.mods(Mods.currentModDirectory + '/shaders/'));

		for(mod in Mods.getGlobalMods())
			foldersToCheck.insert(0, Paths.mods(mod + '/shaders/'));
		#end

		for (folder in foldersToCheck)
		{
			if(FileSystem.exists(folder))
			{
				var frag:String = folder + name + '.frag';
				var vert:String = folder + name + '.vert';
				var found:Bool = false;
				if(FileSystem.exists(frag))
				{
					frag = File.getContent(frag);
					found = true;
				}
				else frag = null;

				if(FileSystem.exists(vert))
				{
					vert = File.getContent(vert);
					found = true;
				}
				else vert = null;

				if(found)
				{
					runtimeShaders.set(name, [frag, vert]);
					//trace('Found shader $name!');
					return true;
				}
			}
		}
		luaTrace('Missing shader $name .frag AND .vert files!', false, false, FlxColor.RED);
		#else
		luaTrace('This platform doesn\'t support Runtime Shaders!', false, false, FlxColor.RED);
		#end
		return false;
	
    // @ref lime.Stage.invalidate  相似度 0.60（语义参考，非原始实现）
    // @ref psych.PlayState.invalidateNote  相似度 1.00（语义参考，非原始实现）
    public function invalidateNote():Dynamic  
		note.kill();
		notes.remove(note, true);
		note.destroy();
	
    // @ref flixel.Interaction.keyJustPressed  相似度 0.72（语义参考，非原始实现）
    // @ref psych.PlayState.keyPressed  相似度 1.00（语义参考，非原始实现）
    public function keyPressed():Dynamic  
		if(cpuControlled || paused || inCutscene || key < 0 || key >= playerStrums.length || !generatedMusic || endingSong || boyfriend.stunned) return;

		var ret:Dynamic = callOnScripts('onKeyPressPre', [key]);
		if(ret == LuaUtils.Function_Stop) return;

		// more accurate hit time for the ratings?
		var lastTime:Float = Conductor.songPosition;
		if(Conductor.songPosition >= 0) Conductor.songPosition = FlxG.sound.music.time + Conductor.offset;

		// obtain notes that the player can hit
		var plrInputNotes:Array<Note> = notes.members.filter(function(n:Note):Bool {
			var canHit:Bool = n != null && !strumsBlocked[n.noteData] && n.canBeHit && n.mustPress && !n.tooLate && !n.wasGoodHit && !n.blockHit;
			return canHit && !n.isSustainNote && n.noteData == key;
		});
		plrInputNotes.sort(sortHitNotes);

		if (plrInputNotes.length != 0) { // slightly faster than doing `> 0` lol
			var funnyNote:Note = plrInputNotes[0]; // front note

			if (plrInputNotes.length > 1) {
				var doubleNote:Note = plrInputNotes[1];

				if (doubleNote.noteData == funnyNote.noteData) {
					// if the note has a 0ms distance (is on top of the current note), kill it
					if (Math.abs(doubleNote.strumTime - funnyNote.strumTime) < 1.0)
						invalidateNote(doubleNote);
					else if (doubleNote.strumTime < funnyNote.strumTime)
					{
						// replace the note if its ahead of time (or at least ensure "doubleNote" is ahead)
						funnyNote = doubleNote;
					}
				}
			}
			goodNoteHit(funnyNote);
		}
		else
		{
			if (ClientPrefs.data.ghostTapping)
				callOnScripts('onGhostTap', [key]);
			else
				noteMissPress(key);
		}

		// Needed for the  "Just the Two of Us" achievement.
		//									- Shadow Mario
		if(!keysPressed.contains(key)) keysPressed.push(key);

		//more accurate hit time for the ratings? part 2 (Now that the calculations are done, go back to the time it was before for not causing a note stutter)
		Conductor.songPosition = lastTime;

		var spr:StrumNote = playerStrums.members[key];
		if(strumsBlocked[key] != true && spr != null && spr.animation.curAnim.name != 'confirm')
		{
			spr.playAnim('pressed');
			spr.resetAnim = 0;
		}
		callOnScripts('onKeyPress', [key]);
	
    // @ref psych.PlayState.onKeyRelease  相似度 0.47（语义参考，非原始实现）
    // @ref psych.PlayState.keyReleased  相似度 1.00（语义参考，非原始实现）
    public function keyReleased():Dynamic  
		if(cpuControlled || !startedCountdown || paused || key < 0 || key >= playerStrums.length) return;

		var ret:Dynamic = callOnScripts('onKeyReleasePre', [key]);
		if(ret == LuaUtils.Function_Stop) return;

		var spr:StrumNote = playerStrums.members[key];
		if(spr != null)
		{
			spr.playAnim('static');
			spr.resetAnim = 0;
		}
		callOnScripts('onKeyRelease', [key]);
	
    // @ref psych.NoteSplashEditorState.onCheck  相似度 0.54（语义参考，非原始实现）
    // @ref psych.PlayState.keysCheck  相似度 1.00（语义参考，非原始实现）
    public function keysCheck():Dynamic  
		// HOLDING
		var holdArray:Array<Bool> = [];
		var pressArray:Array<Bool> = [];
		var releaseArray:Array<Bool> = [];
		for (key in keysArray)
		{
			holdArray.push(controls.pressed(key));
			pressArray.push(controls.justPressed(key));
			releaseArray.push(controls.justReleased(key));
		}

		// TO DO: Find a better way to handle controller inputs, this should work for now
		if(controls.controllerMode && pressArray.contains(true))
			for (i in 0...pressArray.length)
				if(pressArray[i] && strumsBlocked[i] != true)
					keyPressed(i);

		if (startedCountdown && !inCutscene && !boyfriend.stunned && generatedMusic)
		{
			if (notes.length > 0) {
				for (n in notes) { // I can't do a filter here, that's kinda awesome
					var canHit:Bool = (n != null && !strumsBlocked[n.noteData] && n.canBeHit
						&& n.mustPress && !n.tooLate && !n.wasGoodHit && !n.blockHit);

					if (guitarHeroSustains)
						canHit = canHit && n.parent != null && n.parent.wasGoodHit;

					if (canHit && n.isSustainNote) {
						var released:Bool = !holdArray[n.noteData];

						if (!released)
							goodNoteHit(n);
					}
				}
			}

			if (!holdArray.contains(true) || endingSong)
				playerDance();

			#if ACHIEVEMENTS_ALLOWED
			else checkForAchievement(['oversinging']);
			#end
		}

		// TO DO: Find a better way to handle controller inputs, this should work for now
		if((controls.controllerMode || strumsBlocked.contains(true)) && releaseArray.contains(true))
			for (i in 0...releaseArray.length)
				if(releaseArray[i] || strumsBlocked[i] == true)
					keyReleased(i);
	
    // @ref psych.Achievements.load  相似度 0.53（语义参考，非原始实现）
    // @ref psych.Achievements.load  相似度 0.53（语义参考，非原始实现）
    public function loadStage():Dynamic {
        // @asm 0x140708f40  (官方  行 542)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.loadStage");
    }
    // @ref psych.PsychUIEventHandler.event  相似度 0.56（语义参考，非原始实现）
    // @ref psych.PlayState.makeEvent  相似度 1.00（语义参考，非原始实现）
    public function makeEvent():Dynamic  
		var subEvent:EventNote = {
			strumTime: event[0] + ClientPrefs.data.noteOffset,
			event: event[1][i][0],
			value1: event[1][i][1],
			value2: event[1][i][2]
		};
		eventNotes.push(subEvent);
		eventPushed(subEvent);
		callOnScripts('onEventPushed', [subEvent.event, subEvent.value1 != null ? subEvent.value1 : '', subEvent.value2 != null ? subEvent.value2 : '', subEvent.strumTime]);
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function makeLoadingOverlay():Dynamic {
        // @asm 0x14070b000  (官方  行 2291)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.makeLoadingOverlay");
    }
    // @ref psych.BaseStage.moveCameraSection  相似度 0.69（语义参考，非原始实现）
    // @ref psych.BaseStage.moveCamera  相似度 1.00（语义参考，非原始实现）
    public function moveCamera():Dynamic  
		game.inCutscene = value;
		return value;
	
    // @ref psych.BaseStage.moveCamera  相似度 0.69（语义参考，非原始实现）
    // @ref psych.BaseStage.moveCameraSection  相似度 1.00（语义参考，非原始实现）
    public function moveCameraSection():Dynamic  
		game.inCutscene = value;
		return value;
	
    // @ref psych.BaseStage.moveCamera  相似度 0.65（语义参考，非原始实现）
    // @ref psych.PlayState.moveCameraToGirlfriend  相似度 1.00（语义参考，非原始实现）
    public function moveCameraToGirlfriend():Dynamic  
		camFollow.setPosition(gf.getMidpoint().x, gf.getMidpoint().y);
		camFollow.x += gf.cameraPosition[0] + girlfriendCameraOffset[0];
		camFollow.y += gf.cameraPosition[1] + girlfriendCameraOffset[1];
		tweenCamIn();
	
    public function new() {
        // @asm 0x1406f4a20  (官方  行 71)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.new");
    }
    // @ref psych.BaseStage.noteMissPress  相似度 0.70（语义参考，非原始实现）
    // @ref psych.BaseStage.noteMiss  相似度 1.00（语义参考，非原始实现）
    public function noteMiss():Dynamic {
        // @asm 0x14070c810  (官方  行 1646)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.noteMiss");
    }
    // @ref psych.BaseStage.noteMiss  相似度 0.68（语义参考，非原始实现）
    // @ref psych.PlayState.noteMissCommon  相似度 1.00（语义参考，非原始实现）
    public function noteMissCommon():Dynamic  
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
	
    // @ref psych.BaseStage.noteMiss  相似度 0.70（语义参考，非原始实现）
    // @ref psych.BaseStage.noteMissPress  相似度 1.00（语义参考，非原始实现）
    public function noteMissPress():Dynamic {
        // @asm 0x14070ca40  (官方  行 1647)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.noteMissPress");
    }
    // @ref psych.BaseStage.beatHit  相似度 0.92（语义参考，非原始实现）
    // @ref psych.BaseStage.beatHit  相似度 0.92（语义参考，非原始实现）
    public function onBeatHit():Dynamic {
        // @asm 0x14070cba0  (官方  行 2218)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onBeatHit");
    }
    // @ref openfl.SurfaceAllocationTest1.onKey  相似度 0.55（语义参考，非原始实现）
    // @ref psych.PlayState.onKeyPress  相似度 1.00（语义参考，非原始实现）
    public function onKeyPress():Dynamic  

		var eventKey:FlxKey = event.keyCode;
		var key:Int = getKeyFromEvent(keysArray, eventKey);

		if (!controls.controllerMode)
		{
			#if debug
			//Prevents crash specifically on debug without needing to try catch shit
			@:privateAccess if (!FlxG.keys._keyListMap.exists(eventKey)) return;
			#end

			if(FlxG.keys.checkStatus(eventKey, JUST_PRESSED)) keyPressed(key);
		}
	
    // @ref psych.Snd.release  相似度 0.54（语义参考，非原始实现）
    // @ref psych.PlayState.onKeyRelease  相似度 1.00（语义参考，非原始实现）
    public function onKeyRelease():Dynamic  
		var eventKey:FlxKey = event.keyCode;
		var key:Int = getKeyFromEvent(keysArray, eventKey);
		if(!controls.controllerMode && key > -1) keyReleased(key);
	
    // @ref psych.MusicPlayer.pauseOrResume  相似度 0.59（语义参考，非原始实现）
    // @ref psych.MusicPlayer.pauseOrResume  相似度 0.59（语义参考，非原始实现）
    public function onResumeFromPause():Dynamic {
        // @asm 0x14070d140  (官方  行 1848)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onResumeFromPause");
    }
    // @ref psych.BaseStage.startSong  相似度 0.82（语义参考，非原始实现）
    // @ref psych.BaseStage.startSong  相似度 0.82（语义参考，非原始实现）
    public function onSongStart():Dynamic {
        // @asm 0x14070d270  (官方  行 1238)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onSongStart");
    }
    // @ref flixel.FlxSubStateTest.testOpenSubState  相似度 0.76（语义参考，非原始实现）
    // @ref psych.BaseStage.openSubState  相似度 1.00（语义参考，非原始实现）
    public function openSubState():Dynamic {
        // @asm 0x1406f64d0  (官方  行 1770)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.openSubState");
    }
    // @ref psych.BaseStage.opponentNoteHit  相似度 0.58（语义参考，非原始实现）
    // @ref psych.BaseStage.opponentNoteHit  相似度 0.58（语义参考，非原始实现）
    public function opponentFakeNote():Dynamic {
        // @asm 0x14070da00  (官方  行 1651)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.opponentFakeNote");
    }
    // @ref psych.DarnellBlazinHandler.noteHit  相似度 0.66（语义参考，非原始实现）
    // @ref psych.BaseStage.opponentNoteHit  相似度 1.00（语义参考，非原始实现）
    public function opponentNoteHit():Dynamic {
        // @asm 0x14070de00  (官方  行 1645)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.opponentNoteHit");
    }
    // @ref psych.BGSprite.dance  相似度 0.50（语义参考，非原始实现）
    // @ref psych.PlayState.playerDance  相似度 1.00（语义参考，非原始实现）
    public function playerDance():Dynamic  
		var anim:String = boyfriend.getAnimationName();
		if(boyfriend.holdTimer > Conductor.stepCrochet * (0.0011 #if FLX_PITCH / FlxG.sound.music.pitch #end) * boyfriend.singDuration && anim.startsWith('sing') && !anim.endsWith('miss'))
			boyfriend.dance();
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function processNoteGenBatch():Dynamic {
        // @asm 0x14070e2c0  (官方  行 876)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.processNoteGenBatch");
    }
    // @ref lime.HTML5HTTPRequest.processQueue  相似度 0.71（语义参考，非原始实现）
    // @ref lime.HTML5HTTPRequest.processQueue  相似度 0.71（语义参考，非原始实现）
    public function processScriptQueue():Dynamic {
        // @asm 0x14070e4c0  (官方  行 2311)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.processScriptQueue");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function queueBotVirtualRelease():Dynamic {
        // @asm 0x14070e860  (官方  行 250)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.queueBotVirtualRelease");
    }
    // @ref psych.ChartingState.updateChartData  相似度 0.47（语义参考，非原始实现）
    // @ref psych.ChartingState.updateChartData  相似度 0.47（语义参考，非原始实现）
    public function releaseChartRawData():Dynamic {
        // @asm 0x14070ea30  (官方  行 688)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.releaseChartRawData");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function restartCamPos():Dynamic {
        // @asm 0x14070fa90  (官方  行 1380)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.restartCamPos");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.PlayState.resyncVocals  相似度 1.00（语义参考，非原始实现）
    public function resyncVocals():Dynamic  
		if(finishTimer != null) return;

		trace('resynced vocals at ' + Math.floor(Conductor.songPosition));

		FlxG.sound.music.play();
		#if FLX_PITCH FlxG.sound.music.pitch = playbackRate; #end
		Conductor.songPosition = FlxG.sound.music.time + Conductor.offset;

		var checkVocals = [vocals, opponentVocals];
		for (voc in checkVocals)
		{
			if (FlxG.sound.music.time < vocals.length)
			{
				voc.time = FlxG.sound.music.time;
				#if FLX_PITCH voc.pitch = playbackRate; #end
				voc.play();
			}
			else voc.pause();
		}
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function saveOriginalCamPos():Dynamic {
        // @asm 0x1407102e0  (官方  行 1373)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.saveOriginalCamPos");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function saveOriginalStrumPositions():Dynamic {
        // @asm 0x140710580  (官方  行 1385)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.saveOriginalStrumPositions");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.BaseStage.sectionHit  相似度 1.00（语义参考，非原始实现）
    public function sectionHit():Dynamic {
        // @asm 0x140710cd0  (官方  行 2221)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.sectionHit");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function setAllActiveVideosPaused():Dynamic {
        // @asm 0x140711870  (官方  行 1742)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setAllActiveVideosPaused");
    }
    // @ref lime.HBBuffer.set_script  相似度 0.92（语义参考，非原始实现）
    // @ref psych.PlayState.setOnHScript  相似度 1.00（语义参考，非原始实现）
    public function setOnHScript():Dynamic  
		#if HSCRIPT_ALLOWED
		if(exclusions == null) exclusions = [];
		for (script in hscriptArray) {
			if(exclusions.contains(script.origin))
				continue;

			script.set(variable, arg);
		}
		#end
	
    // @ref flixel.FlxFrame.set_a  相似度 0.52（语义参考，非原始实现）
    // @ref psych.PlayState.setOnLuas  相似度 1.00（语义参考，非原始实现）
    public function setOnLuas():Dynamic  
		#if LUA_ALLOWED
		if(exclusions == null) exclusions = [];
		for (script in luaArray) {
			if(exclusions.contains(script.scriptName))
				continue;

			script.set(variable, arg);
		}
		#end
	
    // @ref psych.PlayState.setOnHScript  相似度 0.51（语义参考，非原始实现）
    // @ref psych.PlayState.setOnScripts  相似度 1.00（语义参考，非原始实现）
    public function setOnScripts():Dynamic  
		if(exclusions == null) exclusions = [];
		setOnLuas(variable, arg, exclusions);
		setOnHScript(variable, arg, exclusions);
	
    // @ref psych.RainShader.set_time  相似度 0.66（语义参考，非原始实现）
    // @ref psych.PlayState.setSongTime  相似度 1.00（语义参考，非原始实现）
    public function setSongTime():Dynamic  
		FlxG.sound.music.pause();
		vocals.pause();
		opponentVocals.pause();

		FlxG.sound.music.time = time - Conductor.offset;
		#if FLX_PITCH FlxG.sound.music.pitch = playbackRate; #end
		FlxG.sound.music.play();

		if (Conductor.songPosition < vocals.length)
		{
			vocals.time = time - Conductor.offset;
			#if FLX_PITCH vocals.pitch = playbackRate; #end
			vocals.play();
		}
		else vocals.pause();

		if (Conductor.songPosition < opponentVocals.length)
		{
			opponentVocals.time = time - Conductor.offset;
			#if FLX_PITCH opponentVocals.pitch = playbackRate; #end
			opponentVocals.play();
		}
		else opponentVocals.pause();
		Conductor.songPosition = time;
	
    // @ref flixel.FlxAnimationController.set_paused  相似度 0.52（语义参考，非原始实现）
    // @ref flixel.FlxAnimationController.set_paused  相似度 0.52（语义参考，非原始实现）
    public function setVideoBasicPaused():Dynamic {
        // @asm 0x140713020  (官方  行 1723)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setVideoBasicPaused");
    }
    public function set_loopSong(v:Dynamic):Dynamic {
        return loopSong = v;
    }
    public function set_playbackRate(v:Dynamic):Dynamic {
        return playbackRate = v;
    }
    public function set_songSpeed(v:Dynamic):Dynamic {
        return songSpeed = v;
    }
    // @ref flixel.FlxCamera.shake  相似度 0.54（语义参考，非原始实现）
    // @ref flixel.FlxCamera.shake  相似度 0.54（语义参考，非原始实现）
    public function shakeStrums():Dynamic {
        // @asm 0x1406ee5e0  (官方  行 1395)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.shakeStrums");
    }
    // @ref flixel.FlxPathfinder.hasValidStartEnd  相似度 0.46（语义参考，非原始实现）
    // @ref psych.PlayState.startAndEnd  相似度 1.00（语义参考，非原始实现）
    public function startAndEnd():Dynamic  
		if(endingSong)
			endSong();
		else
			startCountdown();
	
    // @ref psych.PlayState.startCharacterScripts  相似度 0.59（语义参考，非原始实现）
    // @ref psych.PlayState.startCharacterPos  相似度 1.00（语义参考，非原始实现）
    public function startCharacterPos():Dynamic  
		if(gfCheck && char.curCharacter.startsWith('gf')) { //IF DAD IS GIRLFRIEND, HE GOES TO HER POSITION
			char.setPosition(GF_X, GF_Y);
			char.scrollFactor.set(0.95, 0.95);
			char.danceEveryNumBeats = 2;
		}
		char.x += char.positionArray[0];
		char.y += char.positionArray[1];
	
    // @ref psych.PlayState.startCharacterPos  相似度 0.59（语义参考，非原始实现）
    // @ref psych.PlayState.startCharacterScripts  相似度 1.00（语义参考，非原始实现）
    public function startCharacterScripts():Dynamic  
		// Lua
		#if LUA_ALLOWED
		var doPush:Bool = false;
		var luaFile:String = 'characters/$name.lua';
		#if MODS_ALLOWED
		var replacePath:String = Paths.modFolders(luaFile);
		if(FileSystem.exists(replacePath))
		{
			luaFile = replacePath;
			doPush = true;
		}
		else
		{
			luaFile = Paths.getSharedPath(luaFile);
			if(FileSystem.exists(luaFile))
				doPush = true;
		}
		#else
		luaFile = Paths.getSharedPath(luaFile);
		if(Assets.exists(luaFile)) doPush = true;
		#end

		if(doPush)
		{
			for (script in luaArray)
			{
				if(script.scriptName == luaFile)
				{
					doPush = false;
					break;
				}
			}
			if(doPush) new FunkinLua(luaFile);
		}
		#end

		// HScript
		#if HSCRIPT_ALLOWED
		var doPush:Bool = false;
		var scriptFile:String = 'characters/' + name + '.hx';
		#if MODS_ALLOWED
		var replacePath:String = Paths.modFolders(scriptFile);
		if(FileSystem.exists(replacePath))
		{
			scriptFile = replacePath;
			doPush = true;
		}
		else
		#end
		{
			scriptFile = Paths.getSharedPath(scriptFile);
			if(FileSystem.exists(scriptFile))
				doPush = true;
		}

		if(doPush)
		{
			if(Iris.instances.exists(scriptFile))
				doPush = false;

			if(doPush) initHScript(scriptFile);
		}
		#end
	
    // @ref flixel.FlxBasePath.startAt  相似度 0.52（语义参考，非原始实现）
    // @ref psych.BaseStage.startCountdown  相似度 1.00（语义参考，非原始实现）
    public function startCountdown():Dynamic  
		game.inCutscene = value;
		return value;
	
    // @ref psych.PlayState.startLuasNamed  相似度 0.56（语义参考，非原始实现）
    // @ref psych.PlayState.startHScriptsNamed  相似度 1.00（语义参考，非原始实现）
    public function startHScriptsNamed():Dynamic  
		#if MODS_ALLOWED
		var scriptToLoad:String = Paths.modFolders(scriptFile);
		if(!FileSystem.exists(scriptToLoad))
			scriptToLoad = Paths.getSharedPath(scriptFile);
		#else
		var scriptToLoad:String = Paths.getSharedPath(scriptFile);
		#end

		if(FileSystem.exists(scriptToLoad))
		{
			if (Iris.instances.exists(scriptToLoad)) return false;

			initHScript(scriptToLoad);
			return true;
		}
		return false;
	
    // @ref psych.PlayState.startHScriptsNamed  相似度 0.76（语义参考，非原始实现）
    // @ref psych.PlayState.startHScriptsNamed  相似度 0.76（语义参考，非原始实现）
    public function startHScriptsNamed_absolute():Dynamic {
        // @asm 0x140715a50  (官方  行 1939)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startHScriptsNamed_absolute");
    }
    // @ref psych.PlayState.startHScriptsNamed  相似度 0.56（语义参考，非原始实现）
    // @ref psych.PlayState.startLuasNamed  相似度 1.00（语义参考，非原始实现）
    public function startLuasNamed():Dynamic  
		#if MODS_ALLOWED
		var luaToLoad:String = Paths.modFolders(luaFile);
		if(!FileSystem.exists(luaToLoad))
			luaToLoad = Paths.getSharedPath(luaFile);

		if(FileSystem.exists(luaToLoad))
		#elseif sys
		var luaToLoad:String = Paths.getSharedPath(luaFile);
		if(OpenFlAssets.exists(luaToLoad))
		#end
		{
			for (script in luaArray)
				if(script.scriptName == luaToLoad) return false;

			new FunkinLua(luaToLoad);
			return true;
		}
		return false;
	
    // @ref psych.PlayState.startLuasNamed  相似度 0.75（语义参考，非原始实现）
    // @ref psych.PlayState.startLuasNamed  相似度 0.75（语义参考，非原始实现）
    public function startLuasNamed_absolute():Dynamic {
        // @asm 0x140715fe0  (官方  行 1898)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startLuasNamed_absolute");
    }
    // @ref psych.PhillyGlowParticle.start  相似度 0.56（语义参考，非原始实现）
    // @ref psych.BaseStage.startSong  相似度 1.00（语义参考，非原始实现）
    public function startSong():Dynamic {
        // @asm 0x1406f6a80  (官方  行 1198)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startSong");
    }
    // @ref flixel.FlxGame.step  相似度 0.57（语义参考，非原始实现）
    // @ref psych.BaseStage.stepHit  相似度 1.00（语义参考，非原始实现）
    public function stepHit():Dynamic {
        // @asm 0x140716b70  (官方  行 2184)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.stepHit");
    }
    // @ref psych.NoteSplashEditorState.playStrumAnim  相似度 0.88（语义参考，非原始实现）
    // @ref psych.PlayState.strumPlayAnim  相似度 1.00（语义参考，非原始实现）
    public function strumPlayAnim():Dynamic  
		var spr:StrumNote = null;
		if(isDad) {
			spr = opponentStrums.members[id];
		} else {
			spr = playerStrums.members[id];
		}

		if(spr != null) {
			spr.playAnim('confirm', true);
			spr.resetAnim = time;
		}
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function syncLoadingOverlay():Dynamic {
        // @asm 0x140717070  (官方  行 2276)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.syncLoadingOverlay");
    }
    // @ref flixel.FlxCamera.updateShake  相似度 0.69（语义参考，非原始实现）
    // @ref flixel.FlxCamera.updateShake  相似度 0.69（语义参考，非原始实现）
    public function updateAttackShakeFx():Dynamic {
        // @asm 0x140717420  (官方  行 1431)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.updateAttackShakeFx");
    }
    // @ref flixel.FlxCamera.updateShake  相似度 0.69（语义参考，非原始实现）
    // @ref flixel.FlxCamera.updateShake  相似度 0.69（语义参考，非原始实现）
    public function updateScreenShakeFx():Dynamic {
        // @asm 0x140717b00  (官方  行 1401)
        throw new haxe.Exception("TODO gameplay.PlayStateBase.updateScreenShakeFx");
    }
}
