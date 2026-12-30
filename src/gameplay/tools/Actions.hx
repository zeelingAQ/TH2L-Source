package gameplay.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Actions {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _restoreRawSongDataForChartEditor():Dynamic {
        // @asm 0x140066330  (官方  行 353)
        throw new haxe.Exception("TODO gameplay.tools.Actions._restoreRawSongDataForChartEditor");
    }
    // @ref psych.PlayState.openChartEditor  相似度 0.61（语义参考，非原始实现）
    // @ref psych.PlayState.openCharacterEditor  相似度 1.00（语义参考，非原始实现）
    public function openCharacterEditor():Dynamic  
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
	
    // @ref psych.PlayState.openCharacterEditor  相似度 0.61（语义参考，非原始实现）
    // @ref psych.PlayState.openChartEditor  相似度 1.00（语义参考，非原始实现）
    public function openChartEditor():Dynamic  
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
	
    // @ref 无相近实现，需按调用点重建
    // @ref psych.PlayState.openPauseMenu  相似度 1.00（语义参考，非原始实现）
    public function openPauseMenu():Dynamic  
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
	
    // @ref psych.PhillyTrain.restart  相似度 0.54（语义参考，非原始实现）
    // @ref psych.PhillyTrain.restart  相似度 0.54（语义参考，非原始实现）
    public function quickRestart():Dynamic {
        // @asm 0x1400661f0  (官方  行 253)
        throw new haxe.Exception("TODO gameplay.tools.Actions.quickRestart");
    }
    // @ref psych.NoteSplash.reset  相似度 0.58（语义参考，非原始实现）
    // @ref psych.PlayState.resetRPC  相似度 1.00（语义参考，非原始实现）
    public function resetRPC():Dynamic  
		#if DISCORD_ALLOWED
		if(!autoUpdateRPC) return;

		if (showTime)
			DiscordClient.changePresence(detailsText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter(), true, songLength - Conductor.songPosition - ClientPrefs.data.noteOffset);
		else
			DiscordClient.changePresence(detailsText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter());
		#end
	
}
