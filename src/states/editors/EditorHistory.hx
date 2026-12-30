package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EditorHistory {

    // @ref flixel.FlxPathfinder.canGo  相似度 0.55（语义参考，非原始实现）
    // @ref flixel.FlxPathfinder.canGo  相似度 0.55（语义参考，非原始实现）
    public function canRedo():Dynamic {
        // @asm 0x1414fb050  (官方  行 4374)
        throw new haxe.Exception("TODO states.editors.EditorHistory.canRedo");
    }
    // @ref flixel.FlxPathfinder.canGo  相似度 0.55（语义参考，非原始实现）
    // @ref flixel.FlxPathfinder.canGo  相似度 0.55（语义参考，非原始实现）
    public function canUndo():Dynamic {
        // @asm 0x1414fb190  (官方  行 4373)
        throw new haxe.Exception("TODO states.editors.EditorHistory.canUndo");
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
	
    public function new() {
        // @asm 0x140520fa0  (官方  行 4344)
        throw new haxe.Exception("TODO states.editors.EditorHistory.new");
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
