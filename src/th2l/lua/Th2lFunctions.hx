package th2l.lua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Th2lFunctions {

    // @ref flixel.FlxSave.bind  相似度 0.49（语义参考，非原始实现）
    // @ref flixel.FlxSave.bind  相似度 0.49（语义参考，非原始实现）
    public function firstBind():Dynamic {
        // @asm 0x140f173b0  (官方  行 31)
        throw new haxe.Exception("TODO th2l.lua.Th2lFunctions.firstBind");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref psych.CustomSubstate.implement  相似度 1.00（语义参考，非原始实现）
    public function implement():Dynamic  
		var lua = funk.lua;
		Lua_helper.add_callback(lua, "openCustomSubstate", openCustomSubstate);
		Lua_helper.add_callback(lua, "closeCustomSubstate", closeCustomSubstate);
		Lua_helper.add_callback(lua, "insertToCustomSubstate", insertToCustomSubstate);
	
    // @ref flixel.FlxAssets.resolveKey  相似度 0.69（语义参考，非原始实现）
    // @ref flixel.FlxAssets.resolveKey  相似度 0.69（语义参考，非原始实现）
    public function resolveControlKey():Dynamic {
        // @asm 0x140f18a00  (官方  行 18)
        throw new haxe.Exception("TODO th2l.lua.Th2lFunctions.resolveControlKey");
    }
}
