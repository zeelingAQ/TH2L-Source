package psychlua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MobileLuaFunctions {

    // @ref flixel.FlxGroup.any  相似度 0.53（语义参考，非原始实现）
    // @ref flixel.FlxGroup.any  相似度 0.53（语义参考，非原始实现）
    public function _anyBtn():Dynamic {
        // @asm 0x1401e36c0  (官方  行 117)
        throw new haxe.Exception("TODO psychlua.MobileLuaFunctions._anyBtn");
    }
    // @ref psych.ChartParser.parse  相似度 0.56（语义参考，非原始实现）
    // @ref psych.ChartParser.parse  相似度 0.56（语义参考，非原始实现）
    public function parsePath():Dynamic {
        // @asm 0x1401e5ad0  (官方  行 120)
        throw new haxe.Exception("TODO psychlua.MobileLuaFunctions.parsePath");
    }
    // @ref flixel.Console.registerEnum  相似度 0.59（语义参考，非原始实现）
    // @ref openfl.FlashRenderer.register  相似度 1.00（语义参考，非原始实现）
    public function register():Dynamic  
		if (instances == null)
		{
			instances = new Dictionary(true);

			Lib.current.stage.addEventListener(Event.ENTER_FRAME, render, false, -2147483648);
		}

		instances[renderObject] = true;
	
}
