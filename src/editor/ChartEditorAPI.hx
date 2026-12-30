package editor;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ChartEditorAPI {
    // ---- 字段（成员表实证，4 个）----
    public var bpm:Dynamic;
    public var speed:Dynamic;
    public var player1:Dynamic;
    public var player2:Dynamic;

    // @ref psych.ChartingState.onChartLoaded  相似度 0.61（语义参考，非原始实现）
    // @ref psych.ChartingState.onChartLoaded  相似度 0.61（语义参考，非原始实现）
    public function _applyLoadedChart():Dynamic {
        // @asm 0x140df9710  (官方  行 329)
        throw new haxe.Exception("TODO editor.ChartEditorAPI._applyLoadedChart");
    }
    // @ref lime.ApplicationUpdater.onStateClear  相似度 0.59（语义参考，非原始实现）
    // @ref lime.ApplicationUpdater.onStateClear  相似度 0.59（语义参考，非原始实现）
    public function _clearEditorState():Dynamic {
        // @asm 0x140dfa530  (官方  行 318)
        throw new haxe.Exception("TODO editor.ChartEditorAPI._clearEditorState");
    }
    // @ref psych.ChartingState.addNoteTab  相似度 0.71（语义参考，非原始实现）
    // @ref psych.ChartingState.addNoteTab  相似度 0.71（语义参考，非原始实现）
    public function addNote():Dynamic {
        // @asm 0x140dfa820  (官方  行 191)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.addNote");
    }
    // @ref flixel.BitmapLog.clearAt  相似度 0.52（语义参考，非原始实现）
    // @ref flixel.Interaction.clearSelection  相似度 1.00（语义参考，非原始实现）
    public function clearSelection():Dynamic  
		selectedItems.clear();
	
    // @ref flixel.FlxFrame.copyTo  相似度 0.94（语义参考，非原始实现）
    // @ref lime.NativeApplication.copy  相似度 1.00（语义参考，非原始实现）
    public function copy():Dynamic {
        // @asm 0x140dfabe0  (官方  行 241)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.copy");
    }
    // @ref flixel.FlxInputTextManager.onCut  相似度 0.85（语义参考，非原始实现）
    // @ref lime.NativeApplication.cut  相似度 1.00（语义参考，非原始实现）
    public function cut():Dynamic {
        // @asm 0x140dfad60  (官方  行 244)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.cut");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function cycleWaveform():Dynamic {
        // @asm 0x140dfaf20  (官方  行 293)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.cycleWaveform");
    }
    // @ref psych.Snd.delete  相似度 0.53（语义参考，非原始实现）
    // @ref psych.Snd.delete  相似度 0.53（语义参考，非原始实现）
    public function deleteSelected():Dynamic {
        // @asm 0x140dfb1f0  (官方  行 224)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.deleteSelected");
    }
    // @ref flixel.FlxBaseGamepadList.get_ALL  相似度 0.59（语义参考，非原始实现）
    // @ref flixel.FlxBaseGamepadList.get_ALL  相似度 0.59（语义参考，非原始实现）
    public function get_allNotes():Dynamic {
        // @asm 0x140dfbad0  (官方  行 215)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_allNotes");
    }
    public function get_bpm():Dynamic {
        return bpm;
    }
    // @ref psych.BaseStage.get_canPause  相似度 0.56（语义参考，非原始实现）
    // @ref psych.BaseStage.get_canPause  相似度 0.56（语义参考，非原始实现）
    public function get_canRedo():Dynamic {
        // @asm 0x140dfbe20  (官方  行 267)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_canRedo");
    }
    // @ref flixel.FlxGraphic.get_canBeDumped  相似度 0.53（语义参考，非原始实现）
    // @ref flixel.FlxGraphic.get_canBeDumped  相似度 0.53（语义参考，非原始实现）
    public function get_canUndo():Dynamic {
        // @asm 0x140dfbf90  (官方  行 264)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_canUndo");
    }
    // @ref flixel.FlxFrame.get_ty  相似度 0.53（语义参考，非原始实现）
    // @ref flixel.FlxFrame.get_ty  相似度 0.53（语义参考，非原始实现）
    public function get_difficulty():Dynamic {
        // @asm 0x140dfc100  (官方  行 273)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_difficulty");
    }
    // @ref flixel.FlxFrame.get_ty  相似度 0.56（语义参考，非原始实现）
    // @ref flixel.FlxFrame.get_ty  相似度 0.56（语义参考，非原始实现）
    public function get_isDirty():Dynamic {
        // @asm 0x140dfc2c0  (官方  行 282)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_isDirty");
    }
    // @ref psych.MusicPlayer.get_playing  相似度 0.95（语义参考，非原始实现）
    // @ref openfl.NativeVideo.get_isPlaying  相似度 1.00（语义参考，非原始实现）
    public function get_isPlaying():Dynamic  
		return __isPlaying.load();
	
    // @ref flixel.FlxGraphic.get_isLoaded  相似度 0.72（语义参考，非原始实现）
    // @ref flixel.FlxGraphic.get_isLoaded  相似度 0.72（语义参考，非原始实现）
    public function get_isSongLoaded():Dynamic {
        // @asm 0x140dfc540  (官方  行 149)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_isSongLoaded");
    }
    // @ref flixel.FlxGraphic.get__useCount  相似度 0.58（语义参考，非原始实现）
    // @ref flixel.FlxGraphic.get__useCount  相似度 0.58（语义参考，非原始实现）
    public function get_noteCount():Dynamic {
        // @asm 0x140dfc680  (官方  行 212)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_noteCount");
    }
    // @ref lime.HTML5AudioContext.getPlaybackRate  相似度 0.97（语义参考，非原始实现）
    // @ref lime.HTML5AudioContext.getPlaybackRate  相似度 0.97（语义参考，非原始实现）
    public function get_playbackRate():Dynamic {
        // @asm 0x140dfc800  (官方  行 158)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_playbackRate");
    }
    public function get_player1():Dynamic {
        return player1;
    }
    public function get_player2():Dynamic {
        return player2;
    }
    // @ref lime.Matrix4.get_position  相似度 0.98（语义参考，非原始实现）
    // @ref lime.Matrix4.get_position  相似度 0.98（语义参考，非原始实现）
    public function get_positionMs():Dynamic  
		return new Vector4(this[12], this[13], this[14]);
	
    // @ref flixel.ScrollSprite.get_scrollY  相似度 0.71（语义参考，非原始实现）
    // @ref flixel.ScrollSprite.get_scrollY  相似度 0.71（语义参考，非原始实现）
    public function get_scrollStep():Dynamic {
        // @asm 0x140dfce20  (官方  行 188)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_scrollStep");
    }
    // @ref openfl.LabelButton.get_selected  相似度 0.71（语义参考，非原始实现）
    // @ref openfl.LabelButton.get_selected  相似度 0.71（语义参考，非原始实现）
    public function get_selectedCount():Dynamic {
        // @asm 0x140dfcf70  (官方  行 238)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_selectedCount");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function get_snapDivision():Dynamic {
        // @asm 0x140dfd0e0  (官方  行 173)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_snapDivision");
    }
    // @ref lime.FlashAudioSource.getLength  相似度 0.68（语义参考，非原始实现）
    // @ref lime.FlashAudioSource.getLength  相似度 0.68（语义参考，非原始实现）
    public function get_songLengthMs():Dynamic {
        // @asm 0x140dfd220  (官方  行 152)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_songLengthMs");
    }
    // @ref flixel.FlxAnimationController.get_name  相似度 0.71（语义参考，非原始实现）
    // @ref psych.BaseStage.get_songName  相似度 1.00（语义参考，非原始实现）
    public function get_songName():Dynamic  
		game.inCutscene = value;
		return value;
	
    public function get_speed():Dynamic {
        return speed;
    }
    // @ref openfl.DisplayObject.get_z  相似度 0.58（语义参考，非原始实现）
    // @ref openfl.DisplayObject.get_z  相似度 0.58（语义参考，非原始实现）
    public function get_zoom():Dynamic {
        // @asm 0x140dfd730  (官方  行 167)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_zoom");
    }
    // @ref lime.AssetLibrary.loadAudioBuffer  相似度 0.69（语义参考，非原始实现）
    // @ref lime.AssetLibrary.loadAudioBuffer  相似度 0.69（语义参考，非原始实现）
    public function loadAudio():Dynamic {
        // @asm 0x140dfd880  (官方  行 110)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.loadAudio");
    }
    // @ref psych.Achievements.load  相似度 0.53（语义参考，非原始实现）
    // @ref psych.ChartingState.loadChart  相似度 1.00（语义参考，非原始实现）
    public function loadChart():Dynamic  
		PlayState.SONG = song;
		StageData.loadDirectory(PlayState.SONG);
		Conductor.bpm = PlayState.SONG.bpm;
	
    // @ref lime.Image.loadFromFile  相似度 0.77（语义参考，非原始实现）
    // @ref lime.Image.loadFromFile  相似度 0.77（语义参考，非原始实现）
    public function loadChartFromFile():Dynamic {
        // @asm 0x140dfded0  (官方  行 70)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.loadChartFromFile");
    }
    public function new() {
        // @asm 0x140df9220  (官方  行 42)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.new");
    }
    // @ref psych.ChartingState.openNewChart  相似度 0.71（语义参考，非原始实现）
    // @ref psych.ChartingState.openNewChart  相似度 0.71（语义参考，非原始实现）
    public function newChart():Dynamic {
        // @asm 0x140dfe370  (官方  行 104)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.newChart");
    }
    // @ref flixel.FlxInputTextManager.onPaste  相似度 0.90（语义参考，非原始实现）
    // @ref lime.NativeApplication.paste  相似度 1.00（语义参考，非原始实现）
    public function paste():Dynamic {
        // @asm 0x140dfe4c0  (官方  行 247)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.paste");
    }
    // @ref flixel.VCR.onPause  相似度 0.90（语义参考，非原始实现）
    // @ref psych.VideoSprite.pause  相似度 1.00（语义参考，非原始实现）
    public function pause():Dynamic {
        // @asm 0x140dfe660  (官方  行 116)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.pause");
    }
    // @ref openfl.Timeline.__play  相似度 0.94（语义参考，非原始实现）
    // @ref psych.VideoSprite.play  相似度 1.00（语义参考，非原始实现）
    public function play():Dynamic {
        // @asm 0x140dfe7a0  (官方  行 113)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.play");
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
	
    // @ref flixel.FlxPath.removeAt  相似度 0.58（语义参考，非原始实现）
    // @ref flixel.FlxPath.removeAt  相似度 0.58（语义参考，非原始实现）
    public function removeNote():Dynamic {
        // @asm 0x140dfeab0  (官方  行 202)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.removeNote");
    }
    // @ref psych.Achievements.save  相似度 0.53（语义参考，非原始实现）
    // @ref psych.ChartingState.saveChart  相似度 1.00（语义参考，非原始实现）
    public function saveChart():Dynamic  
		updateChartData();
		var chartData:String = PsychJsonPrinter.print(PlayState.SONG, ['sectionNotes', 'events']);
		if(canQuickSave && Song.chartPath != null)
		{
			File.saveContent(Song.chartPath, chartData);
			showOutput('Chart saved successfully to: ${Song.chartPath}');
		}
		else
		{
			var chartName:String = Paths.formatToSongPath(PlayState.SONG.song) + '.json';
			if(Song.chartPath != null) chartName = Song.chartPath.substr(Song.chartPath.lastIndexOf('/')).trim();
			fileDialog.save(chartName, chartData,
				function()
				{
					var newPath:String = fileDialog.path;
					Song.chartPath = newPath.replace('\\', '/');
					reloadNotesDropdowns();
					showOutput('Chart saved successfully to: $newPath');

				}, null, function() showOutput('Error on saving chart!', true));
		}
	
    // @ref psych.ChartingState.saveChart  相似度 0.97（语义参考，非原始实现）
    // @ref psych.ChartingState.saveChart  相似度 0.97（语义参考，非原始实现）
    public function saveChartAs():Dynamic {
        // @asm 0x140dff010  (官方  行 98)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.saveChartAs");
    }
    // @ref lime.ImageCanvasUtil.scroll  相似度 0.55（语义参考，非原始实现）
    // @ref lime.ImageCanvasUtil.scroll  相似度 0.55（语义参考，非原始实现）
    public function scrollToStep():Dynamic {
        // @asm 0x140dff2c0  (官方  行 176)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.scrollToStep");
    }
    // @ref flixel.FlxEase.smoothStepIn  相似度 0.59（语义参考，非原始实现）
    // @ref flixel.FlxEase.smoothStepIn  相似度 0.59（语义参考，非原始实现）
    public function scrollToStepSmooth():Dynamic {
        // @asm 0x140dff450  (官方  行 182)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.scrollToStepSmooth");
    }
    // @ref lime.ImageCanvasUtil.scroll  相似度 0.55（语义参考，非原始实现）
    // @ref lime.ImageCanvasUtil.scroll  相似度 0.55（语义参考，非原始实现）
    public function scrollToTime():Dynamic {
        // @asm 0x140dff5a0  (官方  行 185)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.scrollToTime");
    }
    // @ref lime.FileInput.seek  相似度 0.94（语义参考，非原始实现）
    // @ref lime.FileInput.seek  相似度 0.94（语义参考，非原始实现）
    public function seekMs():Dynamic {
        // @asm 0x140dff710  (官方  行 125)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.seekMs");
    }
    // @ref flixel.FlxGame.step  相似度 0.55（语义参考，非原始实现）
    // @ref flixel.FlxGame.step  相似度 0.55（语义参考，非原始实现）
    public function seekStep():Dynamic {
        // @asm 0x140dff860  (官方  行 128)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.seekStep");
    }
    // @ref flixel.FlxInputTextManager.onSelectAll  相似度 0.94（语义参考，非原始实现）
    // @ref lime.NativeApplication.selectAll  相似度 1.00（语义参考，非原始实现）
    public function selectAll():Dynamic {
        // @asm 0x140dffa00  (官方  行 218)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.selectAll");
    }
    // @ref flixel.FlxSoundGroup.set_muted  相似度 0.95（语义参考，非原始实现）
    // @ref lime.HTML5AudioContext.setMuted  相似度 1.00（语义参考，非原始实现）
    public function setMuted():Dynamic  
		#if (js && html5)
		if (buffer.__srcAudio != null)
		{
			buffer.__srcAudio.muted = value;
		}
		#end
	
    // @ref psych.MusicPlayer.set_playbackRate  相似度 0.97（语义参考，非原始实现）
    // @ref psych.MusicPlayer.setPlaybackRate  相似度 1.00（语义参考，非原始实现）
    public function setPlaybackRate():Dynamic  
		FlxG.sound.music.pitch = playbackRate;
		if (FreeplayState.vocals != null)
			FreeplayState.vocals.pitch = playbackRate;
		if (FreeplayState.opponentVocals != null)
			FreeplayState.opponentVocals.pitch = playbackRate;
	
    // @ref openfl.Slider.set_snapInterval  相似度 0.49（语义参考，非原始实现）
    // @ref openfl.Slider.set_snapInterval  相似度 0.49（语义参考，非原始实现）
    public function setSnapDivision():Dynamic {
        // @asm 0x140dffdf0  (官方  行 170)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setSnapDivision");
    }
    // @ref psych.Snd.set_volume  相似度 0.95（语义参考，非原始实现）
    // @ref psych.Snd.setVolume  相似度 1.00（语义参考，非原始实现）
    public function setVolume():Dynamic  
		throw "me";
	
    // @ref openfl.MovieClip.set_trackAsMenu  相似度 0.49（语义参考，非原始实现）
    // @ref openfl.MovieClip.set_trackAsMenu  相似度 0.49（语义参考，非原始实现）
    public function setWaveformTrack():Dynamic {
        // @asm 0x140e000a0  (官方  行 307)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setWaveformTrack");
    }
    // @ref flixel.FlxCamera.set_zoom  相似度 0.94（语义参考，非原始实现）
    // @ref flixel.FlxCamera.set_zoom  相似度 0.94（语义参考，非原始实现）
    public function setZoom():Dynamic {
        // @asm 0x140e002a0  (官方  行 161)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setZoom");
    }
    // @ref flixel.FlxCamera.stopFX  相似度 0.94（语义参考，非原始实现）
    // @ref psych.FunkinLua.stop  相似度 1.00（语义参考，非原始实现）
    public function stop():Dynamic  
		closed = true;

		if(lua == null) {
			return;
		}
		Lua.close(lua);
		lua = null;
		#if HSCRIPT_ALLOWED
		if(hscript != null)
		{
			hscript.destroy();
			hscript = null;
		}
		#end
	
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function toggleHitsounds():Dynamic {
        // @asm 0x140e00740  (官方  行 137)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.toggleHitsounds");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function toggleMetronome():Dynamic {
        // @asm 0x140e008b0  (官方  行 134)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.toggleMetronome");
    }
    // @ref flixel.FlxKeyboard.playback  相似度 0.54（语义参考，非原始实现）
    // @ref flixel.FlxKeyboard.playback  相似度 0.54（语义参考，非原始实现）
    public function togglePlayback():Dynamic {
        // @asm 0x140e00a20  (官方  行 122)
        throw new haxe.Exception("TODO editor.ChartEditorAPI.togglePlayback");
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
	
}
