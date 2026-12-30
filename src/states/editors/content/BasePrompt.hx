package states.editors.content;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BasePrompt {

    function create()
    	{
    		cameras = [FlxG.cameras.list[FlxG.cameras.list.length - 1]];
    		bg = new FlxSprite().makeGraphic(1, 1, FlxColor.BLACK);
    		bg.alpha = 0.8;
    		bg.scale.set(_sizeX, _sizeY);
    		bg.updateHitbox();
    		bg.screenCenter();
    		bg.cameras = cameras;
    		add(bg);

    		titleText = new FlxText(0, bg.y + 30, 400, _title, 16);
    		titleText.screenCenter(X);
    		titleText.alignment = CENTER;
    		titleText.cameras = cameras;
    		add(titleText);

    		if(onCreate != null)
    			onCreate(this);
    		this.create();
    	}
    function destroy()
    	{
    		for (member in members) FlxDestroyUtil.destroy(member);
    		this.destroy();
    	}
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
    function update(elapsed:Float)
    	{
    		this.update(elapsed);

    		_blockInput = Math.max(0, _blockInput - elapsed);
    		if(_blockInput <= 0 && FlxG.keys.justPressed.ESCAPE)
    		{
    			close();
    			return;
    		}

    		if(onUpdate != null)
    			onUpdate(this, elapsed);
    	}
}
