package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class StageEditorMetaSprite {
    // ---- 字段（成员表实证，3 个）----
    public var image:Dynamic;
    public var color:Dynamic;
    public var antialiasing:Dynamic;

    function draw()
    	{
    		if(persistentDraw || subState == null)
    		{

    			for (basic in stageSprites)
    				if(basic.visible)
    					basic.draw(curFilters);

    			if(showSelectionQuad && spriteListRadioGroup.checkedRadio != null)
    			{
    				var spr = stageSprites[spriteListRadioGroup.labels.length - spriteListRadioGroup.checked - 1];
    				if(spr != null) drawDebugOnCamera(spr.sprite);
    			}
    		}

    		this.draw();
    	}
    public function formatToJson()
    	{
    		var obj:Dynamic = {type: type};
    		switch(type)
    		{
    			case 'square', 'sprite', 'animatedSprite':
    				obj.name = name;
    				obj.x = x;
    				obj.y = y;
    				obj.scale = scale;
    				obj.scroll = scroll;
    				obj.alpha = alpha;
    				obj.angle = angle;
    				obj.color = color;
    				obj.filters = filters;

    				if(type != 'square')
    				{
    					obj.flipX = flipX;
    					obj.flipY = flipY;
    					obj.image = image;
    					obj.antialiasing = antialiasing;
    					if(type == 'animatedSprite')
    					{
    						obj.animations = animations;
    						obj.firstAnimation = firstAnimation;
    					}
    				}
    		}
    		return obj;
    	}
    function get_alpha() return sprite.alpha;
    	function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function get_flipX() return sprite.flipX;
    	function set_flipX(v:Bool) return (sprite.flipX = (v && type != 'square'));
    	function get_flipY() return sprite.flipY;
    	function set_flipY(v:Bool) return (sprite.flipY = (v && type != 'square'));

    	// "animatedSprite" only variables
    	public var firstAnimation:String;
    	public var animations:Array<AnimArray>;

    	public function new(data:Dynamic, spr:FlxSprite)
    	{
    		this.sprite = spr;
    		if(data == null) return;

    		this.type = data.type;
    		switch(this.type)
    		{
    			case 'sprite', 'square', 'animatedSprite':
    				for (v in ['name', 'image', 'scale', 'scroll', 'color', 'filters', 'antialiasing'])
    				{
    					var dat:Dynamic = Reflect.field(data, v);
    					if(dat != null) Reflect.setField(this, v, dat);
    				}

    				if(this.type == 'animatedSprite')
    				{
    					this.animations = data.animations;
    					this.firstAnimation = data.firstAnimation;
    				}
    		}
    	}
    function get_flipY() return sprite.flipY;
    	function set_flipY(v:Bool) return (sprite.flipY = (v && type != 'square'));

    	// "animatedSprite" only variables
    	public var firstAnimation:String;
    	public var animations:Array<AnimArray>;

    	public function new(data:Dynamic, spr:FlxSprite)
    	{
    		this.sprite = spr;
    		if(data == null) return;

    		this.type = data.type;
    		switch(this.type)
    		{
    			case 'sprite', 'square', 'animatedSprite':
    				for (v in ['name', 'image', 'scale', 'scroll', 'color', 'filters', 'antialiasing'])
    				{
    					var dat:Dynamic = Reflect.field(data, v);
    					if(dat != null) Reflect.setField(this, v, dat);
    				}

    				if(this.type == 'animatedSprite')
    				{
    					this.animations = data.animations;
    					this.firstAnimation = data.firstAnimation;
    				}
    		}
    	}
    function get_visible() return sprite.visible;
    	function set_visible(v:Bool) return (sprite.visible = v);

    	// basic variables for all types
    	public var type:String;

    	// variables for all types that aren't Character
    	public var name:String;
    	public var filters:LoadFilters = (LOW_QUALITY)|(HIGH_QUALITY);
    	public var x(get, set):Float;
    	public var y(get, set):Float;
    	public var alpha(get, set):Float;
    	public var angle(get, set):Float;
    	function get_x() return sprite.x;
    	function set_x(v:Float) return (sprite.x = v);
    	function get_y() return sprite.y;
    	function set_y(v:Float) return (sprite.y = v);
    	function get_alpha() return sprite.alpha;
    	function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function get_x() return sprite.x;
    	function set_x(v:Float) return (sprite.x = v);
    	function get_y() return sprite.y;
    	function set_y(v:Float) return (sprite.y = v);
    	function get_alpha() return sprite.alpha;
    	function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function get_y() return sprite.y;
    	function set_y(v:Float) return (sprite.y = v);
    	function get_alpha() return sprite.alpha;
    	function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    public function new(stageToLoad:String = 'stage', cachedJson:StageFile = null)
    	{
    		lastLoadedStage = stageToLoad;
    		stageJson = cachedJson;
    		super();
    	}
    public function setScale(wid:Null<Float> = null, hei:Null<Float> = null)
    	{
    		scale[0] = (wid != null ? wid : scale[0]);
    		scale[1] = (hei != null ? hei : scale[1]);
    		sprite.scale.set(scale[0], scale[1]);
    		sprite.updateHitbox();
    	}
    public function setScrollFactor(scrX:Null<Float> = null, scrY:Null<Float> = null)
    	{
    		scroll[0] = (scrX != null ? scrX : scroll[0]);
    		scroll[1] = (scrY != null ? scrY : scroll[1]);
    		sprite.scrollFactor.set(scroll[0], scroll[1]);
    	}
    function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function set_antialiasing(v:Bool)
    	{
    		sprite.antialiasing = (v && ClientPrefs.data.antialiasing);
    		return (antialiasing = v);
    	}
    function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function set_flipX(v:Bool) return (sprite.flipX = (v && type != 'square'));
    	function get_flipY() return sprite.flipY;
    	function set_flipY(v:Bool) return (sprite.flipY = (v && type != 'square'));

    	// "animatedSprite" only variables
    	public var firstAnimation:String;
    	public var animations:Array<AnimArray>;

    	public function new(data:Dynamic, spr:FlxSprite)
    	{
    		this.sprite = spr;
    		if(data == null) return;

    		this.type = data.type;
    		switch(this.type)
    		{
    			case 'sprite', 'square', 'animatedSprite':
    				for (v in ['name', 'image', 'scale', 'scroll', 'color', 'filters', 'antialiasing'])
    				{
    					var dat:Dynamic = Reflect.field(data, v);
    					if(dat != null) Reflect.setField(this, v, dat);
    				}

    				if(this.type == 'animatedSprite')
    				{
    					this.animations = data.animations;
    					this.firstAnimation = data.firstAnimation;
    				}
    		}
    	}
    function set_flipY(v:Bool) return (sprite.flipY = (v && type != 'square'));

    	// "animatedSprite" only variables
    	public var firstAnimation:String;
    	public var animations:Array<AnimArray>;

    	public function new(data:Dynamic, spr:FlxSprite)
    	{
    		this.sprite = spr;
    		if(data == null) return;

    		this.type = data.type;
    		switch(this.type)
    		{
    			case 'sprite', 'square', 'animatedSprite':
    				for (v in ['name', 'image', 'scale', 'scroll', 'color', 'filters', 'antialiasing'])
    				{
    					var dat:Dynamic = Reflect.field(data, v);
    					if(dat != null) Reflect.setField(this, v, dat);
    				}

    				if(this.type == 'animatedSprite')
    				{
    					this.animations = data.animations;
    					this.firstAnimation = data.firstAnimation;
    				}
    		}
    	}
    function set_image(v:String)
    	{
    		try
    		{
    			switch(type)
    			{
    				case 'sprite':
    					sprite.loadGraphic(Paths.image(v));
    				case 'animatedSprite':
    					sprite.frames = Paths.getAtlas(v);
    			}
    		}
    		catch (e:Dynamic) {}
    		sprite.updateHitbox();
    		return (image = v);
    	}
    function set_visible(v:Bool) return (sprite.visible = v);

    	// basic variables for all types
    	public var type:String;

    	// variables for all types that aren't Character
    	public var name:String;
    	public var filters:LoadFilters = (LOW_QUALITY)|(HIGH_QUALITY);
    	public var x(get, set):Float;
    	public var y(get, set):Float;
    	public var alpha(get, set):Float;
    	public var angle(get, set):Float;
    	function get_x() return sprite.x;
    	function set_x(v:Float) return (sprite.x = v);
    	function get_y() return sprite.y;
    	function set_y(v:Float) return (sprite.y = v);
    	function get_alpha() return sprite.alpha;
    	function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function set_x(v:Float) return (sprite.x = v);
    	function get_y() return sprite.y;
    	function set_y(v:Float) return (sprite.y = v);
    	function get_alpha() return sprite.alpha;
    	function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function set_y(v:Float) return (sprite.y = v);
    	function get_alpha() return sprite.alpha;
    	function set_alpha(v:Float) return (sprite.alpha = v);
    	function get_angle() return sprite.angle;
    	function set_angle(v:Float) return (sprite.angle = v);

    	public var color(default, set):String = 'FFFFFF';
    	function set_color(v:String)
    	{
    		sprite.color = CoolUtil.colorFromString(v);
    		return (color = v);
    	}
    function update(elapsed:Float)
    	{
    		if(createPopup.visible && (FlxG.mouse.justPressedRight || (FlxG.mouse.justPressed && !FlxG.mouse.overlaps(createPopup, camHUD))))
    			createPopup.visible = createPopup.active = false;

    		for (basic in stageSprites)
    			basic.update(curFilters, elapsed);

    		this.update(elapsed);

    		outputTime = Math.max(0, outputTime - elapsed);
    		outputTxt.alpha = outputTime;

    		if(PsychUIInputText.focusOn != null) return;

    		if(FlxG.keys.justPressed.ESCAPE)
    		{
    			if(!unsavedProgress)
    			{
    				MusicBeatState.switchState(new states.editors.MasterEditorMenu());
    				FlxG.sound.playMusic(Paths.music('freakyMenu'));
    			}
    			else openSubState(new ExitConfirmationPrompt());
    			return;
    		}

    		if(FlxG.keys.justPressed.W)
    		{
    			spriteListRadioGroup.checked = FlxMath.wrap(spriteListRadioGroup.checked - 1, 0, spriteListRadioGroup.labels.length-1);
    			trace(spriteListRadioGroup.checked);
    			checkUIOnObject();
    			updateSelectedUI();
    		}
    		else if(FlxG.keys.justPressed.S)
    		{
    			spriteListRadioGroup.checked = FlxMath.wrap(spriteListRadioGroup.checked + 1, 0, spriteListRadioGroup.labels.length-1);
    			trace(spriteListRadioGroup.checked);
    			checkUIOnObject();
    			updateSelectedUI();
    		}

    		if(FlxG.keys.justPressed.F1 || (helpBg.visible && FlxG.keys.justPressed.ESCAPE))
    		{
    			helpBg.visible = !helpBg.visible;
    			helpTexts.visible = helpBg.visible;
    		}

    		#if FLX_DEBUG
    		if(FlxG.keys.justPressed.F3)
    		#else
    		if(FlxG.keys.justPressed.F2)
    		#end
    		{
    			UI_box.visible = !UI_box.visible;
    			UI_box.active = !UI_box.active;

    			var objs = [UI_stagebox, spriteListRadioGroup, spriteList_box];
    			for (obj in objs)
    			{
    				obj.visible = UI_box.visible;
    				if(!(obj is FlxText)) obj.active = UI_box.active;
    			}
    			spriteListRadioGroup.updateRadioItems();
    		}

    		if(FlxG.keys.justPressed.F12)
    			showSelectionQuad = !showSelectionQuad;

    		var shiftMult:Float = 1;
    		var ctrlMult:Float = 1;
    		if(FlxG.keys.pressed.SHIFT) shiftMult = 4;
    		if(FlxG.keys.pressed.CONTROL) ctrlMult = 0.25;

    		// CAMERA CONTROLS
    		var camX:Float = 0;
    		var camY:Float = 0;
    		var camMove:Float = elapsed * 500 * shiftMult * ctrlMult;
    		if (FlxG.keys.pressed.J) camX -= camMove;
    		if (FlxG.keys.pressed.K) camY += camMove;
    		if (FlxG.keys.pressed.L) camX += camMove;
    		if (FlxG.keys.pressed.I) camY -= camMove;

    		if(camX != 0 || camY != 0)
    		{
    			FlxG.camera.scroll.x += camX;
    			FlxG.camera.scroll.y += camY;
    			if(FlxG.camera.target != null) FlxG.camera.target = null;
    			if(focusRadioGroup.checked > -1) focusRadioGroup.checked = -1;
    		}

    		var lastZoom = FlxG.camera.zoom;
    		if(FlxG.keys.justPressed.R && !FlxG.keys.pressed.CONTROL)
    			FlxG.camera.zoom = stageJson.defaultZoom;
    		else if (FlxG.keys.pressed.E && FlxG.camera.zoom < maxZoom)
    			FlxG.camera.zoom = Math.min(maxZoom, FlxG.camera.zoom + elapsed * FlxG.camera.zoom * shiftMult * ctrlMult);
    		else if (FlxG.keys.pressed.Q && FlxG.camera.zoom > minZoom)
    			FlxG.camera.zoom = Math.max(minZoom, FlxG.camera.zoom - elapsed * FlxG.camera.zoom * shiftMult * ctrlMult);

    		// SPRITE X/Y
    		var shiftMult:Float = 1;
    		var ctrlMult:Float = 1;
    		if(FlxG.keys.pressed.SHIFT) shiftMult = 4;
    		if(FlxG.keys.pressed.CONTROL) ctrlMult = 0.2;

    		var moveX:Float = 0;
    		var moveY:Float = 0;
    		if (FlxG.keys.justPressed.LEFT) moveX -= 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.RIGHT) moveX += 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.UP) moveY -= 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.DOWN) moveY += 5 * shiftMult * ctrlMult;

    		if(FlxG.mouse.pressedRight && (FlxG.mouse.deltaScreenX != 0 || FlxG.mouse.deltaScreenY != 0))
    		{
    			moveX += FlxG.mouse.deltaScreenX * ctrlMult;
    			moveY += FlxG.mouse.deltaScreenY * ctrlMult;
    			_updateCamera();
    		}

    		if(moveX != 0 || moveY != 0)
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected < 0) return;

    			var spr = stageSprites[spriteListRadioGroup.labels.length - selected - 1];
    			if(spr != null)
    			{
    				var displayX:Float, displayY:Float;
    				spr.x = displayX = Math.round(spr.x + moveX);
    				spr.y = displayY = Math.round(spr.y + moveY);
    				var char:Character = cast spr.sprite;
    				switch(spr.type)
    				{
    					case 'boyfriend':
    						stageJson.boyfriend[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.boyfriend[1] = displayY = spr.y - char.positionArray[1];
    					case 'gf':
    						stageJson.girlfriend[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.girlfriend[1] = displayY = spr.y - char.positionArray[1];
    					case 'dad':
    						stageJson.opponent[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.opponent[1] = displayY = spr.y - char.positionArray[1];
    				}
    				posTxt.text = 'X: $displayX\nY: $displayY';
    			}
    		}
    	}
}
