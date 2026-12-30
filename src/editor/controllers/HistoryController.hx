package editor.controllers;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HistoryController {
    // ---- 字段（成员表实证，2 个）----
    public var canUndo:Dynamic;
    public var canRedo:Dynamic;

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _addWithSustain():Dynamic {
        // @asm 0x1413980d0  (官方  行 126)
        throw new haxe.Exception("TODO editor.controllers.HistoryController._addWithSustain");
    }
    // @ref psych.SndTV.apply  相似度 0.97（语义参考，非原始实现）
    // @ref psych.SndTV.apply  相似度 0.97（语义参考，非原始实现）
    public function _apply():Dynamic {
        // @asm 0x1413982c0  (官方  行 66)
        throw new haxe.Exception("TODO editor.controllers.HistoryController._apply");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x141397ab0  (官方  行 22)
        throw new haxe.Exception("TODO editor.controllers.HistoryController.boot");
    }
    // @ref flixel.BitmapLog.clearAt  相似度 0.95（语义参考，非原始实现）
    // @ref psych.SndTV.clear  相似度 1.00（语义参考，非原始实现）
    public function clear():Dynamic  
		n 			= 0.0;
		ln			= 0.0;
		speed 		= 0.0;
		plays		= 0;
		from		= 0.0;
		to			= 0.0;
		parent = null;
		onEnd = null;
		onUpdate = null;
		isDebug		= false;
		uid = GUID++;
	
    public function get_canRedo():Dynamic {
        return canRedo;
    }
    public function get_canUndo():Dynamic {
        return canUndo;
    }
    public function new() {
        // @asm 0x141397bb0  (官方  行 20)
        throw new haxe.Exception("TODO editor.controllers.HistoryController.new");
    }
    // @ref flixel.FlxFramesCollection.pushFrame  相似度 0.53（语义参考，非原始实现）
    // @ref psych.CutsceneHandler.push  相似度 1.00（语义参考，非原始实现）
    public function push():Dynamic  
		objects.push(spr);
	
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
