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

    // 78.19：cancelSustainDrag 实证的拖拽态字段（官方在此法内清零）
    public var f20:Dynamic; // +0x20 拖拽目标音符
    public var f28:Bool;    // +0x28 拖拽中（与 f29 同一条 word 写入）
    public var f29:Bool;    // +0x29 拖拽已改脏
    public var f30:Float;   // +0x30 拖拽起点 step（updateSustainDrag 用 movsd 读）
    public var f38:Float;   // +0x38 拖拽起点的鼠标基准（delta − f38）
    public var f40:Float;   // +0x40 已应用的 step（0.0001 死区）

    // 77.47：簇 C 直写字段（官方 r12=sel 时就地访问）
    public var f48:Bool;    // +0x48 拖拽中
    public var f50:Float;   // +0x50
    public var f58:Int;     // +0x58
    public var f60:Float;   // +0x60 拖拽起点 step
    public var f68:Int;     // +0x68 拖拽起点 lane
    // 78.28：+0x70 = 构造器第 1 个参数（对象指针）；其 +0x220 是 Array（len@+0x10、base@+0x18）
    // 已定宿主 = editor.grid.GridNoteObject（该类 +0x220 就是 notes:Array<Dynamic>）
    public var f70:editor.grid.GridNoteObject;  // +0x70 网格（grid）

    public function cancelSustainDrag():Void {
        f28 = false; f29 = false;   // 171
        f20 = null;
        f30 = 0;
        f38 = 0;
        f40 = 0;                 // 177
    }

    public function clearSelection():Void {
        cur = null;
        count = 0;
        selected.resize(0);
    }

    // 77.47：0x1412c4c10 —— commitBoxSelect(grid, shiftDown:Bool)
    // 78.41：0x1412c4c10（1,547 B）——框选提交。S5 四读已证：lane×2 / step×2
    // 第一遍只落外框 + 判定骨架，用实测值定 S5 还差多少
    public function commitBoxSelect(box:Dynamic, shift:Bool):Dynamic {
        var b:Dynamic = box;
        var lo = Std.int(untyped b.x);          // S1 两次 Std.int
        var hi = Std.int(untyped b.y);
        untyped selected.resize(0);              // S2 先清空
        if (f70 != null) {
            var ns = f70.notes;                  // S3/S4
            var i = 0;
            while (i < ns.length) {
                var n = ns[i];
                ++i;
                if (n == null) continue;
                var l = untyped n.lane;          // 读 1
                if (l == null) continue;
                var ld:Float = l;
                var l2 = untyped n.lane;         // 读 2（官方不缓存）
                var st = untyped n.step;         // 读 3
                if (st == null) continue;
                var sd:Float = st;
                var s2 = untyped n.step;         // 读 4
                if (Std.int(ld) >= lo && Std.int(sd) <= hi) untyped selected.push(n);
            }
        }
        if (selected.length > 0) { cur = selected[0]; count = selected.length; }
        return null;
    }

    // 77.49：0x1412c5220 —— commitSustainDrag(grid, history, dirtyOwner)
    // 78.36：0x1412c5220（719 B）——(grid:Dynamic, history:Dynamic, dirtyOwner:Dynamic)；grid 官方入口未用（已在 f70）
    // 顺序：造记录 → HistoryController.push → 置脏 → cancelSustainDrag（行 0xa7，无条件）
    public function commitSustainDrag(_grid:Dynamic, history:Dynamic, target:Dynamic):Void {
        if (f29 && f20 != null) {                       // 0xa1 两次空检查
            var n:Dynamic = f20;
            var rec = { lane: untyped n.lane, step: untyped n.step, from: f30, to: untyped n.sustainSteps };
            untyped history.push(rec);                  // HistoryController.push
            untyped target.dirty = true;                // [arg2+0x10]=1
        }
        cancelSustainDrag();                            // 0xa7 无条件
    }

    // 78.30：官方 new（360 B，`0x1412c4480`）实体顺序 = 建数组→count→cur→f70=param1
    public function new(g:editor.grid.GridNoteObject):Void {
        selected = [];                 // 0x18 = new Array（call 0x140012560）
        count = 0;                     // 0x10
        cur = null;                    // 0x08
        f70 = g;                       // 0x1f 行：+0x70 = 构造器第 1 个形参
    }

    public function pruneInvalidSelections():Void {
        if (f70.notes.indexOf(cur) < 0) {          // 0x74 当前音符失效 → 清选区状态
            cur = null;
            count = 0;
            cancelSustainDrag();
        }
        var i = selected.length - 1;               // 0x77 倒序遍历
        while (i >= 0) {                           // 0x79
            if (f70.notes.indexOf(selected[i]) < 0) selected.splice(i, 1);  // 0x7a 逐个剔除
            --i;                                   // 0x7b
        }
    }

    public function selectAll():Void {
        selected.resize(0);                        // 69
        var arr = f70.notes;                       // +0x70 → +0x220
        var i = 0;                                 // 70
        while (i < arr.length) {                   // 70（官方是索引循环 + 基址累加，不是 for-in 迭代器）
            selected.push(arr[i]);
            ++i;
        }
        if (selected.length > 0) {                 // 72
            cur = selected[0];                     // 73
            count = 1;                             // 74
        }
    }

    // 78.38：0x1412c39d0（333 B）——两处落地写：[目标+0x08]=音符实体、[目标+0x10]=Std.int(part)
    public function selectNote(x:Dynamic, part:Int):Dynamic {
        cur = x;                 // +0x08
        count = part;            // +0x10
        return null;             // [sret]=0
    }

    // 78.35：0x1412c5cf0（731 B）——(note:Dynamic, pos:Float)
    public function startSustainDrag(note:Dynamic, pos:Float):Void {
        f30 = untyped note.sustainSteps;   // 0x86 起点 step（Dynamic 字段读，官方不缓存）
        f38 = pos;                         // 鼠标基准
        f40 = untyped note.sustainSteps;   // 0x87 再读一次
    }

    public function toggleInMultiSelection(x:Dynamic):Void {
        var i = selected.indexOf(x);                 // 51
        if (i >= 0) selected.splice(i, 1);           // 51 命中→移除
        else selected.push(x);                       // 55 未命中→追加
        if (selected.length > 0) {                   // 57
            cur = selected[selected.length - 1];      // 57
            count = 1;                               // 58
        } else {
            cur = null;                              // 63
            count = 0;
        }
    }

    // 78.34：0x1412c62b0（506 B）——(delta:Float, factor:Float, grid:GridNoteObject)
    public function updateSustainDrag(delta:Float, factor:Float, target:editor.grid.GridNoteObject):Void {
        if (!f28) return;                       // 0x8c 拖拽中
        if (f20 == null) return;                // 0x20 目标音符
        var ns = f30 + (delta - f38);           // 起点 + 位移
        if (ns < 0) ns = 0;
        if (!f29) {
            if (Math.abs(ns - f30) < Math.max(0.05, factor * 0.2)) return;  // 0x99 阈值
            f29 = true;
        }
        if (Math.abs(ns - f40) > 0.0001) {      // 0x9c 死区
            f40 = ns;
            target.setNoteSustainSteps(f20, target, ns);
        }
    }

}