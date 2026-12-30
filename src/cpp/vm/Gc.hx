package cpp.vm;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Gc {

    static public function memInfo64(inWhatInfo:Int):Float {
    		return NativeGc.memInfo(inWhatInfo);
    	}
    static public function memUsage():Int {
    		return Std.int(NativeGc.memInfo(MEM_INFO_USAGE));
    	}
}
