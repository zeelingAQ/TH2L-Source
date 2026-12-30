package editor.controllers;

// 反编译骨架（自动生成）+ L3 第 1 批（1a：字段表 + 静态预设表）
// 字段偏移权威来源：refs/l3/InputController.fields.tsv 与 fields_by_method.tsv
// 宽度只认写入指令：+0x08 Wd=4B Int / +0x0c Wb=1B Bool / +0x10.. 为 8B 槽
// boot 是 hxcpp 生成的「类静态初始化」帧，不手写方法（否则会出现 2 个 boot 帧）

@:keep
class InputController {
    // 静态预设表：官方 boot 的 14 个 int 常量 = snap 步数预设（0x1419d5680 起 56 B）
    static var snapPresets:Array<Int> = [1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96, 192];

    // ---- 字段表：顺序 = 偏移顺序，不可乱；全部带初始化器（hxcpp 不对纯声明生成初值）----
    var f08:Int = 16;      // +0x08 官方 new: mov dword,16
    var f0c:Bool = true;   // +0x0c 官方 new: mov byte,1
    var f10:Float = 0.0;   // +0x10 zoom cur
    var f18:Float = 0.0;   // +0x18 zoom target
    var f20:Float = 0.0;   // +0x20
    var f28:Float = 0.0;   // +0x28 scroll cur
    var f30:Float = 0.0;   // +0x30 scroll target
    var f38:Float = 0.0;   // +0x38
    var f40:Int = 1;       // +0x40 官方 new: mov dword,1；_handleModes 里 (x+1)%3
    var f48:Dynamic = null;
    var f50:Dynamic = null;
    var f58:Dynamic = null;
    var f60:Bool = false;  // +0x60 与 +0x61 合成 mov word 写
    var f61:Bool = false;
    var f68:Dynamic = null;
    var f70:Dynamic = null;
    var f78:Dynamic = null;
    var f80:Dynamic = null;
    var f88:Dynamic = null;
    var f90:Dynamic = null;
    var f98:Dynamic = null;
    var fa0:Dynamic = null;
    var fa8:Float = 0.0;   // +0xa8 官方 new: movsd 0.0
    var fb0:Float = 0.0;   // +0xb0 官方 new: movsd 0.0
    var fb8:Int = 0;       // +0xb8 官方 new: mov dword
    var fc0:Float = 22.0;  // +0xc0 官方 new: movsd 22.0（zoom 平滑速度）
    var fc8:Float = 4.0;   // +0xc8 官方 new: movsd 4.0（scroll 平滑速度）
    var fd0:Dynamic = null;
    var fd8:Dynamic = null;
    var fe0:Dynamic = null;
    var fe8:Dynamic = null;
    var ff0:Dynamic = null;
    var ff8:Dynamic = null;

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

    public function new() {}

    // 1b: 官方 393 B —— round(pos * steps + 0.5) * (1.0/steps)
    public function snapStep(steps:Dynamic, pos:Dynamic):Float {
        var sz = 1.0 / steps;
        return Math.round(pos / sz + 0.5) * sz;
    }

    public function update():Dynamic {
        return null;
    }

}
