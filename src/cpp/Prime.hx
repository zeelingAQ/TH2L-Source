package cpp;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Prime {

    public static function _loadPrime(lib:String, prim:String, signature:String, quietFail = false):Dynamic {
    		var factory:Callable<ConstCharStar->Object> = untyped __global__.__hxcpp_cast_get_proc_address(lib, prim + "__prime", quietFail);
    		if (factory != null) {
    			var func:Dynamic = factory.call(signature);
    			if (func == null && !quietFail)
    				throw '$prim does not have signature $signature';
    			return func;
    		}
    		return null;
    	}
    	#end
}
