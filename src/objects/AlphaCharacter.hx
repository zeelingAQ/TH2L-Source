package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AlphaCharacter {
    // ---- 字段（成员表实证，1 个）----
    public var image:Dynamic;

    public static function isTypeAlphabet(c:String) // thanks kade
    	{
    		var ascii = StringTools.fastCodeAt(c, 0);
    		return (ascii >= 65 && ascii <= 90)
    			|| (ascii >= 97 && ascii <= 122)
    			|| (ascii >= 192 && ascii <= 214)
    			|| (ascii >= 216 && ascii <= 246)
    			|| (ascii >= 248 && ascii <= 255);
    	}
    public static function loadAlphabetData(request:String = 'alphabet')
    	{
    		var path:String = Paths.getPath('images/$request.json');
    		#if MODS_ALLOWED
    		if(!FileSystem.exists(path))
    		#else
    		if(!Assets.exists(path, TEXT))
    		#end
    			path = Paths.getPath('images/alphabet.json');

    		allLetters = new Map<String, Null<Letter>>();
    		try
    		{
    			#if MODS_ALLOWED
    			var data:Dynamic = Json.parse(File.getContent(path));
    			#else
    			var data:Dynamic = Json.parse(Assets.getText(path));
    			#end

    			if(data.allowed != null && data.allowed.length > 0)
    			{
    				for (i in 0...data.allowed.length)
    				{
    					var char:String = data.allowed.charAt(i);
    					if(char == ' ') continue;

    					allLetters.set(char.toLowerCase(), null); //Allows character to be used in Alphabet
    				}
    			}

    			if(data.characters != null)
    			{
    				for (char in Reflect.fields(data.characters))
    				{
    					var letterData = Reflect.field(data.characters, char);
    					var character:String = char.toLowerCase().substr(0, 1);
    					if((letterData.animation != null || letterData.normal != null || letterData.bold != null) && allLetters.exists(character))
    						allLetters.set(character, {anim: letterData.animation, offsets: letterData.normal, offsetsBold: letterData.bold});
    				}
    			}
    			trace('Reloaded letters successfully ($path)!');
    		}
    		catch(e:Dynamic)
    		{
    			FlxG.log.error('Error on loading alphabet data: $e');
    			trace('Error on loading alphabet data: $e');
    		}

    		if(!allLetters.exists('?'))
    			allLetters.set('?', {anim: 'question'});
    	}
    public function new(x:Float, y:Float, text:String = "", ?bold:Bool = true)
    	{
    		super(x, y);

    		this.startPosition.x = x;
    		this.startPosition.y = y;
    		this.bold = bold;
    		this.text = text;
    	}
    private function set_image(name:String)
    	{
    		if(frames == null) //first setup
    		{
    			image = name;
    			frames = Paths.getSparrowAtlas(name);
    			return name;
    		}

    		var lastAnim:String = null;
    		if (animation != null)
    		{
    			lastAnim = animation.name;
    		}
    		image = name;
    		frames = Paths.getSparrowAtlas(name);
    		this.scale.x = parent.scaleX;
    		this.scale.y = parent.scaleY;
    		alignOffset = 0;

    		if (lastAnim != null)
    		{
    			animation.addByPrefix(lastAnim, lastAnim, 24);
    			animation.play(lastAnim, true);

    			updateHitbox();
    		}
    		return name;
    	}
    public function setupAlphaCharacter(x:Float, y:Float, ?character:String = null, ?bold:Null<Bool> = null)
    	{
    		this.x = x;
    		this.y = y;

    		if(parent != null)
    		{
    			if(bold == null)
    				bold = parent.bold;
    			this.scale.x = parent.scaleX;
    			this.scale.y = parent.scaleY;
    		}

    		if(character != null)
    		{
    			this.character = character;
    			curLetter = null;
    			var lowercase:String = this.character.toLowerCase();
    			if(allLetters.exists(lowercase)) curLetter = allLetters.get(lowercase);
    			else curLetter = allLetters.get('?');

    			var postfix:String = '';
    			if(!bold)
    			{
    				if(isTypeAlphabet(lowercase))
    				{
    					if(lowercase != this.character)
    						postfix = ' uppercase';
    					else
    						postfix = ' lowercase';
    				}
    				else postfix = ' normal';
    			}
    			else postfix = ' bold';

    			var alphaAnim:String = lowercase;
    			if(curLetter != null && curLetter.anim != null) alphaAnim = curLetter.anim;

    			var anim:String = alphaAnim + postfix;
    			animation.addByPrefix(anim, anim, 24);
    			animation.play(anim, true);
    			if(animation.curAnim == null)
    			{
    				if(postfix != ' bold') postfix = ' normal';
    				anim = 'question' + postfix;
    				animation.addByPrefix(anim, anim, 24);
    				animation.play(anim, true);
    			}
    		}
    		updateHitbox();
    	}
    override public function updateHitbox()
    	{
    		this.updateHitbox();
    		updateLetterOffset();
    	}
    public function updateLetterOffset()
    	{
    		if (animation.curAnim == null)
    		{
    			trace(character);
    			return;
    		}

    		var add:Float = 110;
    		if(animation.curAnim.name.endsWith('bold'))
    		{
    			if(curLetter != null && curLetter.offsetsBold != null)
    			{
    				letterOffset[0] = curLetter.offsetsBold[0];
    				letterOffset[1] = curLetter.offsetsBold[1];
    			}
    			add = 70;
    		}
    		else
    		{
    			if(curLetter != null && curLetter.offsets != null)
    			{
    				letterOffset[0] = curLetter.offsets[0];
    				letterOffset[1] = curLetter.offsets[1];
    			}
    		}
    		add *= scale.y;
    		offset.x += letterOffset[0] * scale.x;
    		offset.y += letterOffset[1] * scale.y - (add - height);
    	}
}
