package shaders;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class RGBShaderReference {
    // ---- 字段（成员表实证，5 个）----
    public var r:Dynamic;
    public var g:Dynamic;
    public var b:Dynamic;
    public var mult:Dynamic;
    public var enabled:Dynamic;

    private function cloneOriginal()
    	{
    		if(allowNew)
    		{
    			allowNew = false;
    			if(_original != parent) return;

    			parent = new RGBPalette();
    			parent.r = _original.r;
    			parent.g = _original.g;
    			parent.b = _original.b;
    			parent.mult = _original.mult;
    			_owner.shader = parent.shader;
    			//trace('created new shader');
    		}
    	}
    public function new()
    	{
    		r = 0xFFFF0000;
    		g = 0xFF00FF00;
    		b = 0xFF0000FF;
    		mult = 1.0;
    	}
    private function set_b(color:FlxColor) {
    		b = color;
    		shader.b.value = [color.redFloat, color.greenFloat, color.blueFloat];
    		return color;
    	}
    private function set_enabled(value:Bool)
    	{
    		_owner.shader = value ? parent.shader : null;
    		return (enabled = value);
    	}
    private function set_g(color:FlxColor) {
    		g = color;
    		shader.g.value = [color.redFloat, color.greenFloat, color.blueFloat];
    		return color;
    	}
    private function set_mult(value:Float) {
    		mult = FlxMath.bound(value, 0, 1);
    		shader.mult.value = [mult];
    		return mult;
    	}
    private function set_r(color:FlxColor) {
    		r = color;
    		shader.r.value = [color.redFloat, color.greenFloat, color.blueFloat];
    		return color;
    	}
}
