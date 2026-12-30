package psychlua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CustomFlxColor {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x14067e230  (官方  行 450)
        throw new haxe.Exception("TODO psychlua.CustomFlxColor.boot");
    }
    public static inline function fromCMYK(Cyan:Float, Magenta:Float, Yellow:Float, Black:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromCMYK(Cyan, Magenta, Yellow, Black, Alpha);

    	public static function fromHSB(Hue:Float, Sat:Float, Brt:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSB(Hue, Sat, Brt, Alpha);

    	public static function fromHSL(Hue:Float, Sat:Float, Light:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSL(Hue, Sat, Light, Alpha);

    	public static function fromString(str:String):Int
    		return cast FlxColor.fromString(str);
    }

    class CustomInterp extends crowplexus.hscript.Interp
    {
    	public var parentInstance(default, set):Dynamic = [];
    	private var _instanceFields:Array<String>;
    	function set_parentInstance(inst:Dynamic):Dynamic
    	{
    		parentInstance = inst;
    		if(parentInstance == null)
    		{
    			_instanceFields = [];
    			return inst;
    		}
    		_instanceFields = Type.getInstanceFields(Type.getClass(inst));
    		return inst;
    	}

    	public function new()
    	{
    		super();
    	}

    	override function fcall(o:Dynamic, funcToRun:String, args:Array<Dynamic>):Dynamic {
    		for (_using in usings) {
    			var v = _using.call(o, funcToRun, args);
    			if (v != null)
    				return v;
    		}

    		var f = get(o, funcToRun);

    		if (f == null) {
    			Iris.error('Tried to call null function $funcToRun', posInfos());
    			return null;
    		}

    		return Reflect.callMethod(o, f, args);
    	}

    	override function resolve(id: String): Dynamic {
    		if (locals.exists(id)) {
    			var l = locals.get(id);
    			return l.r;
    		}

    		if (variables.exists(id)) {
    			var v = variables.get(id);
    			return v;
    		}

    		if (imports.exists(id)) {
    			var v = imports.get(id);
    			return v;
    		}

    		if(parentInstance != null && _instanceFields.contains(id)) {
    			var v = Reflect.getProperty(parentInstance, id);
    			return v;
    		}

    		error(EUnknownVariable(id));

    		return null;
    	}
    }
    public static function fromHSB(Hue:Float, Sat:Float, Brt:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSB(Hue, Sat, Brt, Alpha);

    	public static function fromHSL(Hue:Float, Sat:Float, Light:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSL(Hue, Sat, Light, Alpha);

    	public static function fromString(str:String):Int
    		return cast FlxColor.fromString(str);
    }

    class CustomInterp extends crowplexus.hscript.Interp
    {
    	public var parentInstance(default, set):Dynamic = [];
    	private var _instanceFields:Array<String>;
    	function set_parentInstance(inst:Dynamic):Dynamic
    	{
    		parentInstance = inst;
    		if(parentInstance == null)
    		{
    			_instanceFields = [];
    			return inst;
    		}
    		_instanceFields = Type.getInstanceFields(Type.getClass(inst));
    		return inst;
    	}

    	public function new()
    	{
    		super();
    	}

    	override function fcall(o:Dynamic, funcToRun:String, args:Array<Dynamic>):Dynamic {
    		for (_using in usings) {
    			var v = _using.call(o, funcToRun, args);
    			if (v != null)
    				return v;
    		}

    		var f = get(o, funcToRun);

    		if (f == null) {
    			Iris.error('Tried to call null function $funcToRun', posInfos());
    			return null;
    		}

    		return Reflect.callMethod(o, f, args);
    	}

    	override function resolve(id: String): Dynamic {
    		if (locals.exists(id)) {
    			var l = locals.get(id);
    			return l.r;
    		}

    		if (variables.exists(id)) {
    			var v = variables.get(id);
    			return v;
    		}

    		if (imports.exists(id)) {
    			var v = imports.get(id);
    			return v;
    		}

    		if(parentInstance != null && _instanceFields.contains(id)) {
    			var v = Reflect.getProperty(parentInstance, id);
    			return v;
    		}

    		error(EUnknownVariable(id));

    		return null;
    	}
    }
    public static function fromHSL(Hue:Float, Sat:Float, Light:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSL(Hue, Sat, Light, Alpha);

    	public static function fromString(str:String):Int
    		return cast FlxColor.fromString(str);
    }

    class CustomInterp extends crowplexus.hscript.Interp
    {
    	public var parentInstance(default, set):Dynamic = [];
    	private var _instanceFields:Array<String>;
    	function set_parentInstance(inst:Dynamic):Dynamic
    	{
    		parentInstance = inst;
    		if(parentInstance == null)
    		{
    			_instanceFields = [];
    			return inst;
    		}
    		_instanceFields = Type.getInstanceFields(Type.getClass(inst));
    		return inst;
    	}

    	public function new()
    	{
    		super();
    	}

    	override function fcall(o:Dynamic, funcToRun:String, args:Array<Dynamic>):Dynamic {
    		for (_using in usings) {
    			var v = _using.call(o, funcToRun, args);
    			if (v != null)
    				return v;
    		}

    		var f = get(o, funcToRun);

    		if (f == null) {
    			Iris.error('Tried to call null function $funcToRun', posInfos());
    			return null;
    		}

    		return Reflect.callMethod(o, f, args);
    	}

    	override function resolve(id: String): Dynamic {
    		if (locals.exists(id)) {
    			var l = locals.get(id);
    			return l.r;
    		}

    		if (variables.exists(id)) {
    			var v = variables.get(id);
    			return v;
    		}

    		if (imports.exists(id)) {
    			var v = imports.get(id);
    			return v;
    		}

    		if(parentInstance != null && _instanceFields.contains(id)) {
    			var v = Reflect.getProperty(parentInstance, id);
    			return v;
    		}

    		error(EUnknownVariable(id));

    		return null;
    	}
    }
    public static function fromInt(Value:Int):Int 
    		return cast FlxColor.fromInt(Value);

    	public static function fromRGB(Red:Int, Green:Int, Blue:Int, Alpha:Int = 255):Int
    		return cast FlxColor.fromRGB(Red, Green, Blue, Alpha);

    	public static function fromRGBFloat(Red:Float, Green:Float, Blue:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromRGBFloat(Red, Green, Blue, Alpha);

    	public static inline function fromCMYK(Cyan:Float, Magenta:Float, Yellow:Float, Black:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromCMYK(Cyan, Magenta, Yellow, Black, Alpha);

    	public static function fromHSB(Hue:Float, Sat:Float, Brt:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSB(Hue, Sat, Brt, Alpha);

    	public static function fromHSL(Hue:Float, Sat:Float, Light:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSL(Hue, Sat, Light, Alpha);

    	public static function fromString(str:String):Int
    		return cast FlxColor.fromString(str);
    }

    class CustomInterp extends crowplexus.hscript.Interp
    {
    	public var parentInstance(default, set):Dynamic = [];
    	private var _instanceFields:Array<String>;
    	function set_parentInstance(inst:Dynamic):Dynamic
    	{
    		parentInstance = inst;
    		if(parentInstance == null)
    		{
    			_instanceFields = [];
    			return inst;
    		}
    		_instanceFields = Type.getInstanceFields(Type.getClass(inst));
    		return inst;
    	}

    	public function new()
    	{
    		super();
    	}

    	override function fcall(o:Dynamic, funcToRun:String, args:Array<Dynamic>):Dynamic {
    		for (_using in usings) {
    			var v = _using.call(o, funcToRun, args);
    			if (v != null)
    				return v;
    		}

    		var f = get(o, funcToRun);

    		if (f == null) {
    			Iris.error('Tried to call null function $funcToRun', posInfos());
    			return null;
    		}

    		return Reflect.callMethod(o, f, args);
    	}

    	override function resolve(id: String): Dynamic {
    		if (locals.exists(id)) {
    			var l = locals.get(id);
    			return l.r;
    		}

    		if (variables.exists(id)) {
    			var v = variables.get(id);
    			return v;
    		}

    		if (imports.exists(id)) {
    			var v = imports.get(id);
    			return v;
    		}

    		if(parentInstance != null && _instanceFields.contains(id)) {
    			var v = Reflect.getProperty(parentInstance, id);
    			return v;
    		}

    		error(EUnknownVariable(id));

    		return null;
    	}
    }
    public static function fromRGB(Red:Int, Green:Int, Blue:Int, Alpha:Int = 255):Int
    		return cast FlxColor.fromRGB(Red, Green, Blue, Alpha);

    	public static function fromRGBFloat(Red:Float, Green:Float, Blue:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromRGBFloat(Red, Green, Blue, Alpha);

    	public static inline function fromCMYK(Cyan:Float, Magenta:Float, Yellow:Float, Black:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromCMYK(Cyan, Magenta, Yellow, Black, Alpha);

    	public static function fromHSB(Hue:Float, Sat:Float, Brt:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSB(Hue, Sat, Brt, Alpha);

    	public static function fromHSL(Hue:Float, Sat:Float, Light:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSL(Hue, Sat, Light, Alpha);

    	public static function fromString(str:String):Int
    		return cast FlxColor.fromString(str);
    }

    class CustomInterp extends crowplexus.hscript.Interp
    {
    	public var parentInstance(default, set):Dynamic = [];
    	private var _instanceFields:Array<String>;
    	function set_parentInstance(inst:Dynamic):Dynamic
    	{
    		parentInstance = inst;
    		if(parentInstance == null)
    		{
    			_instanceFields = [];
    			return inst;
    		}
    		_instanceFields = Type.getInstanceFields(Type.getClass(inst));
    		return inst;
    	}

    	public function new()
    	{
    		super();
    	}

    	override function fcall(o:Dynamic, funcToRun:String, args:Array<Dynamic>):Dynamic {
    		for (_using in usings) {
    			var v = _using.call(o, funcToRun, args);
    			if (v != null)
    				return v;
    		}

    		var f = get(o, funcToRun);

    		if (f == null) {
    			Iris.error('Tried to call null function $funcToRun', posInfos());
    			return null;
    		}

    		return Reflect.callMethod(o, f, args);
    	}

    	override function resolve(id: String): Dynamic {
    		if (locals.exists(id)) {
    			var l = locals.get(id);
    			return l.r;
    		}

    		if (variables.exists(id)) {
    			var v = variables.get(id);
    			return v;
    		}

    		if (imports.exists(id)) {
    			var v = imports.get(id);
    			return v;
    		}

    		if(parentInstance != null && _instanceFields.contains(id)) {
    			var v = Reflect.getProperty(parentInstance, id);
    			return v;
    		}

    		error(EUnknownVariable(id));

    		return null;
    	}
    }
    public static function fromRGBFloat(Red:Float, Green:Float, Blue:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromRGBFloat(Red, Green, Blue, Alpha);

    	public static inline function fromCMYK(Cyan:Float, Magenta:Float, Yellow:Float, Black:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromCMYK(Cyan, Magenta, Yellow, Black, Alpha);

    	public static function fromHSB(Hue:Float, Sat:Float, Brt:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSB(Hue, Sat, Brt, Alpha);

    	public static function fromHSL(Hue:Float, Sat:Float, Light:Float, Alpha:Float = 1):Int
    		return cast FlxColor.fromHSL(Hue, Sat, Light, Alpha);

    	public static function fromString(str:String):Int
    		return cast FlxColor.fromString(str);
    }

    class CustomInterp extends crowplexus.hscript.Interp
    {
    	public var parentInstance(default, set):Dynamic = [];
    	private var _instanceFields:Array<String>;
    	function set_parentInstance(inst:Dynamic):Dynamic
    	{
    		parentInstance = inst;
    		if(parentInstance == null)
    		{
    			_instanceFields = [];
    			return inst;
    		}
    		_instanceFields = Type.getInstanceFields(Type.getClass(inst));
    		return inst;
    	}

    	public function new()
    	{
    		super();
    	}

    	override function fcall(o:Dynamic, funcToRun:String, args:Array<Dynamic>):Dynamic {
    		for (_using in usings) {
    			var v = _using.call(o, funcToRun, args);
    			if (v != null)
    				return v;
    		}

    		var f = get(o, funcToRun);

    		if (f == null) {
    			Iris.error('Tried to call null function $funcToRun', posInfos());
    			return null;
    		}

    		return Reflect.callMethod(o, f, args);
    	}

    	override function resolve(id: String): Dynamic {
    		if (locals.exists(id)) {
    			var l = locals.get(id);
    			return l.r;
    		}

    		if (variables.exists(id)) {
    			var v = variables.get(id);
    			return v;
    		}

    		if (imports.exists(id)) {
    			var v = imports.get(id);
    			return v;
    		}

    		if(parentInstance != null && _instanceFields.contains(id)) {
    			var v = Reflect.getProperty(parentInstance, id);
    			return v;
    		}

    		error(EUnknownVariable(id));

    		return null;
    	}
    }
    public static function fromString(str:String):Int
    		return cast FlxColor.fromString(str);
    }

    class CustomInterp extends crowplexus.hscript.Interp
    {
    	public var parentInstance(default, set):Dynamic = [];
    	private var _instanceFields:Array<String>;
    	function set_parentInstance(inst:Dynamic):Dynamic
    	{
    		parentInstance = inst;
    		if(parentInstance == null)
    		{
    			_instanceFields = [];
    			return inst;
    		}
    		_instanceFields = Type.getInstanceFields(Type.getClass(inst));
    		return inst;
    	}

    	public function new()
    	{
    		super();
    	}

    	override function fcall(o:Dynamic, funcToRun:String, args:Array<Dynamic>):Dynamic {
    		for (_using in usings) {
    			var v = _using.call(o, funcToRun, args);
    			if (v != null)
    				return v;
    		}

    		var f = get(o, funcToRun);

    		if (f == null) {
    			Iris.error('Tried to call null function $funcToRun', posInfos());
    			return null;
    		}

    		return Reflect.callMethod(o, f, args);
    	}

    	override function resolve(id: String): Dynamic {
    		if (locals.exists(id)) {
    			var l = locals.get(id);
    			return l.r;
    		}

    		if (variables.exists(id)) {
    			var v = variables.get(id);
    			return v;
    		}

    		if (imports.exists(id)) {
    			var v = imports.get(id);
    			return v;
    		}

    		if(parentInstance != null && _instanceFields.contains(id)) {
    			var v = Reflect.getProperty(parentInstance, id);
    			return v;
    		}

    		error(EUnknownVariable(id));

    		return null;
    	}
    }
}
