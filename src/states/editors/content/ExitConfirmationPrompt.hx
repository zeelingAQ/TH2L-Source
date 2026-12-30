package states.editors.content;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ExitConfirmationPrompt {

    public function new(?finishCallback:Void->Void)
    	{
    		super('There\'s unsaved progress,\nare you sure you want to exit?', function()
    		{
    			FlxG.mouse.visible = false;
    			MusicBeatState.switchState(new states.editors.MasterEditorMenu());
    			FlxG.sound.playMusic(Paths.music('freakyMenu'));
    			if(finishCallback != null) finishCallback();
    		}, 'Exit');
    	}
}
