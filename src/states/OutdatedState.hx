package states;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class OutdatedState extends MusicBeatState {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x140c79ba0  (官方  行 5)
        throw new haxe.Exception("TODO states.OutdatedState.boot");
    }
    function create()
    	{
    		var bg = new FlxSprite().loadGraphic(Paths.image('menuDesat'));
    		bg.color = FlxColor.GRAY;
    		bg.antialiasing = ClientPrefs.data.antialiasing;
    		add(bg);
    		bg.screenCenter();

    		errorText = new FlxText(0, 0, FlxG.width - 300, errorMsg, 32);
    		errorText.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		errorText.scrollFactor.set();
    		errorText.borderSize = 2;
    		errorText.screenCenter();
    		add(errorText);
    		this.create();
    	}
    public function new(error:String, accept:Void->Void = null, back:Void->Void = null)
    	{
    		this.errorMsg = error;
    		this.acceptCallback = accept;
    		this.backCallback = back;

    		super();
    	}
    function update(elapsed:Float)
    	{
    		errorSine += 180 * elapsed;
    		errorText.alpha = 1 - Math.sin((Math.PI * errorSine) / 180);

    		if(controls.ACCEPT && acceptCallback != null)
    			acceptCallback();
    		else if(controls.BACK && backCallback != null)
    			backCallback();

    		this.update(elapsed);
    	}
}
