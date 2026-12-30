package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUIRadioItem extends FlxTypedSpriteGroup {

    function boxGraphic()
    	{
    		var box:Dynamic = null;
    		box.loadGraphic(Paths.image('psych-ui/radio', 'embed'), true, 16, 16);
    		box.animation.add('false', [0]);
    		box.animation.add('true', [1]);
    		box.animation.play('false');
    	}
    public function new(x:Float, y:Float, labels:Array<String>, space:Float = 25, maxItems:Int = 0, ?isHorizontal:Bool = false, ?textWidth:Int = 100)
    	{
    		super(x, y);

    		_hitbox = new FlxObject();

    		arrowUp = new FlxSprite().loadGraphic(Paths.image('psych-ui/arrow_up', 'embed'), true, 24, 18);
    		arrowUp.animation.add('normal', [0]);
    		arrowUp.animation.add('press', [1]);
    		arrowUp.animation.play('normal');
    		arrowUp.visible = false;
    		arrowDown = new FlxSprite().loadGraphic(Paths.image('psych-ui/arrow_down', 'embed'), true, 24, 18);
    		arrowDown.animation.add('normal', [0]);
    		arrowDown.animation.add('press', [1]);
    		arrowDown.animation.play('normal');
    		arrowDown.visible = false;

    		this.space = space;
    		this.textWidth = textWidth;
    		@:bypassAccessor if(labels != null) this.labels = labels;
    		@:bypassAccessor this.stackHorizontal = isHorizontal;
    		this.maxItems = maxItems;
    	}
}
