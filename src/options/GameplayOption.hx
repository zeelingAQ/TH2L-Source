package options;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GameplayOption {

    public function change()
    	{
    		//nothing lol
    		if(onChange != null)
    			onChange();
    	}
    public function getValue():Dynamic
    		return ClientPrefs.data.gameplaySettings.get(variable);

    	public function setValue(value:Dynamic)
    		ClientPrefs.data.gameplaySettings.set(variable, value);

    	public function setChild(child:Alphabet)
    		this.child = child;

    	var _name:String = null;
    	var _text:String = null;
    	private function get_text()
    		return _text;

    	private function set_text(newValue:String = '')
    	{
    		if(child != null)
    		{
    			_text = newValue;
    			child.text = Language.getPhrase('setting_$_name-$_text', _text);
    			return _text;
    		}
    		return null;
    	}
    private function get_text()
    		return _text;

    	private function set_text(newValue:String = '')
    	{
    		if(child != null)
    		{
    			_text = newValue;
    			child.text = Language.getPhrase('setting_$_name-$_text', _text);
    			return _text;
    		}
    		return null;
    	}
    public function new()
    	{
    		super();

    		var bg:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    		bg.alpha = 0.6;
    		add(bg);

    		// avoids lagspikes while scrolling through menus!
    		grpOptions = new FlxTypedGroup<Alphabet>();
    		add(grpOptions);

    		grpTexts = new FlxTypedGroup<AttachedText>();
    		add(grpTexts);

    		checkboxGroup = new FlxTypedGroup<CheckboxThingie>();
    		add(checkboxGroup);

    		getOptions();

    		for (i in 0...optionsArray.length)
    		{
    			var optionText:Alphabet = new Alphabet(150, 360, optionsArray[i].name, true);
    			optionText.isMenuItem = true;
    			optionText.setScale(0.8);
    			optionText.targetY = i;
    			grpOptions.add(optionText);

    			if(optionsArray[i].type == BOOL)
    			{
    				optionText.x += 60;
    				optionText.startPosition.x += 60;
    				optionText.snapToPosition();
    				var checkbox:CheckboxThingie = new CheckboxThingie(optionText.x - 105, optionText.y, optionsArray[i].getValue() == true);
    				checkbox.sprTracker = optionText;
    				checkbox.offsetX -= 20;
    				checkbox.offsetY = -52;
    				checkbox.ID = i;
    				checkboxGroup.add(checkbox);
    			}
    			else
    			{
    				optionText.snapToPosition();
    				var valueText:AttachedText = new AttachedText(Std.string(optionsArray[i].getValue()), optionText.width + 40, 0, true, 0.8);
    				valueText.sprTracker = optionText;
    				valueText.copyAlpha = true;
    				valueText.ID = i;
    				grpTexts.add(valueText);
    				optionsArray[i].setChild(valueText);
    			}
    			updateTextFrom(optionsArray[i]);
    		}

    		changeSelection();
    		reloadCheckboxes();
    	}
    public function setChild(child:Alphabet)
    		this.child = child;

    	var _name:String = null;
    	var _text:String = null;
    	private function get_text()
    		return _text;

    	private function set_text(newValue:String = '')
    	{
    		if(child != null)
    		{
    			_text = newValue;
    			child.text = Language.getPhrase('setting_$_name-$_text', _text);
    			return _text;
    		}
    		return null;
    	}
    public function setValue(value:Dynamic)
    		ClientPrefs.data.gameplaySettings.set(variable, value);

    	public function setChild(child:Alphabet)
    		this.child = child;

    	var _name:String = null;
    	var _text:String = null;
    	private function get_text()
    		return _text;

    	private function set_text(newValue:String = '')
    	{
    		if(child != null)
    		{
    			_text = newValue;
    			child.text = Language.getPhrase('setting_$_name-$_text', _text);
    			return _text;
    		}
    		return null;
    	}
    private function set_text(newValue:String = '')
    	{
    		if(child != null)
    		{
    			_text = newValue;
    			child.text = Language.getPhrase('setting_$_name-$_text', _text);
    			return _text;
    		}
    		return null;
    	}
}
