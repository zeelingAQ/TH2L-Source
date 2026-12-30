package editor.controllers;

// 反编译骨架（自动生成）+ L3 第 1 批（1a：字段表 + 静态预设表）
// 字段偏移权威来源：refs/l3/InputController.fields.tsv 与 fields_by_method.tsv
// 宽度只认写入指令：+0x08 Wd=4B Int / +0x0c Wb=1B Bool / +0x10.. 为 8B 槽
// boot 是 hxcpp 生成的「类静态初始化」帧，不手写方法（否则会出现 2 个 boot 帧）

@:keep
class InputController {
    // 静态预设表：官方 boot 的 14 个 int 常量 = snap 步数预设（0x1419d5680 起 56 B）
    static var snapPresets:Array<Int> = [1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96, 192];

    // ---- 字段表：顺序 = 偏移顺序，不可乱 ----
    var f08:Int = 16;     // +0x08 Wd 4B，官方 new 写立即数 0x10
    var f0c:Bool = true;  // +0x0c Wb 1B，官方 new 写 byte 1
    var f10:Float;        // +0x10 Rq/Wq
    var f18:Float;        // +0x18
    var f20:Float;        // +0x20
    var f28:Int;          // +0x28（与 +0x2c 相邻，两个 4B）
    var f2c:Int;          // +0x2c Wd 4B
    var f30:Float;        // +0x30
    var f38:Int;          // +0x38 Wd 4B
    var f3c:Int;          // +0x3c Wd 4B
    var f40:Int = 1;      // +0x40 Wd 4B，官方 new 写 dword 立即数 1（不是 8B 槽）
    var f48:Dynamic;      // +0x48
    var f50:Dynamic;      // +0x50
    var f58:Dynamic;      // +0x58
    var f60:Bool;         // +0x60 Ww 2B（与 +0x61 合并成 word 写）
    var f61:Bool;         // +0x61 Wb 1B（+0x62…+0x67 由 8B 对齐自动留白）
    var f68:Dynamic;      // +0x68
    var f70:Dynamic;      // +0x70
    var f78:Dynamic;      // +0x78
    var f80:Dynamic;      // +0x80
    var f88:Dynamic;      // +0x88
    var f90:Dynamic;      // +0x90
    var f98:Dynamic;      // +0x98 对象指针（_handleModes 23 次）
    var fa0:Dynamic;      // +0xa0
    var fa8:Dynamic;      // +0xa8
    var fb0:Dynamic;      // +0xb0
    var fb8:Dynamic;      // +0xb8
    var fc0:Float;        // +0xc0（applyZoomLerp 速度，movsd 8B）
    var fc8:Dynamic;      // +0xc8
    var fd0:Dynamic;      // +0xd0
    var fd8:Dynamic;      // +0xd8
    var fe0:Dynamic;      // +0xe0
    var fe8:Dynamic;      // +0xe8
    var ff0:Dynamic;      // +0xf0
    var ff8:Dynamic;      // +0xf8

    public function _duplicate():Dynamic {
        return null;
    }

    public function _findNearestZoomIndex():Dynamic {
        return null;
    }

    public function _handleArrowMove():Dynamic {
        return null;
    }

    public function _handleEdit():Dynamic {
        return null;
    }

    public function _handleModes():Dynamic {
        return null;
    }

    public function _handleScroll():Dynamic {
        return null;
    }

    public function _handleUndo():Dynamic {
        return null;
    }

    public function _handleZoom():Dynamic {
        return null;
    }

    public function _stepSnapPreset():Dynamic {
        return null;
    }

    public function _stepZoomPreset():Dynamic {
        return null;
    }

    public function applyScrollLerp():Dynamic {
        return null;
    }

    public function applyZoomLerp():Dynamic {
        return null;
    }

    public function getSnapSizeSteps(steps:Dynamic):Dynamic {
        return null;
    }

    public function new() {}

    public function snapStep(steps:Dynamic, pos:Dynamic):Dynamic {
        return null;
    }

    public function update():Dynamic {
        return null;
    }

}
