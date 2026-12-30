package states;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ZLoaderState extends MusicBeatState {

    // @ref psych.SndTV.create_  相似度 0.98（语义参考，非原始实现）
    // @ref psych.BaseStage.create  相似度 1.00（语义参考，非原始实现）
    public function create():Dynamic {
        // @asm 0x1414ce2e0  (官方  行 35)
        throw new haxe.Exception("TODO states.ZLoaderState.create");
    }
    // @ref psych.Achievements.load  相似度 0.55（语义参考，非原始实现）
    // @ref psych.Snd.loadSong  相似度 1.00（语义参考，非原始实现）
    public function loadSong():Dynamic  
		var s : Sound = loadSound(path, true, true);
		if ( s == null) return null;
		return new Snd( s,  s.name);
	
    public function new() {
        // @asm 0x1414cdd20  (官方  行 14)
        throw new haxe.Exception("TODO states.ZLoaderState.new");
    }
    // @ref openfl.NetStream.video_onLoadStart  相似度 0.56（语义参考，非原始实现）
    // @ref psych.PlayState.startVideo  相似度 1.00（语义参考，非原始实现）
    public function startVideo():Dynamic  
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
