package shaders;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class RGBPaletteShader extends GraphicsShader {

    public function new()
    	{
    		r = 0xFFFF0000;
    		g = 0xFF00FF00;
    		b = 0xFF0000FF;
    		mult = 1.0;
    	}
}
