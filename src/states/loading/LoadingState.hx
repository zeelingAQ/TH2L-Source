package states.loading;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LoadingState extends FlxState {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _closeBytecodeCompiler():Dynamic {
        // @asm 0x14109bec0  (官方  行 609)
        throw new haxe.Exception("TODO states.loading.LoadingState._closeBytecodeCompiler");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _ensureLuaBytecodeEmbedded():Dynamic {
        // @asm 0x14109c070  (官方  行 581)
        throw new haxe.Exception("TODO states.loading.LoadingState._ensureLuaBytecodeEmbedded");
    }
    // @ref psych.Snd.loadEvent  相似度 0.98（语义参考，非原始实现）
    // @ref psych.Snd.loadEvent  相似度 0.98（语义参考，非原始实现）
    public function _loadEvent():Dynamic  
		if ( released ) {
			//#if (!prod) 
			//trace("FMOD not active "+path);
			//#end
			return null;
		}
		
		
		if( DEBUG_TRACK) trace("Snd:loadingEvent " + path);
		
		if ( !path.startsWith("event:/"))
			path = "event:/" + path;
		
		var fss : FmodStudioSystemRef = faxe.FaxeRef.getStudioSystem();
		var ev = fss.getEvent( path);
		
		if ( ev == null ) return null;
		
		if ( !ev.isLoaded() ){
			var t0 = haxe.Timer.stamp();
			ev.loadSampleData();
			var t1 = haxe.Timer.stamp();
			#if debug
			//trace("time to preload:" + (t1 - t0));
			#end
		}
		
		return new SoundEvent( ev, path);
	
    // @ref psych.ChartingState.loadFileList  相似度 0.56（语义参考，非原始实现）
    // @ref psych.ChartingState.loadFileList  相似度 0.56（语义参考，非原始实现）
    public function _loadFileByExt():Dynamic {
        // @asm 0x14109f820  (官方  行 820)
        throw new haxe.Exception("TODO states.loading.LoadingState._loadFileByExt");
    }
    // @ref lime.HTML5HTTPRequest.__loadImage  相似度 0.99（语义参考，非原始实现）
    // @ref lime.HTML5HTTPRequest.__loadImage  相似度 0.99（语义参考，非原始实现）
    public function _loadImage():Dynamic  
		var image = new JSImage();

		if (!__isSameOrigin(uri))
		{
			image.crossOrigin = "Anonymous";
		}

		if (supportsImageProgress == null)
		{
			supportsImageProgress = untyped #if haxe4 js.Syntax.code #else __js__ #end ("'onprogress' in image");
		}

		if (supportsImageProgress || __isInMemoryURI(uri))
		{
			image.addEventListener("load", function(event)
			{
				__revokeBlobURI(uri, options);
				var buffer = new ImageBuffer(null, image.width, image.height);
				buffer.__srcImage = cast image;

				activeRequests--;
				processQueue();

				promise.complete(new Image(buffer));
			}, false);

			image.addEventListener("progress", function(event)
			{
				promise.progress(event.loaded, event.total);
			}, false);

			image.addEventListener("error", function(event)
			{
				__revokeBlobURI(uri, options);

				activeRequests--;
				processQueue();

				promise.error(event.detail);
			}, false);

			image.src = uri;
		}
		else
		{
			var request = new XMLHttpRequest();

			request.onload = function(_)
			{
				activeRequests--;
				processQueue();

				var img = new Image();
				img.__fromBytes(Bytes.ofData(request.response), function(img)
				{
					promise.complete(img);
				});
			}

			request.onerror = function(event:ErrorEvent)
			{
				promise.error(event.message);
			}

			request.onprogress = function(event:ProgressEvent)
			{
				if (event.lengthComputable)
				{
					promise.progress(event.loaded, event.total);
				}
			}

			request.open("GET", uri, true);
			request.responseType = XMLHttpRequestResponseType.ARRAYBUFFER;
			request.overrideMimeType('text/plain; charset=x-user-defined');
			request.send(null);
		}
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _loadScriptContent():Dynamic {
        // @asm 0x14109d510  (官方  行 549)
        throw new haxe.Exception("TODO states.loading.LoadingState._loadScriptContent");
    }
    // @ref psych.Snd.loadSound  相似度 0.98（语义参考，非原始实现）
    // @ref psych.Snd.loadSound  相似度 0.98（语义参考，非原始实现）
    public function _loadSound():Dynamic  
		
		if ( released ) {
			//#if(!prod)
			//trace("FMOD not active "+path);
			//#end
			return null;
		}
		
		var mode = FMOD_DEFAULT;
		
		if ( streaming ) 	mode |= FMOD_CREATESTREAM;
		if ( !blocking ) 	mode |= FMOD_NONBLOCKING;
			
		mode |= FmodMode.FMOD_2D;
		
		
		if( DEBUG_TRACK) trace("Snd:loading " + path);
		
		var snd : cpp.RawPointer<faxe.Faxe.FmodSound> = cast  null;
		var sndR :  cpp.RawPointer<cpp.RawPointer<faxe.Faxe.FmodSound>> = cpp.RawPointer.addressOf(snd);
		
		#if switch
		if ( !path.startsWith("rom:"))
			path = "rom://" + path;
		#end
		
		var res : FmodResult = fmodSystem.createSound( 
			Cpp.cstring(path),
			mode,
			Cpp.nullptr(),
			sndR
		);
			
		if ( res != FMOD_OK){
			#if(!prod)
			trace("unable to load " + path + " code:" + res+" msg:"+FaxeRef.fmodResultToString(res));
			#end
			return null;
		}
		
		var n:String = null;
		
		#if debug
		n  = new bm.Path(path).getFilename();
		#end
			
		return new SoundLowLevel(cpp.Pointer.fromRaw(snd),n);
	
    // @ref openfl.NativeVideo.__videoGLLoad  相似度 0.83（语义参考，非原始实现）
    // @ref openfl.NativeVideo.__videoGLLoad  相似度 0.83（语义参考，非原始实现）
    public function _loadVideo():Dynamic {
        // @asm 0x1410a0e80  (官方  行 517)
        throw new haxe.Exception("TODO states.loading.LoadingState._loadVideo");
    }
    // @ref flixel.AssetFrontEnd.parseJson  相似度 0.67（语义参考，非原始实现）
    // @ref flixel.AssetFrontEnd.parseJson  相似度 0.67（语义参考，非原始实现）
    public function _parsePreloadJson():Dynamic {
        // @asm 0x1410a0fd0  (官方  行 341)
        throw new haxe.Exception("TODO states.loading.LoadingState._parsePreloadJson");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _queueAssetByPrefix():Dynamic {
        // @asm 0x1410a11e0  (官方  行 350)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueAssetByPrefix");
    }
    // @ref lime.Future.queue  相似度 0.50（语义参考，非原始实现）
    // @ref lime.Future.queue  相似度 0.50（语义参考，非原始实现）
    public function _queueCharacter():Dynamic {
        // @asm 0x1410a15a0  (官方  行 419)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueCharacter");
    }
    // @ref psych.PsychUIEventHandler.event  相似度 0.54（语义参考，非原始实现）
    // @ref psych.PsychUIEventHandler.event  相似度 0.54（语义参考，非原始实现）
    public function _queueEvent():Dynamic {
        // @asm 0x14109c510  (官方  行 415)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueEvent");
    }
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    public function _queueImage():Dynamic {
        // @asm 0x14109c640  (官方  行 373)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueImage");
    }
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    public function _queueMusic():Dynamic {
        // @asm 0x14109c770  (官方  行 389)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueMusic");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _queueScriptsAndCharts():Dynamic {
        // @asm 0x14109c8e0  (官方  行 472)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueScriptsAndCharts");
    }
    // @ref lime.Future.queue  相似度 0.55（语义参考，非原始实现）
    // @ref lime.Future.queue  相似度 0.55（语义参考，非原始实现）
    public function _queueSong():Dynamic {
        // @asm 0x14109ca20  (官方  行 397)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueSong");
    }
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    public function _queueSound():Dynamic {
        // @asm 0x14109cb90  (官方  行 381)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueSound");
    }
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    // @ref lime.Future.queue  相似度 0.54（语义参考，非原始实现）
    public function _queueVideo():Dynamic {
        // @asm 0x14109cd00  (官方  行 406)
        throw new haxe.Exception("TODO states.loading.LoadingState._queueVideo");
    }
    // @ref psych.NoteSplash.reset  相似度 0.97（语义参考，非原始实现）
    // @ref psych.NoteSplash.reset  相似度 0.97（语义参考，非原始实现）
    public function _reset():Dynamic {
        // @asm 0x1410a3450  (官方  行 329)
        throw new haxe.Exception("TODO states.loading.LoadingState._reset");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _runScriptsAndCharts():Dynamic {
        // @asm 0x1410a3610  (官方  行 618)
        throw new haxe.Exception("TODO states.loading.LoadingState._runScriptsAndCharts");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x14109ac50  (官方  行 34)
        throw new haxe.Exception("TODO states.loading.LoadingState.boot");
    }
    function create()
    	{
    		persistentUpdate = true;
    		barGroup = new FlxSpriteGroup();
    		add(barGroup);

    		var barBack:FlxSprite = new FlxSprite(0, 660).makeGraphic(1, 1, FlxColor.BLACK);
    		barBack.scale.set(FlxG.width - 300, 25);
    		barBack.updateHitbox();
    		barBack.screenCenter(X);
    		barGroup.add(barBack);

    		bar = new FlxSprite(barBack.x + 5, barBack.y + 5).makeGraphic(1, 1, FlxColor.WHITE);
    		bar.scale.set(0, 15);
    		bar.updateHitbox();
    		barGroup.add(bar);
    		barWidth = Std.int(barBack.width - 10);

    		#if HSCRIPT_ALLOWED
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.trim().length > 0)
    		{
    			var scriptPath:String = 'mods/${Mods.currentModDirectory}/data/LoadingScreen.hx'; //mods/My-Mod/data/LoadingScreen.hx
    			if(FileSystem.exists(scriptPath))
    			{
    				try
    				{
    					hscript = new HScript(null, scriptPath);
    					hscript.set('getLoaded', function() return loaded);
    					hscript.set('getLoadMax', function() return loadMax);
    					hscript.set('barBack', barBack);
    					hscript.set('bar', bar);

    					if(hscript.exists('onCreate'))
    					{
    						hscript.call('onCreate');
    						trace('initialized hscript interp successfully: $scriptPath');
    						return this.create();
    					}
    					else
    					{
    						trace('"$scriptPath" contains no \"onCreate" function, stopping script.');
    					}
    				}
    				catch(e:IrisError)
    				{
    					var pos:HScriptInfos = cast {fileName: scriptPath, showLine: false};
    					Iris.error(Printer.errorToString(e, false), pos);
    					var hscript:HScript = cast (Iris.instances.get(scriptPath), HScript);
    				}
    				if(hscript != null) hscript.destroy();
    				hscript = null;
    			}
    		}
    		#end

    		#if PSYCH_WATERMARKS // PSYCH LOADING SCREEN
    		var bg = new FlxSprite().loadGraphic(Paths.image('menuDesat'));
    		bg.antialiasing = ClientPrefs.data.antialiasing;
    		bg.setGraphicSize(Std.int(FlxG.width));
    		bg.color = 0xFFD16FFF;
    		bg.updateHitbox();
    		addBehindBar(bg);

    		loadingText = new FlxText(520, 600, 400, Language.getPhrase('now_loading', 'Now Loading', ['...']), 32);
    		loadingText.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, LEFT, OUTLINE_FAST, FlxColor.BLACK);
    		loadingText.borderSize = 2;
    		addBehindBar(loadingText);

    		logo = new FlxSprite(0, 0).loadGraphic(Paths.image('loading_screen/icon'));
    		logo.antialiasing = ClientPrefs.data.antialiasing;
    		logo.scale.set(0.75, 0.75);
    		logo.updateHitbox();
    		logo.screenCenter();
    		logo.x -= 50;
    		logo.y -= 40;
    		addBehindBar(logo);

    		#else // BASE GAME LOADING SCREEN
    		var bg = new FlxSprite().makeGraphic(1, 1, 0xFFCAFF4D);
    		bg.scale.set(FlxG.width, FlxG.height);
    		bg.updateHitbox();
    		bg.screenCenter();
    		addBehindBar(bg);

    		funkay = new FlxSprite(0, 0).loadGraphic(Paths.image('funkay'));
    		funkay.antialiasing = ClientPrefs.data.antialiasing;
    		funkay.setGraphicSize(0, FlxG.height);
    		funkay.updateHitbox();
    		addBehindBar(funkay);
    		#end
    		this.create();

    		if (stateChangeDelay <= 0 && checkLoaded())
    		{
    			dontUpdate = true;
    			onLoad();
    		}
    	}
    static function getNextState(target:FlxState, stopMusic = false, intrusive:Bool = true):FlxState
    	{
    		#if !SHOW_LOADING_SCREEN
    		intrusive = false;
    		#end

    		LoadingState.isIntrusive = intrusive;
    		_startPool();
    		loadNextDirectory();

    		if(intrusive)
    			return new LoadingState(target, stopMusic);

    		if (stopMusic && FlxG.sound.music != null)
    			FlxG.sound.music.stop();

    		while(true)
    		{
    			if(checkLoaded())
    			{
    				_loaded();
    				break;
    			}
    			else Sys.sleep(0.001);
    		}
    		return target;
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function isLuaBytecode():Dynamic {
        // @asm 0x1410a7850  (官方  行 572)
        throw new haxe.Exception("TODO states.loading.LoadingState.isLuaBytecode");
    }
    inline static public function loadAndSwitchState(target:FlxState, stopMusic = false, intrusive:Bool = true)
    		MusicBeatState.switchState(getNextState(target, stopMusic, intrusive));

    	var target:FlxState = null;
    	var stopMusic:Bool = false;
    	var dontUpdate:Bool = false;

    	var barGroup:FlxSpriteGroup;
    	var bar:FlxSprite;
    	var barWidth:Int = 0;
    	var intendedPercent:Float = 0;
    	var curPercent:Float = 0;
    	var stateChangeDelay:Float = 0;

    	#if PSYCH_WATERMARKS
    	var logo:FlxSprite;
    	var pessy:FlxSprite;
    	var loadingText:FlxText;

    	var timePassed:Float;
    	var shakeFl:Float;
    	var shakeMult:Float = 0;

    	var isSpinning:Bool = false;
    	var spawnedPessy:Bool = false;
    	var pressedTimes:Int = 0;
    	#else
    	var funkay:FlxSprite;
    	#end

    	#if HSCRIPT_ALLOWED
    	var hscript:HScript;
    	#end
    	function create()
    	{
    		persistentUpdate = true;
    		barGroup = new FlxSpriteGroup();
    		add(barGroup);

    		var barBack:FlxSprite = new FlxSprite(0, 660).makeGraphic(1, 1, FlxColor.BLACK);
    		barBack.scale.set(FlxG.width - 300, 25);
    		barBack.updateHitbox();
    		barBack.screenCenter(X);
    		barGroup.add(barBack);

    		bar = new FlxSprite(barBack.x + 5, barBack.y + 5).makeGraphic(1, 1, FlxColor.WHITE);
    		bar.scale.set(0, 15);
    		bar.updateHitbox();
    		barGroup.add(bar);
    		barWidth = Std.int(barBack.width - 10);

    		#if HSCRIPT_ALLOWED
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.trim().length > 0)
    		{
    			var scriptPath:String = 'mods/${Mods.currentModDirectory}/data/LoadingScreen.hx'; //mods/My-Mod/data/LoadingScreen.hx
    			if(FileSystem.exists(scriptPath))
    			{
    				try
    				{
    					hscript = new HScript(null, scriptPath);
    					hscript.set('getLoaded', function() return loaded);
    					hscript.set('getLoadMax', function() return loadMax);
    					hscript.set('barBack', barBack);
    					hscript.set('bar', bar);

    					if(hscript.exists('onCreate'))
    					{
    						hscript.call('onCreate');
    						trace('initialized hscript interp successfully: $scriptPath');
    						return this.create();
    					}
    					else
    					{
    						trace('"$scriptPath" contains no \"onCreate" function, stopping script.');
    					}
    				}
    				catch(e:IrisError)
    				{
    					var pos:HScriptInfos = cast {fileName: scriptPath, showLine: false};
    					Iris.error(Printer.errorToString(e, false), pos);
    					var hscript:HScript = cast (Iris.instances.get(scriptPath), HScript);
    				}
    				if(hscript != null) hscript.destroy();
    				hscript = null;
    			}
    		}
    		#end

    		#if PSYCH_WATERMARKS // PSYCH LOADING SCREEN
    		var bg = new FlxSprite().loadGraphic(Paths.image('menuDesat'));
    		bg.antialiasing = ClientPrefs.data.antialiasing;
    		bg.setGraphicSize(Std.int(FlxG.width));
    		bg.color = 0xFFD16FFF;
    		bg.updateHitbox();
    		addBehindBar(bg);

    		loadingText = new FlxText(520, 600, 400, Language.getPhrase('now_loading', 'Now Loading', ['...']), 32);
    		loadingText.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, LEFT, OUTLINE_FAST, FlxColor.BLACK);
    		loadingText.borderSize = 2;
    		addBehindBar(loadingText);

    		logo = new FlxSprite(0, 0).loadGraphic(Paths.image('loading_screen/icon'));
    		logo.antialiasing = ClientPrefs.data.antialiasing;
    		logo.scale.set(0.75, 0.75);
    		logo.updateHitbox();
    		logo.screenCenter();
    		logo.x -= 50;
    		logo.y -= 40;
    		addBehindBar(logo);

    		#else // BASE GAME LOADING SCREEN
    		var bg = new FlxSprite().makeGraphic(1, 1, 0xFFCAFF4D);
    		bg.scale.set(FlxG.width, FlxG.height);
    		bg.updateHitbox();
    		bg.screenCenter();
    		addBehindBar(bg);

    		funkay = new FlxSprite(0, 0).loadGraphic(Paths.image('funkay'));
    		funkay.antialiasing = ClientPrefs.data.antialiasing;
    		funkay.setGraphicSize(0, FlxG.height);
    		funkay.updateHitbox();
    		addBehindBar(funkay);
    		#end
    		this.create();

    		if (stateChangeDelay <= 0 && checkLoaded())
    		{
    			dontUpdate = true;
    			onLoad();
    		}
    	}
    // @ref psych.ChartingState.loadFileList  相似度 0.72（语义参考，非原始实现）
    // @ref psych.ChartingState.loadFileList  相似度 0.72（语义参考，非原始实现）
    public function loadCoolListFile():Dynamic {
        // @asm 0x14109ce30  (官方  行 812)
        throw new haxe.Exception("TODO states.loading.LoadingState.loadCoolListFile");
    }
    public static function loadNextDirectory()
    	{
    		var directory:String = 'shared';
    		var weekDir:String = StageData.forceNextDirectory;
    		StageData.forceNextDirectory = null;

    		if (weekDir != null && weekDir.length > 0 && weekDir != '') directory = weekDir;

    		Paths.setCurrentLevel(directory);
    		trace('Setting asset folder to ' + directory);
    	}
    // @ref psych.ChartingState.loadFileList  相似度 0.55（语义参考，非原始实现）
    // @ref psych.ChartingState.loadFileList  相似度 0.55（语义参考，非原始实现）
    public function loadPreloadList():Dynamic {
        // @asm 0x1410a80e0  (官方  行 783)
        throw new haxe.Exception("TODO states.loading.LoadingState.loadPreloadList");
    }
    function new(target:FlxState, stopMusic:Bool)
    	{
    		this.target = target;
    		this.stopMusic = stopMusic;

    		super();
    	}
    function onLoad()
    	{
    		_loaded();

    		if (stopMusic && FlxG.sound.music != null)
    			FlxG.sound.music.stop();

    		FlxG.camera.visible = false;
    		MusicBeatState.switchState(target);
    		transitioning = true;
    		finishedLoading = true;
    	}
    // @ref psych.PlayState.openChartEditor  相似度 0.57（语义参考，非原始实现）
    // @ref psych.PlayState.openChartEditor  相似度 0.57（语义参考，非原始实现）
    public function prepareToChartEditor():Dynamic {
        // @asm 0x1410a8780  (官方  行 208)
        throw new haxe.Exception("TODO states.loading.LoadingState.prepareToChartEditor");
    }
    public static function prepareToSong()
    	{
    		if(PlayState.SONG == null)
    		{
    			imagesToPrepare = [];
    			soundsToPrepare = [];
    			musicToPrepare = [];
    			songsToPrepare = [];
    			loaded = 0;
    			loadMax = 0;
    			initialThreadCompleted = true;
    			isIntrusive = false;
    			return;
    		}

    		_startPool();
    		imagesToPrepare = [];
    		soundsToPrepare = [];
    		musicToPrepare = [];
    		songsToPrepare = [];

    		initialThreadCompleted = false;
    		var threadsCompleted:Int = 0;
    		var threadsMax:Int = 0;
    		function completedThread()
    		{
    			threadsCompleted++;
    			if(threadsCompleted == threadsMax)
    			{
    				clearInvalids();
    				startThreads();
    				initialThreadCompleted = true;
    			}
    		}

    		var song:SwagSong = PlayState.SONG;
    		var folder:String = Paths.formatToSongPath(Song.loadedSongName);
    		new Future<Bool>(() -> {
    			// LOAD NOTE IMAGE
    			var noteSkin:String = Note.defaultNoteSkin;
    			if(PlayState.SONG.arrowSkin != null && PlayState.SONG.arrowSkin.length > 1) noteSkin = PlayState.SONG.arrowSkin;

    			var customSkin:String = noteSkin + Note.getNoteSkinPostfix();
    			if(Paths.fileExists('images/$customSkin.png', IMAGE)) noteSkin = customSkin;
    			imagesToPrepare.push(noteSkin);
    			//

    			// LOAD NOTE SPLASH IMAGE
    			var noteSplash:String = NoteSplash.defaultNoteSplash;
    			if(PlayState.SONG.splashSkin != null && PlayState.SONG.splashSkin.length > 0) noteSplash = PlayState.SONG.splashSkin;
    			else noteSplash += NoteSplash.getSplashSkinPostfix();
    			imagesToPrepare.push(noteSplash);

    			try
    			{
    				var path:String = Paths.json('$folder/preload');
    				var json:Dynamic = null;

    				#if MODS_ALLOWED
    				var moddyFile:String = Paths.modsJson('$folder/preload');
    				if (FileSystem.exists(moddyFile)) json = Json.parse(File.getContent(moddyFile));
    				else json = Json.parse(File.getContent(path));
    				#else
    				json = Json.parse(Assets.getText(path));
    				#end

    				if(json != null)
    				{
    					var imgs:Array<String> = [];
    					var snds:Array<String> = [];
    					var mscs:Array<String> = [];
    					for (asset in Reflect.fields(json))
    					{
    						var filters:Int = Reflect.field(json, asset);
    						var asset:String = asset.trim();

    						if(filters < 0 || StageData.validateVisibility(filters))
    						{
    							if(asset.startsWith('images/'))
    								imgs.push(asset.substr('images/'.length));
    							else if(asset.startsWith('sounds/'))
    								snds.push(asset.substr('sounds/'.length));
    							else if(asset.startsWith('music/'))
    								mscs.push(asset.substr('music/'.length));
    						}
    					}
    					prepare(imgs, snds, mscs);
    				}
    			}
    			catch(e:Dynamic) {}
    			return true;
    		}, isIntrusive)
    		.then((_) -> new Future<Bool>(() -> {
    			if (song.stage == null || song.stage.length < 1)
    				song.stage = StageData.vanillaSongStage(folder);

    			var stageData:StageFile = StageData.getStageFile(song.stage);
    			if (stageData != null)
    			{
    				var imgs:Array<String> = [];
    				var snds:Array<String> = [];
    				var mscs:Array<String> = [];
    				if(stageData.preload != null)
    				{
    					for (asset in Reflect.fields(stageData.preload))
    					{
    						var filters:Int = Reflect.field(stageData.preload, asset);
    						var asset:String = asset.trim();

    						if(filters < 0 || StageData.validateVisibility(filters))
    						{
    							if(asset.startsWith('images/'))
    								imgs.push(asset.substr('images/'.length));
    							else if(asset.startsWith('sounds/'))
    								snds.push(asset.substr('sounds/'.length));
    							else if(asset.startsWith('music/'))
    								mscs.push(asset.substr('music/'.length));
    						}
    					}
    				}

    				if (stageData.objects != null)
    				{
    					for (sprite in stageData.objects)
    					{
    						if(sprite.type == 'sprite' || sprite.type == 'animatedSprite')
    							if((sprite.filters < 0 || StageData.validateVisibility(sprite.filters)) && !imgs.contains(sprite.image))
    								imgs.push(sprite.image);
    					}
    				}
    				prepare(imgs, snds, mscs);
    			}

    			songsToPrepare.push('$folder/Inst');

    			var player1:String = song.player1;
    			var player2:String = song.player2;
    			var gfVersion:String = song.gfVersion;
    			var prefixVocals:String = song.needsVoices ? '$folder/Voices' : null;
    			if (gfVersion == null) gfVersion = 'gf';

    			dontPreloadDefaultVoices = false;
    			preloadCharacter(player1, prefixVocals);
    			if (!dontPreloadDefaultVoices && prefixVocals != null)
    			{
    				if(Paths.fileExists('$prefixVocals-Player.${Paths.SOUND_EXT}', SOUND, false, 'songs') && Paths.fileExists('$prefixVocals-Opponent.${Paths.SOUND_EXT}', SOUND, false, 'songs'))
    				{
    					songsToPrepare.push('$prefixVocals-Player');
    					songsToPrepare.push('$prefixVocals-Opponent');
    				}
    				else if(Paths.fileExists('$prefixVocals.${Paths.SOUND_EXT}', SOUND, false, 'songs'))
    					songsToPrepare.push(prefixVocals);
    			}

    			if (player2 != player1)
    			{
    				threadsMax++;
    				threadPool.run(() -> {
    					try { preloadCharacter(player2, prefixVocals); } catch (e:Dynamic) {}
    					completedThread();
    				});
    			}
    			if (!stageData.hide_girlfriend && gfVersion != player2 && gfVersion != player1)
    			{
    				threadsMax++;
    				threadPool.run(() -> {
    					try { preloadCharacter(gfVersion); } catch (e:Dynamic) {}
    					completedThread();
    				});
    			}

    			if(threadsCompleted == threadsMax)
    			{
    				clearInvalids();
    				startThreads();
    				initialThreadCompleted = true;
    			}
    			return true;
    		}, isIntrusive))
    		.onError((err:Dynamic) -> {
    			trace('ERROR! while preparing song: $err');
    		});
    	}
    function update(elapsed:Float)
    	{
    		this.update(elapsed);
    		if (dontUpdate) return;

    		if (!transitioning)
    		{
    			if (!finishedLoading && checkLoaded())
    			{
    				if(stateChangeDelay <= 0)
    				{
    					transitioning = true;
    					onLoad();
    					return;
    				}
    				else stateChangeDelay = Math.max(0, stateChangeDelay - elapsed);
    			}
    			intendedPercent = loaded / loadMax;
    		}

    		if (curPercent != intendedPercent)
    		{
    			if (Math.abs(curPercent - intendedPercent) < 0.001) curPercent = intendedPercent;
    			else curPercent = FlxMath.lerp(intendedPercent, curPercent, Math.exp(-elapsed * 15));

    			bar.scale.x = barWidth * curPercent;
    			bar.updateHitbox();
    		}

    		#if HSCRIPT_ALLOWED
    		if(hscript != null)
    		{
    			if(hscript.exists('onUpdate')) hscript.call('onUpdate', [elapsed]);
    			return;
    		}
    		#end

    		#if PSYCH_WATERMARKS // PSYCH LOADING SCREEN
    		timePassed += elapsed;
    		shakeFl += elapsed * 3000;
    		var dots:String = '';
    		switch(Math.floor(timePassed % 1 * 3))
    		{
    			case 0:
    				dots = '.';
    			case 1:
    				dots = '..';
    			case 2:
    				dots = '...';
    		}
    		loadingText.text = Language.getPhrase('now_loading', 'Now Loading{1}', [dots]);

    		if(!spawnedPessy)
    		{
    			if(!transitioning && controls.ACCEPT)
    			{
    				shakeMult = 1;
    				FlxG.sound.play(Paths.sound('cancelMenu'));
    				pressedTimes++;
    			}
    			shakeMult = Math.max(0, shakeMult - elapsed * 5);
    			logo.offset.x = Math.sin(shakeFl * Math.PI / 180) * shakeMult * 100;

    			if(pressedTimes >= 5)
    			{
    				FlxG.camera.fade(0xAAFFFFFF, 0.5, true);
    				logo.visible = false;
    				spawnedPessy = true;
    				stateChangeDelay = 5;
    				FlxG.sound.play(Paths.sound('secret'));

    				pessy = new FlxSprite(700, 140);
    				pessy.frames = Paths.getSparrowAtlas('loading_screen/pessy');
    				pessy.animation.addByPrefix('run', 'run', 24, true);
    				pessy.animation.addByPrefix('spin', 'spin', 24, true);
    				pessy.antialiasing = ClientPrefs.data.antialiasing;
    				pessy.flipX = (logo.offset.x > 0);
    				pessy.visible = false;

    				new FlxTimer().start(0.01, function(tmr:FlxTimer) {
    					pessy.x = FlxG.width + 200;
    					pessy.velocity.x = -1100;
    					if(pessy.flipX)
    					{
    						pessy.x = -pessy.width - 200;
    						pessy.velocity.x *= -1;
    					}

    					pessy.visible = true;
    					pessy.animation.play('run', true);
    					#if ACHIEVEMENTS_ALLOWED Achievements.unlock('pessy_easter_egg'); #end

    					insert(members.indexOf(loadingText), pessy);
    				});
    			}
    		}
    		else if(!isSpinning && (pessy.flipX && pessy.x > FlxG.width) || (!pessy.flipX && pessy.x < -pessy.width))
    		{
    			isSpinning = true;
    			pessy.animation.play('spin', true);
    			pessy.flipX = false;
    			pessy.x = 500;
    			pessy.y = FlxG.height + 500;
    			pessy.velocity.x = 0;
    			FlxTween.tween(pessy, {y: 10}, 0.65, {ease: FlxEase.quadOut});
    		}
    		#end
    	}
}
