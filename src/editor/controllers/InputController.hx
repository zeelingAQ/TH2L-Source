package editor.controllers;

// 反编译骨架（自动生成）+ L3 第 1 批（1a：字段表 + 静态预设表）
// 字段偏移权威来源：refs/l3/InputController.fields.tsv 与 fields_by_method.tsv
// 宽度只认写入指令：+0x08 Wd=4B Int / +0x0c Wb=1B Bool / +0x10.. 为 8B 槽
// boot 是 hxcpp 生成的「类静态初始化」帧，不手写方法（否则会出现 2 个 boot 帧）

@:keep
class InputController {
    // 静态预设表：官方 boot 的 14 个 int 常量 = snap 步数预设（0x1419d5680 起 56 B）
    static var snapPresets:Array<Int> = [1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96, 192];

    // ---- 字段表：顺序 = 偏移顺序，不可乱；带初始化的槽 = 官方 new 里的常量/清零写 ----
    var f08:Int = 16;      // +0x08 mov dword,16
    var f0c:Bool = true;   // +0x0c mov byte,1
    var f10:Float = 1.0;   // +0x10 movabs 0x3ff0…（与 f18 共用一条 movabs）
    var f18:Float = 1.0;   // +0x18 同上
    var f20:Float = 0.0;   // +0x20 qword 0
    var f28:Float = 0.0;   // +0x28 qword 0（scroll cur）
    var f30:Float = 0.0;   // +0x30 由 new 末尾 f30 = f28 覆盖
    var f38:Float = 0.0;   // +0x38 qword 0
    var f40:Int = 1;       // +0x40 mov dword,1；(x+1)%3 三态索引
    var f48:Dynamic;       // +0x48 qword 0
    var f50:Dynamic;       // +0x50 qword 0
    var f58:Dynamic;       // +0x58 qword 0
    var f60:Bool = false;  // +0x60 与 +0x61 合成 mov word 0
    var f61:Bool = false;
    var f68:Dynamic;       // +0x68 ← new 参数1
    var f70:Dynamic;       // +0x70 ← 参数2
    var f78:Dynamic;       // +0x78 ← 参数3
    var f80:Dynamic;       // +0x80 ← 参数4
    var f88:Dynamic;       // +0x88 ← 参数5
    var f90:Dynamic;       // +0x90 ← 参数6
    var f98:Dynamic;       // +0x98 ← 参数7
    var fa0:Dynamic;       // +0xa0 ← 参数8（数组）
    var fa8:Float;         // +0xa8 = 参数8[0]（空则 0.0）
    var fb0:Float;         // +0xb0 = 参数8[len-1]（空则 0.0）
    var fb8:Int;           // +0xb8 ← 参数9（Int）
    var fc0:Float;         // +0xc0 ← ?zoomSpeed:Float = 22.0
    var fc8:Float;         // +0xc8 ← ?scrollSpeed:Float = 4.0
    var fd0:Dynamic;       // +0xd0 qword 0
    var fd8:Dynamic;       // +0xd8 qword 0
    var fe0:Dynamic;       // +0xe0 qword 0
    var fe8:Dynamic;       // +0xe8 qword 0
    var ff0:Dynamic;       // +0xf0 qword 0
    var ff8:Dynamic;       // +0xf8 qword 0

    // 官方 new 872 B：9 个必选参数 + 2 个 Optional Float（22.0 / 4.0 为默认值）
    // 前 3 个存 +0x68/+0x70/+0x78，后 4 个存 +0x80…+0x98，第 8 个（数组）存 +0xa0 并派生 +0xa8/+0xb0，
    // 第 9 个 Int 存 +0xb8；末尾 f30 = f28（scroll target 跟随 cur）
    public function new(a:Dynamic, b:Dynamic, c:Dynamic, d:Dynamic, e:Dynamic, f:Dynamic, g:Dynamic,
                        zoomLevels:Array<Float>, idx:Int, ?zoomSpeed:Float = 22.0, ?scrollSpeed:Float = 4.0) {
        f68 = a; f70 = b; f78 = c;
        f80 = d; f88 = e; f90 = f; f98 = g;
        fa0 = zoomLevels;   // Array 指针 8B，与官方 +0xa0 一致
        fb8 = idx;
        fa8 = zoomLevels[0];
        fb0 = zoomLevels[zoomLevels.length - 1];
        fc0 = zoomSpeed;
        fc8 = scrollSpeed;
        f30 = f28;
    }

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

    // 1b: 官方 457 B —— 指数平滑 + eps 二分 + 贴齐写回；Bool = 本次是否发生变化
    public function applyZoomLerp(dt:Float):Bool {
        var cur = f10;
        var target = f18;
        if (Math.abs(target - cur) <= 0.0001) return false;
        var f = 1 - Math.exp(-fc0 * dt);
        f = Math.min(Math.max(f, 0), 1);
        cur += (target - cur) * f;
        f10 = cur;
        if (Math.abs(target - f10) <= 0.0001) f10 = target;
        return true;
    }

    // 1b: 官方 314 B —— 1.0 / steps（steps 为装箱参数，读 [arg+8]）
    public function getSnapSizeSteps(steps:Dynamic):Float {
        return 1.0 / steps;
    }

    // 1b: 官方 393 B —— round(pos * steps + 0.5) * (1.0/steps)
    public function snapStep(steps:Dynamic, pos:Dynamic):Float {
        var sz = 1.0 / steps;
        return Math.round(pos / sz + 0.5) * sz;
    }

    public function update():Dynamic {
        return null;
    }

}
