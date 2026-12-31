package editor.controllers;

// 反编译骨架（自动生成）：类名与 6 个方法名取自官方 FreakEngine.exe 的反射字符串，
// 方法体/参数/返回类型未知。本轮目标仅为「结构接线」：类进产物、方法进 StackFrame，
// 方法体是空桩（return null），不代表行为已对齐；行为对齐属 L3 反编译阶段。
// 对应清单：refs/exe_names_official.txt / work/missing_classes_methods.tsv

@:keep
class ClipboardController {
    public function _fillBuffer(?arr:Array<Dynamic>):Dynamic {
        return null;
    }

    // 官方 0x14045e720：if (arr != null && arr.length != 0) _fillBuffer(arr);
    public function copy(?arr:Array<Dynamic>):Dynamic {
        if (arr != null && arr.length != 0) _fillBuffer(arr);
        return null;
    }

    public function cut(?arr:Array<Dynamic>, ?grid:Dynamic, ?history:Dynamic, ?dirtyOwner:Dynamic):Dynamic {
        return null;
    }

    public function hasContent():Dynamic {
        return null;
    }

    public function new() {}

    public function paste(?step:Float, ?grid:Dynamic, ?history:Dynamic, ?dirtyOwner:Dynamic):Dynamic {
        return null;
    }

}