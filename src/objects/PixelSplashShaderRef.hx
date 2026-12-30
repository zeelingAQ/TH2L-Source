package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PixelSplashShaderRef {
    // ---- 字段（成员表实证，2 个）----
    public var enabled:Dynamic;
    public var pixelAmount:Dynamic;

    public function copyValues(tempShader:RGBPalette)
    	{
    		if (tempShader != null)
    		{
    			for (i in 0...3)
    			{
    				shader.r.value[i] = tempShader.shader.r.value[i];
    				shader.g.value[i] = tempShader.shader.g.value[i];
    				shader.b.value[i] = tempShader.shader.b.value[i];
    			}
    			shader.mult.value[0] = tempShader.shader.mult.value[0];
    		}
    		else enabled = false;
    	}
    public function new(?x:Float = 0, ?y:Float = 0, ?splash:String)
    	{
    		super(x, y);

    		animation = new PsychAnimationController(this);

    		rgbShader = new PixelSplashShaderRef();
    		shader = rgbShader.shader;

    		loadSplash(splash);
    	}
    public function reset()
    	{
    		shader.r.value = [0, 0, 0];
    		shader.g.value = [0, 0, 0];
    		shader.b.value = [0, 0, 0];
    	}
    public function set_enabled(value:Bool)
    	{
    		enabled = value;
    		shader.mult.value = [value ? 1 : 0];
    		return value;
    	}
    public function set_pixelAmount(value:Float)
    	{
    		pixelAmount = value;
    		shader.uBlocksize.value = [value, value];
    		return value;
    	}
}
