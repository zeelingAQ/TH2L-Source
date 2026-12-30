package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PixelSplashShader extends GraphicsShader {

    public function new(?x:Float = 0, ?y:Float = 0, ?splash:String)
    	{
    		super(x, y);

    		animation = new PsychAnimationController(this);

    		rgbShader = new PixelSplashShaderRef();
    		shader = rgbShader.shader;

    		loadSplash(splash);
    	}
}
