package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EventEditorState extends MusicBeatState {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function addCameraZoomEvent():Dynamic {
        // @asm 0x140527a70  (官方  行 2473)
        throw new haxe.Exception("TODO states.editors.EventEditorState.addCameraZoomEvent");
    }
    // @ref openfl.IEventDispatcher.addEventListener  相似度 0.67（语义参考，非原始实现）
    // @ref openfl.IEventDispatcher.addEventListener  相似度 0.67（语义参考，非原始实现）
    public function addEvent():Dynamic {
        // @asm 0x140527f90  (官方  行 2451)
        throw new haxe.Exception("TODO states.editors.EventEditorState.addEvent");
    }
    // @ref openfl.IEventDispatcher.addEventListener  相似度 0.55（语义参考，非原始实现）
    // @ref openfl.IEventDispatcher.addEventListener  相似度 0.55（语义参考，非原始实现）
    public function addEventAtTime():Dynamic {
        // @asm 0x1405280b0  (官方  行 2428)
        throw new haxe.Exception("TODO states.editors.EventEditorState.addEventAtTime");
    }
    // @ref openfl.IEventDispatcher.addEventListener  相似度 0.52（语义参考，非原始实现）
    // @ref openfl.IEventDispatcher.addEventListener  相似度 0.52（语义参考，非原始实现）
    public function addEventToStack():Dynamic {
        // @asm 0x140528730  (官方  行 2535)
        throw new haxe.Exception("TODO states.editors.EventEditorState.addEventToStack");
    }
    // @ref psych.CharacterEditorState.addAnimation  相似度 0.57（语义参考，非原始实现）
    // @ref psych.CharacterEditorState.addAnimation  相似度 0.57（语义参考，非原始实现）
    public function addPlayAnimationEvent():Dynamic {
        // @asm 0x140528f40  (官方  行 2454)
        throw new haxe.Exception("TODO states.editors.EventEditorState.addPlayAnimationEvent");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function addValueUIElement():Dynamic {
        // @asm 0x140529460  (官方  行 2840)
        throw new haxe.Exception("TODO states.editors.EventEditorState.addValueUIElement");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function applyCameraZoom():Dynamic {
        // @asm 0x140523470  (官方  行 3162)
        throw new haxe.Exception("TODO states.editors.EventEditorState.applyCameraZoom");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function applyConductorBPM():Dynamic {
        // @asm 0x140529a50  (官方  行 196)
        throw new haxe.Exception("TODO states.editors.EventEditorState.applyConductorBPM");
    }
    // @ref psych.SndTV.apply  相似度 0.52（语义参考，非原始实现）
    // @ref psych.SndTV.apply  相似度 0.52（语义参考，非原始实现）
    public function applySnapshot():Dynamic {
        // @asm 0x140529b60  (官方  行 3223)
        throw new haxe.Exception("TODO states.editors.EventEditorState.applySnapshot");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function askZeroEventBehavior():Dynamic {
        // @asm 0x1405225d0  (官方  行 552)
        throw new haxe.Exception("TODO states.editors.EventEditorState.askZeroEventBehavior");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function autoLoadEvents():Dynamic {
        // @asm 0x14052a510  (官方  行 478)
        throw new haxe.Exception("TODO states.editors.EventEditorState.autoLoadEvents");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.BaseStage.beatHit  相似度 1.00（语义参考，非原始实现）
    public function beatHit():Dynamic {
        // @asm 0x14052bde0  (官方  行 4109)
        throw new haxe.Exception("TODO states.editors.EventEditorState.beatHit");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x140521270  (官方  行 89)
        throw new haxe.Exception("TODO states.editors.EventEditorState.boot");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function buildEventsArray():Dynamic {
        // @asm 0x14052c220  (官方  行 3472)
        throw new haxe.Exception("TODO states.editors.EventEditorState.buildEventsArray");
    }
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
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function captureDefaultCharacterNames():Dynamic {
        // @asm 0x14052e1b0  (官方  行 1622)
        throw new haxe.Exception("TODO states.editors.EventEditorState.captureDefaultCharacterNames");
    }
    // @ref psych.ChartingState.changeEventsValue  相似度 0.64（语义参考，非原始实现）
    // @ref psych.ChartingState.changeEventsValue  相似度 0.64（语义参考，非原始实现）
    public function changeEventValue():Dynamic {
        // @asm 0x14052e340  (官方  行 2982)
        throw new haxe.Exception("TODO states.editors.EventEditorState.changeEventValue");
    }
    // @ref flixel.FlxLinkedList.clearCache  相似度 0.56（语义参考，非原始实现）
    // @ref flixel.FlxLinkedList.clearCache  相似度 0.56（语义参考，非原始实现）
    public function clearSongAudioCache():Dynamic {
        // @asm 0x14052e7a0  (官方  行 457)
        throw new haxe.Exception("TODO states.editors.EventEditorState.clearSongAudioCache");
    }
    // @ref flixel.BitmapLog.clearAt  相似度 0.56（语义参考，非原始实现）
    // @ref flixel.BitmapLog.clearAt  相似度 0.56（语义参考，非原始实现）
    public function clearStage():Dynamic {
        // @asm 0x14052eec0  (官方  行 1467)
        throw new haxe.Exception("TODO states.editors.EventEditorState.clearStage");
    }
    // @ref psych.SndTV.create_  相似度 0.98（语义参考，非原始实现）
    // @ref psych.BaseStage.create  相似度 1.00（语义参考，非原始实现）
    public function create():Dynamic {
        // @asm 0x14052f0b0  (官方  行 279)
        throw new haxe.Exception("TODO states.editors.EventEditorState.create");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function createChartGrid():Dynamic {
        // @asm 0x140531460  (官方  行 1779)
        throw new haxe.Exception("TODO states.editors.EventEditorState.createChartGrid");
    }
    // @ref psych.BaseStage.create  相似度 0.53（语义参考，非原始实现）
    // @ref psych.BaseStage.create  相似度 0.53（语义参考，非原始实现）
    public function createSnapshot():Dynamic {
        // @asm 0x140533080  (官方  行 3208)
        throw new haxe.Exception("TODO states.editors.EventEditorState.createSnapshot");
    }
    // @ref psych.LuaUtils.destroyObject  相似度 0.56（语义参考，非原始实现）
    // @ref psych.PsychUIBox.destroy  相似度 1.00（语义参考，非原始实现）
    public function destroy():Dynamic  
		tabs = null;
		selectedTab = null;
		this.destroy();
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function destroyEventValueUI():Dynamic {
        // @asm 0x140534460  (官方  行 2971)
        throw new haxe.Exception("TODO states.editors.EventEditorState.destroyEventValueUI");
    }
    // @ref psych.ChartingState.updateSelectedEventText  相似度 0.52（语义参考，非原始实现）
    // @ref psych.ChartingState.updateSelectedEventText  相似度 0.52（语义参考，非原始实现）
    public function duplicateSelectedEvent():Dynamic {
        // @asm 0x1405348a0  (官方  行 2493)
        throw new haxe.Exception("TODO states.editors.EventEditorState.duplicateSelectedEvent");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function ensureBadAppleBG():Dynamic {
        // @asm 0x140535080  (官方  行 1646)
        throw new haxe.Exception("TODO states.editors.EventEditorState.ensureBadAppleBG");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function ensureSelectedVisible():Dynamic {
        // @asm 0x140535720  (官方  行 2723)
        throw new haxe.Exception("TODO states.editors.EventEditorState.ensureSelectedVisible");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function ensureStageForegroundSpritesOnTop():Dynamic {
        // @asm 0x140535920  (官方  行 1523)
        throw new haxe.Exception("TODO states.editors.EventEditorState.ensureStageForegroundSpritesOnTop");
    }
    // @ref openfl.Lib.eval  相似度 0.52（语义参考，非原始实现）
    // @ref openfl.Lib.eval  相似度 0.52（语义参考，非原始实现）
    public function evalFadeAt():Dynamic {
        // @asm 0x140535db0  (官方  行 624)
        throw new haxe.Exception("TODO states.editors.EventEditorState.evalFadeAt");
    }
    // @ref lime.FlashAudioSource.getCurrentTime  相似度 0.50（语义参考，非原始实现）
    // @ref lime.FlashAudioSource.getCurrentTime  相似度 0.50（语义参考，非原始实现）
    public function findEventAtCurrentTime():Dynamic {
        // @asm 0x140535f50  (官方  行 2734)
        throw new haxe.Exception("TODO states.editors.EventEditorState.findEventAtCurrentTime");
    }
    // @ref lime.AIRWindow.focus  相似度 0.56（语义参考，非原始实现）
    // @ref lime.AIRWindow.focus  相似度 0.56（语义参考，非原始实现）
    public function focusChar():Dynamic {
        // @asm 0x140536250  (官方  行 3464)
        throw new haxe.Exception("TODO states.editors.EventEditorState.focusChar");
    }
    // @ref openfl.DateTimeFormatter.format  相似度 0.57（语义参考，非原始实现）
    // @ref flixel.FlxStringUtil.formatTime  相似度 1.00（语义参考，非原始实现）
    public function formatTime():Dynamic  
		var timeString:String = Std.int(Seconds / 60) + ":";
		var timeStringHelper:Int = Std.int(Seconds) % 60;
		if (timeStringHelper < 10)
		{
			timeString += "0";
		}
		timeString += timeStringHelper;
		if (ShowMS)
		{
			timeString += ".";
			timeStringHelper = Std.int((Seconds - Std.int(Seconds)) * 100);
			if (timeStringHelper < 10)
			{
				timeString += "0";
			}
			timeString += timeStringHelper;
		}

		return timeString;
	
    // @ref flixel.FlxStringUtil.formatTime  相似度 0.71（语义参考，非原始实现）
    // @ref flixel.FlxStringUtil.formatTime  相似度 0.71（语义参考，非原始实现）
    public function formatTimeShort():Dynamic {
        // @asm 0x140536830  (官方  行 3092)
        throw new haxe.Exception("TODO states.editors.EventEditorState.formatTimeShort");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function generateStrumNotes():Dynamic {
        // @asm 0x1405369c0  (官方  行 1881)
        throw new haxe.Exception("TODO states.editors.EventEditorState.generateStrumNotes");
    }
    // @ref flixel.FlxSound.get_time  相似度 0.68（语义参考，非原始实现）
    // @ref flixel.FlxSound.get_time  相似度 0.68（语义参考，非原始实现）
    public function getBpmAtTime():Dynamic {
        // @asm 0x140537140  (官方  行 172)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getBpmAtTime");
    }
    // @ref psych.HealthIcon.getCharacter  相似度 0.69（语义参考，非原始实现）
    // @ref psych.HealthIcon.getCharacter  相似度 0.69（语义参考，非原始实现）
    public function getCharacterByTarget():Dynamic {
        // @asm 0x140537660  (官方  行 3442)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getCharacterByTarget");
    }
    // @ref flixel.AssetFrontEnd.getText  相似度 0.53（语义参考，非原始实现）
    // @ref flixel.AssetFrontEnd.getText  相似度 0.53（语义参考，非原始实现）
    public function getEventLabelText():Dynamic {
        // @asm 0x140537ac0  (官方  行 2067)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getEventLabelText");
    }
    // @ref psych.GameplayChangersSubstate.getValue  相似度 0.70（语义参考，非原始实现）
    // @ref psych.GameplayChangersSubstate.getValue  相似度 0.70（语义参考，非原始实现）
    public function getEventValue():Dynamic {
        // @asm 0x140537c50  (官方  行 2998)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getEventValue");
    }
    // @ref flixel.FlxSound.get_time  相似度 0.51（语义参考，非原始实现）
    // @ref flixel.FlxSound.get_time  相似度 0.51（语义参考，非原始实现）
    public function getEventsAtSameTime():Dynamic {
        // @asm 0x140538530  (官方  行 2630)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getEventsAtSameTime");
    }
    // @ref flixel.FlxSound.get_time  相似度 0.65（语义参考，非原始实现）
    // @ref flixel.FlxSound.get_time  相似度 0.65（语义参考，非原始实现）
    public function getEventsAtTime():Dynamic {
        // @asm 0x140538a20  (官方  行 2664)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getEventsAtTime");
    }
    // @ref openfl.TextField.__getGroup  相似度 0.53（语义参考，非原始实现）
    // @ref openfl.TextField.__getGroup  相似度 0.53（语义参考，非原始实现）
    public function getEventsTabGroup():Dynamic {
        // @asm 0x140538d40  (官方  行 2833)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getEventsTabGroup");
    }
    // @ref flixel.FlxGroup.getFirstIndex  相似度 0.63（语义参考，非原始实现）
    // @ref flixel.FlxGroup.getFirstIndex  相似度 0.63（语义参考，非原始实现）
    public function getFirstEventIndexAtTime():Dynamic {
        // @asm 0x140538f80  (官方  行 2675)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getFirstEventIndexAtTime");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function getGroupedEventLabelText():Dynamic {
        // @asm 0x140539280  (官方  行 2056)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getGroupedEventLabelText");
    }
    // @ref psych.ChartingState.getMaxNoteTime  相似度 0.65（语义参考，非原始实现）
    // @ref psych.ChartingState.getMaxNoteTime  相似度 0.65（语义参考，非原始实现）
    public function getMaxEventTime():Dynamic {
        // @asm 0x1405395a0  (官方  行 2684)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getMaxEventTime");
    }
    // @ref flixel.FlxSound.get_time  相似度 0.62（语义参考，非原始实现）
    // @ref flixel.FlxSound.get_time  相似度 0.62（语义参考，非原始实现）
    public function getPreviewTimeMs():Dynamic {
        // @asm 0x140539870  (官方  行 619)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getPreviewTimeMs");
    }
    // @ref psych.Paths.getPath  相似度 0.70（语义参考，非原始实现）
    // @ref psych.Paths.getPath  相似度 0.70（语义参考，非原始实现）
    public function getSongPath():Dynamic {
        // @asm 0x140539a30  (官方  行 450)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getSongPath");
    }
    // @ref flixel.BitmapFrontEnd.getUniqueKey  相似度 0.47（语义参考，非原始实现）
    // @ref flixel.BitmapFrontEnd.getUniqueKey  相似度 0.47（语义参考，非原始实现）
    public function getUniqueEventTimes():Dynamic {
        // @asm 0x140522720  (官方  行 2655)
        throw new haxe.Exception("TODO states.editors.EventEditorState.getUniqueEventTimes");
    }
    // @ref psych.Character.changeCharacter  相似度 0.70（语义参考，非原始实现）
    // @ref psych.Character.changeCharacter  相似度 0.70（语义参考，非原始实现）
    public function handleChangeCharacter():Dynamic {
        // @asm 0x14053a5b0  (官方  行 3369)
        throw new haxe.Exception("TODO states.editors.EventEditorState.handleChangeCharacter");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function insertCharacterAtSameLayer():Dynamic {
        // @asm 0x14053b3d0  (官方  行 1539)
        throw new haxe.Exception("TODO states.editors.EventEditorState.insertCharacterAtSameLayer");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function loadCameraOffsets():Dynamic {
        // @asm 0x14053b5b0  (官方  行 1449)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadCameraOffsets");
    }
    // @ref psych.DialogueCharacterEditorState.loadCharacter  相似度 0.52（语义参考，非原始实现）
    // @ref psych.DialogueCharacterEditorState.loadCharacter  相似度 0.52（语义参考，非原始实现）
    public function loadCharacters():Dynamic {
        // @asm 0x14053b8e0  (官方  行 1570)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadCharacters");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function loadCustomEvents():Dynamic {
        // @asm 0x14053c9f0  (官方  行 1339)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadCustomEvents");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function loadEventsDialog():Dynamic {
        // @asm 0x14053fb30  (官方  行 3568)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadEventsDialog");
    }
    // @ref lime.Loader.loadFilePromise  相似度 0.57（语义参考，非原始实现）
    // @ref psych.ChartingState.loadFileList  相似度 1.00（语义参考，非原始实现）
    public function loadFileList():Dynamic  
		if(fileTypes == null) fileTypes = ['.json'];

		var fileList:Array<String> = [];
		if(optionalList != null)
		{
			for (file in Mods.mergeAllTextsNamed(optionalList))
			{
				file = file.trim();
				if(file.length > 0 && !fileList.contains(file))
					fileList.push(file);
			}
		}

		for (directory in Mods.directoriesWithFile(Paths.getSharedPath(), mainFolder))
		{
			for (file in FileSystem.readDirectory(directory))
			{
				var path = haxe.io.Path.join([directory, file.trim()]);
				if (!FileSystem.isDirectory(path) && !file.startsWith('readme.'))
				{
					for (fileType in fileTypes)
					{
						var fileToCheck:String = file.substr(0, file.length - fileType.length);
						if(fileToCheck.length > 0 && path.endsWith(fileType) && !fileList.contains(fileToCheck))
						{
							fileList.push(fileToCheck);
							break;
						}
					}
				}
			}
		}
		return fileList;
	
    // @ref psych.Snd.loadSong  相似度 0.68（语义参考，非原始实现）
    // @ref psych.Snd.loadSong  相似度 0.68（语义参考，非原始实现）
    public function loadSongByName():Dynamic {
        // @asm 0x140540a90  (官方  行 1173)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadSongByName");
    }
    // @ref psych.Snd.loadSong  相似度 0.70（语义参考，非原始实现）
    // @ref psych.Snd.loadSong  相似度 0.70（语义参考，非原始实现）
    public function loadSongNotes():Dynamic {
        // @asm 0x140522870  (官方  行 1167)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadSongNotes");
    }
    // @ref psych.Achievements.load  相似度 0.53（语义参考，非原始实现）
    // @ref psych.Achievements.load  相似度 0.53（语义参考，非原始实现）
    public function loadStage():Dynamic {
        // @asm 0x140542d10  (官方  行 1479)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadStage");
    }
    // @ref psych.StageEditorState.loadJsonAssetDirectory  相似度 0.66（语义参考，非原始实现）
    // @ref psych.StageEditorState.loadJsonAssetDirectory  相似度 0.66（语义参考，非原始实现）
    public function loadStageAssetDirectory():Dynamic {
        // @asm 0x1405434b0  (官方  行 1330)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadStageAssetDirectory");
    }
    // @ref psych.Achievements.load  相似度 0.52（语义参考，非原始实现）
    // @ref psych.Achievements.load  相似度 0.52（语义参考，非原始实现）
    public function loadVocals():Dynamic {
        // @asm 0x1405436b0  (官方  行 982)
        throw new haxe.Exception("TODO states.editors.EventEditorState.loadVocals");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function makeCharacterSing():Dynamic {
        // @asm 0x140544de0  (官方  行 4096)
        throw new haxe.Exception("TODO states.editors.EventEditorState.makeCharacterSing");
    }
    // @ref psych.CharacterEditorState.makeUIMenu  相似度 0.57（语义参考，非原始实现）
    // @ref psych.CharacterEditorState.makeUIMenu  相似度 0.57（语义参考，非原始实现）
    public function makeUI():Dynamic {
        // @asm 0x140522b30  (官方  行 2178)
        throw new haxe.Exception("TODO states.editors.EventEditorState.makeUI");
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
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function navigateStackedEvent():Dynamic {
        // @asm 0x14054a180  (官方  行 2515)
        throw new haxe.Exception("TODO states.editors.EventEditorState.navigateStackedEvent");
    }
    public function new() {
        // @asm 0x140521560  (官方  行 70)
        throw new haxe.Exception("TODO states.editors.EventEditorState.new");
    }
    // @ref lime.HTMLLoader.cancelLoad  相似度 0.84（语义参考，非原始实现）
    // @ref psych.DialogueCharacterEditorState.onLoadCancel  相似度 1.00（语义参考，非原始实现）
    public function onLoadCancel():Dynamic  
		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
		_file.removeEventListener(Event.CANCEL, onLoadCancel);
		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
		_file = null;
		trace("Cancelled file loading.");
	
    // @ref psych.FileDialogHandler.onLoadDirectoryComplete  相似度 0.69（语义参考，非原始实现）
    // @ref psych.DialogueCharacterEditorState.onLoadComplete  相似度 1.00（语义参考，非原始实现）
    public function onLoadComplete():Dynamic  
		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
		_file.removeEventListener(Event.CANCEL, onLoadCancel);
		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);

		#if sys
		var fullPath:String = null;
		@:privateAccess
		if(_file.__path != null) fullPath = _file.__path;

		if(fullPath != null) {
			var rawJson:String = File.getContent(fullPath);
			if(rawJson != null) {
				var loadedChar:DialogueCharacterFile = cast Json.parse(rawJson);
				if(loadedChar.dialogue_pos != null) //Make sure it's really a dialogue character
				{
					var cutName:String = _file.name.substr(0, _file.name.length - 5);
					trace("Successfully loaded file: " + cutName);
					character.jsonFile = loadedChar;
					reloadCharacter();
					reloadAnimationsDropDown();
					updateCharTypeBox();
					updateTextBox();
					daText.resetDialogue();
					imageInputText.text = character.jsonFile.image;
					scaleStepper.value = character.jsonFile.scale;
					xStepper.value = character.jsonFile.position[0];
					yStepper.value = character.jsonFile.position[1];
					_file = null;
					return;
				}
			}
		}
		_file = null;
		#else
		trace("File couldn't be loaded! You aren't on Desktop, are you?");
		#end
	
    // @ref lime.AssetLibrary.load_onError  相似度 0.91（语义参考，非原始实现）
    // @ref psych.DialogueCharacterEditorState.onLoadError  相似度 1.00（语义参考，非原始实现）
    public function onLoadError():Dynamic  
		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
		_file.removeEventListener(Event.CANCEL, onLoadCancel);
		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
		_file = null;
		trace("Problem loading file");
	
    // @ref psych.LoadingState.onLoad  相似度 0.55（语义参考，非原始实现）
    // @ref psych.LoadingState.onLoad  相似度 0.55（语义参考，非原始实现）
    public function onLoadSelect():Dynamic {
        // @asm 0x14054ac50  (官方  行 3576)
        throw new haxe.Exception("TODO states.editors.EventEditorState.onLoadSelect");
    }
    // @ref psych.FileDialogHandler.onCancelFn  相似度 0.57（语义参考，非原始实现）
    // @ref psych.CharacterEditorState.onSaveCancel  相似度 1.00（语义参考，非原始实现）
    public function onSaveCancel():Dynamic  
		if(_file == null) return;
		_file.removeEventListener(Event.COMPLETE, onSaveComplete);
		_file.removeEventListener(Event.CANCEL, onSaveCancel);
		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
		_file = null;
	
    // @ref psych.Snd.onComplete  相似度 0.60（语义参考，非原始实现）
    // @ref psych.CharacterEditorState.onSaveComplete  相似度 1.00（语义参考，非原始实现）
    public function onSaveComplete():Dynamic  
		if(_file == null) return;
		_file.removeEventListener(Event.COMPLETE, onSaveComplete);
		_file.removeEventListener(Event.CANCEL, onSaveCancel);
		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
		_file = null;
		FlxG.log.notice("Successfully saved file.");
	
    // @ref psych.Discord.onError  相似度 0.58（语义参考，非原始实现）
    // @ref psych.CharacterEditorState.onSaveError  相似度 1.00（语义参考，非原始实现）
    public function onSaveError():Dynamic  
		if(_file == null) return;
		_file.removeEventListener(Event.COMPLETE, onSaveComplete);
		_file.removeEventListener(Event.CANCEL, onSaveCancel);
		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
		_file = null;
		FlxG.log.error("Problem saving file");
	
    // @ref flixel.AssetFrontEnd.parseJson  相似度 0.69（语义参考，非原始实现）
    // @ref flixel.AssetFrontEnd.parseJson  相似度 0.69（语义参考，非原始实现）
    public function parseEventsJson():Dynamic {
        // @asm 0x14054b8d0  (官方  行 834)
        throw new haxe.Exception("TODO states.editors.EventEditorState.parseEventsJson");
    }
    // @ref psych.VideoSprite.pause  相似度 0.54（语义参考，非原始实现）
    // @ref psych.VideoSprite.pause  相似度 0.54（语义参考，非原始实现）
    public function pauseVocals():Dynamic {
        // @asm 0x14054cc80  (官方  行 1325)
        throw new haxe.Exception("TODO states.editors.EventEditorState.pauseVocals");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function preloadCharactersFromEvents():Dynamic {
        // @asm 0x14054cdd0  (官方  行 3306)
        throw new haxe.Exception("TODO states.editors.EventEditorState.preloadCharactersFromEvents");
    }
    // @ref psych.LoadingState.preloadCharacter  相似度 0.72（语义参考，非原始实现）
    // @ref psych.LoadingState.preloadCharacter  相似度 0.72（语义参考，非原始实现）
    public function preloadSingleCharacter():Dynamic {
        // @asm 0x14054dc60  (官方  行 3263)
        throw new haxe.Exception("TODO states.editors.EventEditorState.preloadSingleCharacter");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function rebuildBadAppleStateForTime():Dynamic {
        // @asm 0x14054e530  (官方  行 685)
        throw new haxe.Exception("TODO states.editors.EventEditorState.rebuildBadAppleStateForTime");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function rebuildCharacterStateForTime():Dynamic {
        // @asm 0x14054f560  (官方  行 1675)
        throw new haxe.Exception("TODO states.editors.EventEditorState.rebuildCharacterStateForTime");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function rebuildChartEventSprites():Dynamic {
        // @asm 0x14054f940  (官方  行 1989)
        throw new haxe.Exception("TODO states.editors.EventEditorState.rebuildChartEventSprites");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function rebuildFadeStateForTime():Dynamic {
        // @asm 0x140550e50  (官方  行 633)
        throw new haxe.Exception("TODO states.editors.EventEditorState.rebuildFadeStateForTime");
    }
    // @ref flixel.FlxBasePath.setNextIndex  相似度 0.46（语义参考，非原始实现）
    // @ref flixel.FlxBasePath.setNextIndex  相似度 0.46（语义参考，非原始实现）
    public function rebuildNextEventIndex():Dynamic {
        // @asm 0x1405515a0  (官方  行 2699)
        throw new haxe.Exception("TODO states.editors.EventEditorState.rebuildNextEventIndex");
    }
    // @ref flixel.FlxBasePath.setNextIndex  相似度 0.47（语义参考，非原始实现）
    // @ref flixel.FlxBasePath.setNextIndex  相似度 0.47（语义参考，非原始实现）
    public function rebuildNextNoteIndex():Dynamic {
        // @asm 0x140551800  (官方  行 3125)
        throw new haxe.Exception("TODO states.editors.EventEditorState.rebuildNextNoteIndex");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function rebuildTransientCameraFxForTime():Dynamic {
        // @asm 0x140551a60  (官方  行 682)
        throw new haxe.Exception("TODO states.editors.EventEditorState.rebuildTransientCameraFxForTime");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.ChartingState.redo  相似度 1.00（语义参考，非原始实现）
    public function redo():Dynamic  
		if(isMovingNotes || currentUndo < 1)
		{
			FlxG.sound.play(Paths.sound('cancelMenu'), 0.4);
			return;
		}

		currentUndo--;
		var action:UndoStruct = undoActions[currentUndo];
		switch(action.action)
		{
			case ADD_NOTE:
				actionPushNotes(action.data.notes, action.data.events);

			case DELETE_NOTE:
				actionRemoveNotes(action.data.notes, action.data.events);

			case MOVE_NOTE:
				actionRemoveNotes(action.data.originalNotes, action.data.originalEvents);
				actionPushNotes(action.data.movedNotes, action.data.movedEvents);
				onSelectNote();

			case SELECT_NOTE:
				resetSelectedNotes();
				selectedNotes = action.data.current;
				if(lockedEvents) selectedNotes = selectedNotes.filter((note:MetaNote) -> !note.isEvent);
				onSelectNote();
		}
		showOutput('Redo #${currentUndo+1}: ${action.action}');
		FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function refreshFadeOverlayVisibility():Dynamic {
        // @asm 0x140551d00  (官方  行 597)
        throw new haxe.Exception("TODO states.editors.EventEditorState.refreshFadeOverlayVisibility");
    }
    // @ref psych.ChartingState.getMaxNoteTime  相似度 0.45（语义参考，非原始实现）
    // @ref psych.ChartingState.getMaxNoteTime  相似度 0.45（语义参考，非原始实现）
    public function refreshMaxTime():Dynamic {
        // @asm 0x140551e60  (官方  行 2693)
        throw new haxe.Exception("TODO states.editors.EventEditorState.refreshMaxTime");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function refreshStageForegroundSprites():Dynamic {
        // @asm 0x140551fc0  (官方  行 1506)
        throw new haxe.Exception("TODO states.editors.EventEditorState.refreshStageForegroundSprites");
    }
    // @ref lime.CLIHelper.param  相似度 0.46（语义参考，非原始实现）
    // @ref lime.CLIHelper.param  相似度 0.46（语义参考，非原始实现）
    public function regenerateParamUI():Dynamic {
        // @asm 0x1405238b0  (官方  行 2931)
        throw new haxe.Exception("TODO states.editors.EventEditorState.regenerateParamUI");
    }
    // @ref psych.DialogueCharacterEditorState.reloadCharacter  相似度 0.52（语义参考，非原始实现）
    // @ref psych.StageEditorState.reloadCharacters  相似度 1.00（语义参考，非原始实现）
    public function reloadCharacters():Dynamic  
		if(stageJson._editorMeta != null)
		{
			gf.changeCharacter(stageJson._editorMeta.gf);
			dad.changeCharacter(stageJson._editorMeta.dad);
			boyfriend.changeCharacter(stageJson._editorMeta.boyfriend);
		}
		repositionGirlfriend();
		repositionDad();
		repositionBoyfriend();

		focusRadioGroup.checked = -1;
		FlxG.camera.target = null;
		var point = focusOnTarget('boyfriend');
		FlxG.camera.scroll.set(point.x - FlxG.width/2, point.y - FlxG.height/2);
		FlxG.camera.zoom = stageJson.defaultZoom;
		oppDropdown.selectedLabel = dad.curCharacter;
		gfDropdown.selectedLabel = gf.curCharacter;
		plDropdown.selectedLabel = boyfriend.curCharacter;
	
    // @ref psych.StageEditorState.reloadStageDropDown  相似度 0.57（语义参考，非原始实现）
    // @ref psych.StageEditorState.reloadStageDropDown  相似度 0.57（语义参考，非原始实现）
    public function reloadStage():Dynamic {
        // @asm 0x140555f50  (官方  行 1547)
        throw new haxe.Exception("TODO states.editors.EventEditorState.reloadStage");
    }
    // @ref openfl.IEventDispatcher.removeEventListener  相似度 0.46（语义参考，非原始实现）
    // @ref openfl.IEventDispatcher.removeEventListener  相似度 0.46（语义参考，非原始实现）
    public function removeEventFromStack():Dynamic {
        // @asm 0x1405562e0  (官方  行 2564)
        throw new haxe.Exception("TODO states.editors.EventEditorState.removeEventFromStack");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function removeLoadingOverlay():Dynamic {
        // @asm 0x140556670  (官方  行 392)
        throw new haxe.Exception("TODO states.editors.EventEditorState.removeLoadingOverlay");
    }
    // @ref openfl.IEventDispatcher.removeEventListener  相似度 0.52（语义参考，非原始实现）
    // @ref openfl.IEventDispatcher.removeEventListener  相似度 0.52（语义参考，非原始实现）
    public function removeSelectedEvent():Dynamic {
        // @asm 0x140523680  (官方  行 2604)
        throw new haxe.Exception("TODO states.editors.EventEditorState.removeSelectedEvent");
    }
    // @ref lime.ConfigHelper.removeConfigValue  相似度 0.53（语义参考，非原始实现）
    // @ref lime.ConfigHelper.removeConfigValue  相似度 0.53（语义参考，非原始实现）
    public function removeValueUIElement():Dynamic {
        // @asm 0x140556c10  (官方  行 2845)
        throw new haxe.Exception("TODO states.editors.EventEditorState.removeValueUIElement");
    }
    // @ref flixel.Tooltip.reposition  相似度 0.55（语义参考，非原始实现）
    // @ref flixel.Tooltip.reposition  相似度 0.55（语义参考，非原始实现）
    public function repositionCharacters():Dynamic {
        // @asm 0x140556d70  (官方  行 1761)
        throw new haxe.Exception("TODO states.editors.EventEditorState.repositionCharacters");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function resetBadAppleEffect():Dynamic {
        // @asm 0x140557be0  (官方  行 1635)
        throw new haxe.Exception("TODO states.editors.EventEditorState.resetBadAppleEffect");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function resetCharactersToDefaults():Dynamic {
        // @asm 0x140557fe0  (官方  行 1628)
        throw new haxe.Exception("TODO states.editors.EventEditorState.resetCharactersToDefaults");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function resetLuaScripts():Dynamic {
        // @asm 0x1405581c0  (官方  行 4274)
        throw new haxe.Exception("TODO states.editors.EventEditorState.resetLuaScripts");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function restoreCameraState():Dynamic {
        // @asm 0x1405584d0  (官方  行 3185)
        throw new haxe.Exception("TODO states.editors.EventEditorState.restoreCameraState");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function runDeferredInit():Dynamic {
        // @asm 0x1405588e0  (官方  行 398)
        throw new haxe.Exception("TODO states.editors.EventEditorState.runDeferredInit");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function runEventsBetween():Dynamic {
        // @asm 0x140559270  (官方  行 3097)
        throw new haxe.Exception("TODO states.editors.EventEditorState.runEventsBetween");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function runInitialEvents():Dynamic {
        // @asm 0x140559650  (官方  行 2706)
        throw new haxe.Exception("TODO states.editors.EventEditorState.runInitialEvents");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function runNotesBetween():Dynamic {
        // @asm 0x1405598d0  (官方  行 3110)
        throw new haxe.Exception("TODO states.editors.EventEditorState.runNotesBetween");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function saveCameraState():Dynamic {
        // @asm 0x140559c70  (官方  行 3177)
        throw new haxe.Exception("TODO states.editors.EventEditorState.saveCameraState");
    }
    // @ref psych.Achievements.save  相似度 0.52（语义参考，非原始实现）
    // @ref psych.Achievements.save  相似度 0.52（语义参考，非原始实现）
    public function saveEvents():Dynamic {
        // @asm 0x140559e30  (官方  行 3491)
        throw new haxe.Exception("TODO states.editors.EventEditorState.saveEvents");
    }
    // @ref openfl.FileReference.saveFileDialog_onSave  相似度 0.53（语义参考，非原始实现）
    // @ref openfl.FileReference.saveFileDialog_onSave  相似度 0.53（语义参考，非原始实现）
    public function saveEventsDialog():Dynamic {
        // @asm 0x14055a8a0  (官方  行 3555)
        throw new haxe.Exception("TODO states.editors.EventEditorState.saveEventsDialog");
    }
    // @ref lime.HTMLLoader.historyGo  相似度 0.51（语义参考，非原始实现）
    // @ref lime.HTMLLoader.historyGo  相似度 0.51（语义参考，非原始实现）
    public function saveToHistory():Dynamic {
        // @asm 0x14055ad50  (官方  行 3241)
        throw new haxe.Exception("TODO states.editors.EventEditorState.saveToHistory");
    }
    // @ref openfl.BaseScrollPane.onScrollEvent  相似度 0.51（语义参考，非原始实现）
    // @ref openfl.BaseScrollPane.onScrollEvent  相似度 0.51（语义参考，非原始实现）
    public function scrollToCurrentTimeEvent():Dynamic {
        // @asm 0x14055aeb0  (官方  行 2742)
        throw new haxe.Exception("TODO states.editors.EventEditorState.scrollToCurrentTimeEvent");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.BaseStage.sectionHit  相似度 1.00（语义参考，非原始实现）
    public function sectionHit():Dynamic {
        // @asm 0x14055b000  (官方  行 4134)
        throw new haxe.Exception("TODO states.editors.EventEditorState.sectionHit");
    }
    // @ref openfl.NetStream.set_speed  相似度 0.51（语义参考，非原始实现）
    // @ref openfl.NetStream.set_speed  相似度 0.51（语义参考，非原始实现）
    public function setEditorAnimSpeed():Dynamic {
        // @asm 0x14055b2b0  (官方  行 1617)
        throw new haxe.Exception("TODO states.editors.EventEditorState.setEditorAnimSpeed");
    }
    // @ref flixel.VarTween.setStartValues  相似度 0.55（语义参考，非原始实现）
    // @ref flixel.VarTween.setStartValues  相似度 0.55（语义参考，非原始实现）
    public function setEventUIValues():Dynamic {
        // @asm 0x14055b480  (官方  行 3038)
        throw new haxe.Exception("TODO states.editors.EventEditorState.setEventUIValues");
    }
    // @ref flixel.FlxAnimationController.set_paused  相似度 0.65（语义参考，非原始实现）
    // @ref flixel.FlxAnimationController.set_paused  相似度 0.65（语义参考，非原始实现）
    public function setPreviewPaused():Dynamic {
        // @asm 0x14055c280  (官方  行 560)
        throw new haxe.Exception("TODO states.editors.EventEditorState.setPreviewPaused");
    }
    // @ref flixel.FlxFrame.sort  相似度 0.52（语义参考，非原始实现）
    // @ref flixel.FlxFrame.sort  相似度 0.52（语义参考，非原始实现）
    public function sortEvents():Dynamic {
        // @asm 0x140523190  (官方  行 2622)
        throw new haxe.Exception("TODO states.editors.EventEditorState.sortEvents");
    }
    // @ref psych.PlayState.startLuasNamed  相似度 0.47（语义参考，非原始实现）
    // @ref psych.PlayState.startLuasNamed  相似度 0.47（语义参考，非原始实现）
    public function startLuasForEvent():Dynamic {
        // @asm 0x14055c880  (官方  行 4188)
        throw new haxe.Exception("TODO states.editors.EventEditorState.startLuasForEvent");
    }
    // @ref flixel.FlxCamera.stopShake  相似度 0.69（语义参考，非原始实现）
    // @ref flixel.FlxCamera.stopShake  相似度 0.69（语义参考，非原始实现）
    public function stopScreenShake():Dynamic {
        // @asm 0x14055cff0  (官方  行 602)
        throw new haxe.Exception("TODO states.editors.EventEditorState.stopScreenShake");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function syncConductorTime():Dynamic {
        // @asm 0x14055d290  (官方  行 163)
        throw new haxe.Exception("TODO states.editors.EventEditorState.syncConductorTime");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function syncVocalsToMusic():Dynamic {
        // @asm 0x14055d420  (官方  行 1289)
        throw new haxe.Exception("TODO states.editors.EventEditorState.syncVocalsToMusic");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function triggerNoteSing():Dynamic {
        // @asm 0x14055d830  (官方  行 3132)
        throw new haxe.Exception("TODO states.editors.EventEditorState.triggerNoteSing");
    }
    // @ref lime.CFFI.__tryLoad  相似度 0.51（语义参考，非原始实现）
    // @ref lime.CFFI.__tryLoad  相似度 0.51（语义参考，非原始实现）
    public function tryDirectVocalLoad():Dynamic {
        // @asm 0x14055dc70  (官方  行 1073)
        throw new haxe.Exception("TODO states.editors.EventEditorState.tryDirectVocalLoad");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function tryInitMusic():Dynamic {
        // @asm 0x140523a20  (官方  行 974)
        throw new haxe.Exception("TODO states.editors.EventEditorState.tryInitMusic");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.ChartingState.undo  相似度 1.00（语义参考，非原始实现）
    public function undo():Dynamic  
		if(isMovingNotes || currentUndo >= undoActions.length)
		{
			FlxG.sound.play(Paths.sound('cancelMenu'), 0.4);
			return;
		}

		var action:UndoStruct = undoActions[currentUndo];
		switch(action.action)
		{
			case ADD_NOTE:
				actionRemoveNotes(action.data.notes, action.data.events);

			case DELETE_NOTE:
				actionPushNotes(action.data.notes, action.data.events);

			case MOVE_NOTE:
				actionRemoveNotes(action.data.movedNotes, action.data.movedEvents);
				actionPushNotes(action.data.originalNotes, action.data.originalEvents);
				onSelectNote();

			case SELECT_NOTE:
				resetSelectedNotes();
				selectedNotes = action.data.old;
				if(lockedEvents) selectedNotes = selectedNotes.filter((note:MetaNote) -> !note.isEvent);
				onSelectNote();
		}
		showOutput('Undo #${currentUndo+1}: ${action.action}');
		FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
		currentUndo++;
	
    // @ref psych.WeekEditorState.updateBG  相似度 0.96（语义参考，非原始实现）
    // @ref psych.CustomFadeTransition.update  相似度 1.00（语义参考，非原始实现）
    public function update():Dynamic  
		this.update(elapsed);

		final height:Float = FlxG.height * Math.max(camera.zoom, 0.001);
		final targetPos:Float = transGradient.height + 50 * Math.max(camera.zoom, 0.001);
		if(duration > 0)
			transGradient.y += (height + targetPos) * elapsed / duration;
		else
			transGradient.y = (targetPos) * elapsed;

		if(isTransIn)
			transBlack.y = transGradient.y + transGradient.height;
		else
			transBlack.y = transGradient.y - transBlack.height;

		if(transGradient.y >= targetPos)
		{
			close();
		}
	
    // @ref psych.CharacterEditorState.updateCharacterPositions  相似度 0.61（语义参考，非原始实现）
    // @ref psych.CharacterEditorState.updateCharacterPositions  相似度 0.61（语义参考，非原始实现）
    public function updateCharacterAnimations():Dynamic {
        // @asm 0x1405634d0  (官方  行 4070)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateCharacterAnimations");
    }
    // @ref flixel.FlxInputText.updateSelectionSprites  相似度 0.48（语义参考，非原始实现）
    // @ref flixel.FlxInputText.updateSelectionSprites  相似度 0.48（语义参考，非原始实现）
    public function updateChartEventSprites():Dynamic {
        // @asm 0x140563860  (官方  行 2092)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateChartEventSprites");
    }
    // @ref psych.ChartingState.updateChartData  相似度 0.57（语义参考，非原始实现）
    // @ref psych.ChartingState.updateChartData  相似度 0.57（语义参考，非原始实现）
    public function updateChartGrid():Dynamic {
        // @asm 0x1405644a0  (官方  行 1913)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateChartGrid");
    }
    // @ref psych.MetaNote.updateEventText  相似度 0.59（语义参考，非原始实现）
    // @ref psych.MetaNote.updateEventText  相似度 0.59（语义参考，非原始实现）
    public function updateEventList():Dynamic {
        // @asm 0x140565100  (官方  行 2751)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateEventList");
    }
    // @ref psych.MetaNote.updateEventText  相似度 0.78（语义参考，非原始实现）
    // @ref psych.MetaNote.updateEventText  相似度 0.78（语义参考，非原始实现）
    public function updateEventTextLabel():Dynamic {
        // @asm 0x140565930  (官方  行 2070)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateEventTextLabel");
    }
    // @ref flixel.FlxCamera.updateFade  相似度 0.67（语义参考，非原始实现）
    // @ref flixel.FlxCamera.updateFade  相似度 0.67（语义参考，非原始实现）
    public function updateFadeCamerasFx():Dynamic {
        // @asm 0x140565df0  (官方  行 765)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateFadeCamerasFx");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function updateLoadingMessage():Dynamic {
        // @asm 0x140566050  (官方  行 389)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateLoadingMessage");
    }
    // @ref flixel.FlxCamera.updateShake  相似度 0.69（语义参考，非原始实现）
    // @ref flixel.FlxCamera.updateShake  相似度 0.69（语义参考，非原始实现）
    public function updateScreenShakeFx():Dynamic {
        // @asm 0x140566190  (官方  行 781)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateScreenShakeFx");
    }
    // @ref psych.MetaNote.updateEventText  相似度 0.76（语义参考，非原始实现）
    // @ref psych.ChartingState.updateSelectedEventText  相似度 1.00（语义参考，非原始实现）
    public function updateSelectedEventText():Dynamic  
		if(selectedNotes.length == 1 && selectedNotes[0].isEvent)
		{
			var eventNote:EventMetaNote = cast (selectedNotes[0], EventMetaNote);
			curEventSelected = Std.int(FlxMath.bound(curEventSelected, 0, eventNote.events.length - 1));
			selectedEventText.text = 'Selected Event: ${curEventSelected + 1} / ${eventNote.events.length}';
			selectedEventText.visible = true;
			
			var myEvent:Array<String> = eventNote.events[curEventSelected];
			if(myEvent != null)
			{
				var eventName:String = (myEvent[0] != null) ? myEvent[0] : '';
				for (num => event in eventsList)
				{
					if(event[0] == eventName)
					{
						eventDropDown.selectedIndex = num;
						break;
					}
				}
				value1InputText.text = (myEvent[1] != null) ? myEvent[1] : '';
				value2InputText.text = (myEvent[2] != null) ? myEvent[2] : '';
			}
		}
		else selectedEventText.visible = false;
	
    // @ref psych.ChartingState.updateSelectedEventText  相似度 0.78（语义参考，非原始实现）
    // @ref psych.ChartingState.updateSelectedEventText  相似度 0.78（语义参考，非原始实现）
    public function updateSelectedEventUI():Dynamic {
        // @asm 0x140566cf0  (官方  行 2778)
        throw new haxe.Exception("TODO states.editors.EventEditorState.updateSelectedEventUI");
    }
    // @ref flixel.FlxSprite.updateColorTransform  相似度 0.53（语义参考，非原始实现）
    // @ref psych.ChartingState.updateVortexColor  相似度 1.00（语义参考，非原始实现）
    public function updateVortexColor():Dynamic  
		this._shouldReset = shouldReset;
		super();
	
}
