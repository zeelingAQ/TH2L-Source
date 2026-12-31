package editor.controllers;

// 反编译骨架（自动生成）：类名与 11 个方法名取自官方 FreakEngine.exe 的反射字符串，
// 方法体/参数/返回类型未知。本轮目标仅为「结构接线」：类进产物、方法进 StackFrame，
// 方法体是空桩（return null），不代表行为已对齐；行为对齐属 L3 反编译阶段。
// 对应清单：refs/exe_names_official.txt / work/missing_classes_methods.tsv

@:keep
class SelectionController {
    // 布局占位：官方 f78.<sel> 读的是 SelectionController +0x18（元素 8 字节 Dynamic，长度在 +0x10）
    // ⇒ 该类在 +0x08/+0x10 还有两个字段，+0x18 是选区数组。
    public var cur:Dynamic;      // +0x08 当前音符（428 行写 selected[0]）
    public var count:Int;        // +0x10 选区状态位（449/429 行置 1）
    public var pad14:Int;        // +0x14 占位，保证 selected 落在 +0x18
    public var selected:Array<Dynamic>;  // +0x18 选区数组

    public function cancelSustainDrag():Dynamic {
        return null;
    }

    public function clearSelection():Dynamic {
        return null;
    }

    public function commitBoxSelect():Dynamic {
        return null;
    }

    public function commitSustainDrag():Dynamic {
        return null;
    }

    public function new() {}

    public function pruneInvalidSelections():Dynamic {
        return null;
    }

    public function selectAll():Dynamic {
        return null;
    }

    public function selectNote():Dynamic {
        return null;
    }

    public function startSustainDrag():Dynamic {
        return null;
    }

    public function toggleInMultiSelection():Dynamic {
        return null;
    }

    public function updateSustainDrag():Dynamic {
        return null;
    }

}