package cpp;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Lib {

    public static function load(lib:String, prim:String, nargs:Int):Dynamic {
    		return untyped __dollar__loader.loadprim((lib + "@" + prim).__s, nargs);
    	}
    public static function loadLazy(lib, prim, nargs):Dynamic {
    		try {
    			return load(lib, prim, nargs);
    		} catch (e:Dynamic) {
    			return untyped __dollar__varargs(function(_) {
    				throw e;
    			});
    		}
    	}
}
