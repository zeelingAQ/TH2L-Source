package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUIDropDownItem extends FlxTypedSpriteGroup {

    public function new(x:Float, y:Float, list:Array<String>, callback:Int->String->Void, ?width:Float = 100)
    	{
    		super(x, y);
    		if(list == null) list = [];

    		_itemWidth = width - 2;
    		setGraphicSize(width, 20);
    		updateHitbox();
    		textObj.y += 2;

    		button = new FlxSprite(behindText.width + 1, 0).loadGraphic(Paths.image('psych-ui/dropdown_button', 'embed'), true, 20, 20);
    		button.animation.add('normal', [0], false);
    		button.animation.add('pressed', [1], false);
    		button.animation.play('normal', true);
    		add(button);

    		onSelect = callback;

    		onChange = function(old:String, cur:String)
    		{
    			if(old != cur)
    			{
    				_curFilter = this.list.filter(function(str:String) return str.startsWith(cur));
    				showDropDown(true, 0, _curFilter);
    			}
    		}
    		unfocus = function()
    		{
    			showDropDownClickFix();
    			showDropDown(false);
    		}

    		for (option in list)
    			addOption(option);

    		selectedIndex = 0;
    		showDropDown(false);
    	}
    function set_label(v:String)
    	{
    		label = v;
    		text.text = v;
    		bg.scale.y = text.height + 6;
    		bg.updateHitbox();
    		return v;
    	}
    function update(elapsed:Float)
    	{
    		var lastFocus = PsychUIInputText.focusOn;
    		this.update(elapsed);
    		if(FlxG.mouse.justPressed)
    		{
    			if(FlxG.mouse.overlaps(button, camera))
    			{
    				button.animation.play('pressed', true);
    				if(lastFocus != this)
    					PsychUIInputText.focusOn = this;
    				else if(PsychUIInputText.focusOn == this)
    					PsychUIInputText.focusOn = null;
    			}
    		}
    		else if(FlxG.mouse.released && button.animation.curAnim != null && button.animation.curAnim.name != 'normal') button.animation.play('normal', true);

    		if(lastFocus != PsychUIInputText.focusOn)
    		{
    			showDropDown(PsychUIInputText.focusOn == this);
    		}
    		else if(PsychUIInputText.focusOn == this)
    		{
    			var wheel:Int = FlxG.mouse.wheel;
    			if(FlxG.keys.justPressed.UP) wheel++;
    			if(FlxG.keys.justPressed.DOWN) wheel--;
    			if(wheel != 0) showDropDown(true, curScroll - wheel, _curFilter);
    		}
    	}
}
