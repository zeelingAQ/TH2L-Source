package editor.controllers;

import editor.grid.EditorGrid;
import editor.grid.GridNoteObject;
import flixel.FlxG;
import flixel.input.keyboard.FlxKey;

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
    var f38:Int = 0;       // +0x38 官方按 dword 读（mov 0x38(%r14),%eax）⇒ Int，%2 索引
    var f3c:Int = 0;       // +0x3c 77.51：_handleModes 177 (x+1)%3
    var f40:Int = 1;       // +0x40 mov dword,1；(x+1)%3 三态索引
    var f48:Float = 0.0;   // +0x48 update 里 movsd/comisd 递减 → Float
    var f50:Float = 0.0;   // +0x50 同上
    var f58:Float = 0.0;   // +0x58 同上
    var f60:Bool = false;  // +0x60 与 +0x61 合成 mov word 0
    var f61:Bool = false;
    var f68:EditorGrid;    // +0x68 ← 参数1（77.44：EditorGrid 已补字段表，_handleEdit 簇 A 直取 basePixelsPerStep/zoomY/scrollStep/laneCount/viewport）
    var f70:GridNoteObject; // +0x70 ← 参数2（77.41：官方 mov 0x70(%r13) 直取 + call 0x140a741b0 直调 ⇒ 强类型）
    var f78:SelectionController; // +0x78 ← 参数3（77.27：官方按 +0x18 直取选区数组 ⇒ 强类型类指针，非 Dynamic）
    var f80:Dynamic;       // +0x80 ← 参数4
    var f88:ClipboardController; // +0x88 ← 参数5（77.27：443 行是直接 call ClipboardController.copy ⇒ 强类型）
    var f90:Dynamic;       // +0x90 ← 参数6
    var f98:AudioController; // +0x98 ← 参数7（77.52：官方直调 0x141059150 togglePlayback ⇒ 静态类型 AudioController）
    var fa0:Array<Float>;  // +0xa0 ← 参数8（数组）——77.24 订正：官方元素访问是 movsd (%rax,%rsi,8) 直取 + movslq 0x10 取长度 ⇒ Array<Float>，非 Dynamic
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
    // 77.72：官方 12 参实测（rdx→+0x68, r8→+0x70, r9→+0x78, 栈 0xb0→+0x80, 0xb8→+0x88,
    // 0xc0→+0x90, 0xc8→+0x98, 0xd0→+0xa0, 0xd8→+0xb8(Int), xmm6→+0xb0(Float),
    // 栈 0xe0→+0xc0 可选(默认 22.0), 0xe8→+0xc8 可选(默认 4.0)）
    public function new(a:Dynamic, b:Dynamic, c:Dynamic, d:Dynamic, e:Dynamic, f:Dynamic, g:Dynamic,
                        zoomLevels:Array<Float>, zoom:Float, idx:Int,
                        ?zoomSpeed:Float = 22.0, ?scrollSpeed:Float = 4.0) {
        f68 = a; f70 = b; f78 = c;
        f80 = d; f88 = e; f90 = f; f98 = g;
        fa0 = zoomLevels;   // +0xa0 Array 指针 8B
        fb8 = idx;          // 栈 0xd8 → +0xb8（Int，32 位 mov %eax）
        fa8 = zoomLevels.length > 0 ? zoomLevels[0] : 0.0;   // 0x52：cmpl $0,0x10(%rax) 判长度
        fb0 = zoom;         // +0xb0 = xmm6（第 1 个 Float 形参原值）
        fc0 = zoomSpeed;
        fc8 = scrollSpeed;
        f30 = f28;
    }

    // 行 434–454：把选区里每个音符沿 +4.0 步（1 拍）复制一份
    // 435  if (f78.selected.length == 0) return null;   off = 4.0
    // 437  out = []        438 for (i in 0...len)      440 读 step/lane/sustainSteps（Dynamic 按名）
    // 441  out.push({...})  452 写回三件套            453/454 收尾
    public function _duplicate():Dynamic {
        if (f78.selected.length == 0) return null;   // 435
        var off = 4.0;                               // 435
        var out:Array<Dynamic> = [];                 // 437
        for (i in 0...f78.selected.length) {         // 438
            out.push(f78.selected[i]);               // 441 第一遍只收集原元素（官方 %rbx 取自元素槽）
        }
        f88.copy(f78.selected);                      // 443 送进剪贴板
        // 449: f78.<+0x10 Int> = 1 —— 选区状态字段（与 +0x18 数组不同槽）
        f78.count = 1;
        var out2:Array<Dynamic> = [];                // 451 第二个容器
        for (j in 0...out.length) {                  // 452 第二遍：索引循环（官方是 r13d 索引 + cmp 0x10(%rsi)）
            var o2:Dynamic = out[j];
            out2.push({ step: o2.step + off, lane: o2.lane, sustainSteps: o2.sustainSteps });
        }
        HistoryController.push(f80, out2);           // 453 交历史（真身 (editor, entry)）
        untyped { f90.dirty = true; }                // 454 置脏标
        return out2;                                 // 收尾返回值
    }

    // 77.22: 官方 580 B（0x140fe27a0–0x140fe29e0）行号锚点 483/485/488
    //   best 初值 = +inf（.data 0x141f0a1c8 = 0x7ff0000000000000）；abs 掩码 0x1417fcd00 ⇒ Math.abs
    //   483: n = fa0.length；485: while (i<n) { d = |fa0[i]-z|; if (d<best) { best=d; idx=i; } i++; }
    //   注意：官方在段内做了两次比较（xmm6 新 best / xmm7 旧 best），源码就是一条 if
    public function _findNearestZoomIndex(z:Float):Int {
        var idx:Int = 0;
        var best:Float = Math.POSITIVE_INFINITY;
        var n:Int = fa0.length;
        var i:Int = 0;
        while (i < n) {
            var d:Float = Math.abs(fa0[i] - z);
            if (d < best) {
                best = d;
                idx = i;
            }
            i++;
        }
        return idx;
    }

    // 77.30–77.36: 官方 5810 B —— 上下方向键整体位移选中音符，两遍式（先全删再全插）
    //   386 门禁 CONTROL||SHIFT → 389 d=0/step=16.0/f08 → 391 UP:d=-step 392 DOWN:d=+step
    //   393 d==0 return → 399/400 min 扫描(+inf 哨兵) → 402 if(min+d<0)d=-min; |d|<1e-4 return
    //   405 out=[] 406 遍历选区读 .step → 409 记录{sustainSteps,oldStep,oldLane,newStep,newLane}
    //   412/413 第一遍 removeNoteAt(lane,oldStep)  414/415 第二遍 addNoteAt(n,newLane,newStep)
    //   416 push 历史 417 置脏 420 selected.resize(0) 421–424 findNoteAt 回填 426–429 收尾
    public function _handleArrowMove():Void {
        var st = cast f08;
        if (untyped FlxG.keys.checkStatusUnsafe(FlxKey.CONTROL, st)
            || untyped FlxG.keys.checkStatusUnsafe(FlxKey.SHIFT, st))
            return;                                                   // 386
        var d:Float = 0.0;                                            // 389
        var step:Float = 16.0 / f08;
        if (untyped FlxG.keys.checkStatusUnsafe(FlxKey.UP, st))
            d = -step;                                                // 391
        if (untyped FlxG.keys.checkStatusUnsafe(FlxKey.DOWN, st))
            d = step;                                                 // 392
        if (d == 0)
            return;                                                   // 393
        if (d < 0) {
            var minStep:Float = Math.POSITIVE_INFINITY;               // 399
            for (o in f78.selected) {
                var s:Float = untyped o.step;                         // 400
                if (minStep > s) minStep = s;
            }
            if (minStep + d < 0)
                d = -minStep;                                         // 402
        }
        if (Math.abs(d) < 0.0001)
            return;
        var out:Array<Dynamic> = [];                                  // 405
        for (o in f78.selected) {                                     // 406
            var os:Float = untyped o.step;
            out.push({                                                // 409
                sustainSteps: untyped o.sustainSteps,
                oldStep: os,
                oldLane: untyped o.lane,
                newStep: os + d,
                newLane: untyped o.lane
            });
        }
        var g:GridNoteObject = f70;   // 77.41：官方是字段直取，没有 .grid 按名链
        for (rec in out)
            g.removeNoteAt(untyped rec.oldLane, untyped rec.oldStep);  // 413
        for (rec in out)
            g.addNoteAt(rec, untyped rec.newLane, untyped rec.newStep, null); // 415
        HistoryController.push(f80, out);                              // 416
        untyped f90.dirty = true;                                      // 417
        f78.selected.resize(0);                                        // 420
        for (rec in out)
            f78.selected.push(g.findNoteAt(rec, untyped rec.newLane, untyped rec.newStep)); // 421–424
        if (f78.selected.length <= 0)
            return;                                                    // 426
        f78.cur = f78.selected[0];                                     // 428
        f78.count = 1;                                                 // 429
    }

    public function _handleEdit(dt:Float):Void {
        // L3：_handleEdit 官方 9,436 B / 2,080 条；本段先落簇 A 的 209–215（命中→纵向换算→量化→screenToLane）
        var mx = FlxG.mouse.x;   // 209
        var my = FlxG.mouse.y;   // 210
        var hit = mx >= f68.viewport.x   // 211
            && mx < f68.viewport.x + f68.laneCount * f68.laneWidth
            && my >= f68.viewport.y
            && my < f68.viewport.y - f68.viewport.strumLineY;
        var h = f68.zoomY * f68.basePixelsPerStep;   // 212
        var raw = f68.scrollStep;
        if (h > 0) raw = (my - (f68.viewport.y - f68.viewport.strumLineY)) / h + f68.scrollStep;
        var step = 16.0 / (f08 : Float);   // 213
        var q = Math.floor(raw / step + 0.5);
        var s = q * step;
        if (f0c) s = Math.max(0, s);
        if (s < 0) s = 0;
        var out = false;   // 215
        var lane = f68.screenToLane(mx, out);
        var note:Dynamic = null;   // 217
        var lane2 = lane;
        var inLane = false;
        if (hit) {
            var hh:Dynamic = f70.hitTestScreen(mx, my, out);
            note = hh.note;
            lane2 = (note.lane : Int);   // 218
            inLane = lane2 >= 0;
        }
        f78.pruneInvalidSelections();   // 221
        if (untyped FlxG.mouse._rightButton.current == 2) {   // 224 右键：删音符
            if (note == null) {
                f78.clearSelection();   // 236
            } else {
                var ss:Dynamic = note.sustainSteps;   // 228
                var cnt:Float = 0;
                if (ss != null) cnt = ss.length;
                var st:Float = note.step;
                f80.push({ lane: lane2, step: st, sustainSteps: cnt });   // 229
                if (f78.cur == note) f78.clearSelection();   // 230
                f70.removeNote(note);   // 231
                untyped { f90.dirty = true; }   // 232
            }
        }
        f78.cancelSustainDrag();   // 238
        var st = cast f08;   // 键状态引用（与 _handleArrowMove 同 idiom）
        if (untyped FlxG.mouse._leftButton.current == 2 && inLane) {   // 242 左键 + 命中纵向/横向
            if (note == null) {   // 244
                if (!f78.f48) {   // 276 非拖拽中
                    if (inLane) {   // 279
                        f78.f48 = true;
                        f78.f50 = s;      // 280
                        f78.f58 = lane;   // 281
                        f78.f60 = s;      // 282
                        f78.f68 = lane;   // 283
                    } else {
                        var found:Dynamic = f70.findNoteAt(lane, s, out);   // 288
                        if (found != null) {
                            f78.selectNote(found, 1);   // 289
                            f78.selected.resize(0);     // 290
                            f78.selected.push(found);   // 291
                            f78.startSustainDrag(found, s);   // 292
                        }
                    }
                }
            } else if (untyped FlxG.keys.checkStatusUnsafe(FlxKey.SHIFT, st)) {
                f78.toggleInMultiSelection(note);   // 249
            } else {
                f78.selectNote(note, (note.part : Int));   // 253
                if (f78.selected.indexOf(note) < 0) {      // 254
                    f78.selected.resize(0);                // 256
                    f78.selected.push(note);               // 259
                    f78.startSustainDrag(note, s);         // 262
                }
            }
        }
        if (untyped FlxG.mouse._leftButton.current == 1
            || untyped FlxG.mouse._leftButton.current == 2) {   // 302 左键按下/刚按下
            if (f78.f48) {   // 304 拖拽中
                f78.f60 = s;     // 305 记 step
                f78.f68 = lane;  // 306 记 lane
            }
        }
        if (untyped FlxG.mouse._leftButton.current == -1 && f78.f48) {   // 309 松手
            var shiftDown = untyped FlxG.keys.checkStatusUnsafe(FlxKey.SHIFT, st);   // 311
            f78.commitBoxSelect(f68, shiftDown);
        }
        if (untyped FlxG.mouse._leftButton.current == -1) {   // 322 松手提交延音拖拽
            f78.commitSustainDrag(f70, f80, f90);             // 324 grid / history / dirtyOwner
        }
        if (untyped FlxG.keys.checkStatusUnsafe(0x2e, st)     // 326 DELETE
            || untyped FlxG.keys.checkStatusUnsafe(0x8, st)) {  // 328 BACKSPACE
            if (f78.selected.length > 0) {   // 330
                var arr:Array<Dynamic> = [];   // 331
                for (i in 0...f78.selected.length) {   // 332
                    var o:Dynamic = f78.selected[i];   // 333
                    var stp:Float = (o.step : Float);
                    var ln:Int = (o.lane : Int);
                    var ss:Array<Dynamic> = (o.sustainSteps : Array<Dynamic>);
                    arr.push({ step: stp, lane: ln, sustainSteps: ss });   // 333 匿名对象 + 数组追加
                    f70.removeNote(o);   // 334 逐个删音符
                }
                f80.push(arr);   // 335 整批入历史（官方 0x1403e3680 建条目，属构造族，暂以数组占位）
                untyped { f90.dirty = true; }   // 336
                f78.clearSelection();   // 337
                if (untyped FlxG.keys.checkStatusUnsafe(0x11, st)) {   // 338 CONTROL
                    if (untyped FlxG.keys.checkStatusUnsafe(0x41, st)) f78.selectAll();          // 342 'A'
                    if (untyped FlxG.keys.checkStatusUnsafe(0x43, st)) f88.copy(f78.selected);   // 344 'C'
                    if (untyped FlxG.keys.checkStatusUnsafe(0x58, st))                           // 346 'X'
                        f88.cut(f78.selected, f70, f80, f90);   // 四参：选区 / grid / 历史 / 置脏宿主
                    if (untyped FlxG.keys.checkStatusUnsafe(0x56, st) && !out && f78.cur != null) {   // 350 'V'
                        var stp2:Float = untyped f78.cur.step;   // 351
                        var arr3:Array<Dynamic> = f88.paste(stp2, f70, f80, f90);   // 352 四参
                        f78.selected.resize(0);   // 353
                        for (k in 0...arr3.length) f78.selected.push(arr3[k]);   // 354 贴入后重新选中
                        if (f78.selected.length > 0) {   // 355
                            f78.cur = f78.selected[0];   // 356
                            f78.count = 1;              // 357
                        }
                    }
                    if (untyped FlxG.keys.checkStatusUnsafe(0x44, st)) _duplicate();   // 359 'D'
                }
            }
        }
    }

    public function _handleModes():Void {
        // 77.51：官方 9,056 B / 30 条语句 / 行锚点槽 0x30(rsp)
        // 78.15：keys 访问形态勘定——官方是 FlxG.keys.<list>.check(k)（FlxBaseKeyList.check 是 inline private，
        //   内联后 = keyManager.checkStatusUnsafe(k, list.status)）；list 取 +0x18=pressed / +0x20=justPressed，
        //   实测 19 处 justPressed + 9 处 pressed（CONTROL/SHIFT 恒 pressed，字母/方向/功能键恒 justPressed）
        if (untyped FlxG.keys.justPressed.check(0x58)) { f38 = (f38 + 1) % 2; f48 = 0.2; }   // 175 'X'
        if (untyped FlxG.keys.justPressed.check(0x70)) { f40 = (f40 + 1) % 3; f48 = 0.2; }   // 176 'p'
        if (untyped FlxG.keys.justPressed.check(0x48)) { f3c = (f3c + 1) % 3; f48 = 0.2; }   // 177 'H'
        if (untyped FlxG.keys.justPressed.check(0x43) && !untyped FlxG.keys.pressed.check(0x11))   // 178 'C' 且非 CONTROL
            f0c = !f0c;
        if (untyped FlxG.keys.justPressed.check(0x42)) { f60 = !f60; f50 = 0.2; }             // 179 'B'
        if (untyped FlxG.keys.justPressed.check(0x47)) { f61 = !f61; f58 = 0.2; }             // 180 'G'
        if (untyped FlxG.keys.justPressed.check(FlxKey.LEFT)) _stepSnapPreset(-1);            // 183
        if (untyped FlxG.keys.justPressed.check(FlxKey.RIGHT)) _stepSnapPreset(1);            // 184
        if (untyped FlxG.keys.justPressed.check(0x20)) f98.togglePlayback();                  // 187 SPACE
        if (untyped FlxG.keys.justPressed.check(0x4d) && !untyped FlxG.keys.pressed.check(0x11)) {   // 188 'M'
            f98.f4b = !f98.f4b;
            f48 = 0.15;
        }
        if (untyped FlxG.keys.justPressed.check(0x4e) && !untyped FlxG.keys.pressed.check(0x11)) {   // 189 'N'
            f98.f58 = !f98.f58;
            f48 = 0.15;
        }
        var ctrl:Bool = untyped FlxG.keys.pressed.check(0x11);   // 192 门：CONTROL
        if (ctrl && untyped FlxG.keys.pressed.check(0x10)) {     // 192 门：SHIFT
            if (untyped FlxG.keys.justPressed.check(0x26)) f98.setPlaybackRate(f98.f20 + 0.25);   // 194 UP
            if (untyped FlxG.keys.justPressed.check(0x28)) f98.setPlaybackRate(f98.f20 - 0.25);   // 195 DOWN
        }
        // 190 / 199–204：六槽是 **Dynamic 函数值**（0x141693810 实证 = hx::Object 的「1 实参 → 包成
        //   1 元数组转调 __Run(Array)」默认适配器），`rcx=[r14+槽]; rax=[rcx]; rdx=&实参槽; call [rax+0xf0]`
        //   ⇒ Haxe 写法就是「字段当函数调」，空检查由 hxcpp 自动插入
        if (untyped FlxG.keys.justPressed.check(0x56) && !untyped FlxG.keys.pressed.check(0x11)) {   // 190 'V'
            if (fe0 != null) fe0(null);                                            // +0xe0
            f48 = 0.15;
        }
        if (untyped FlxG.keys.pressed.check(0x11) && untyped FlxG.keys.justPressed.check(0x4f)) {    // 199 CTRL+O
            if (fe8 != null) fe8(null);                                            // +0xe8
        }
        if (untyped FlxG.keys.pressed.check(0x11) && untyped FlxG.keys.justPressed.check(0x53)
            && untyped FlxG.keys.pressed.check(0x10)) {                                                    // 200 CTRL+S+SHIFT
            if (ff0 != null) ff0(null);                                            // +0xf0
        }
        if (untyped FlxG.keys.justPressed.check(0x0d)) {                                                       // 202 ENTER
            if (ff8 != null) ff8(null);                                            // +0xf8
        }
        if (untyped FlxG.keys.justPressed.check(0x1b)) {                                                       // 203 ESCAPE
            if (fd0 != null) fd0(null);                                            // +0xd0
        }
        if (untyped FlxG.keys.pressed.check(0x11) && untyped FlxG.keys.justPressed.check(0x52)) {      // 204 CTRL+R
            if (fd8 != null) fd8(null);                                            // +0xd8
        }
    }

    // 77.17: 官方 2283 B —— 五段逐条反汇编翻译（141/144/145/152/157）
    // 141: step = (SHIFT?4.0:1.0) * 24.0 / max(0.0001, f10)
    // 144: W && !CONTROL ⇒ acc -= step*dt   145: S && !CONTROL ⇒ acc += step*dt
    //      |acc|>eps ⇒ f28 = f30 = f28+acc（官方 movups 16B 双写）
    // 152/157: wheel!=0 && !CONTROL ⇒ s=step/12*fc8；|f30-f28|<=eps ⇒ f30=f28；f30 -= wheel*s
    public function _handleScroll(dt:Float):Void {
                var shift:Bool = untyped FlxG.keys.pressed.check(FlxKey.SHIFT);
        var step = (shift ? 4.0 : 1.0) * 24.0 / Math.max(0.0001, f10);
        var acc = 0.0;
        var wDown:Bool = untyped FlxG.keys.pressed.check(FlxKey.W);
        var ctrl:Bool = untyped FlxG.keys.pressed.check(FlxKey.CONTROL);
        if (wDown && !ctrl)
            acc -= step * dt;
        var sDown:Bool = untyped FlxG.keys.pressed.check(FlxKey.S);
        if (sDown && !ctrl)
            acc += step * dt;
        if (Math.abs(acc) > 0.0001) {
            var v = f28 + acc;
            f28 = v;
            f30 = v;
        }
        var w:Int = FlxG.mouse.wheel;
        var ctrl2:Bool = untyped FlxG.keys.pressed.check(FlxKey.CONTROL);
        if (w != 0 && !ctrl2) {
            var s = step / 12.0 * fc8;
            if (Math.abs(f30 - f28) <= 0.0001) f30 = f28;
            f30 -= w * s;
        }
    }

    // 77.18: 官方 1754 B —— CONTROL 门控（否 ⇒ 早 return）→ Z 门控 → SHIFT 分叉 redo/undo
    // 行 372: f90 的 +0x10 Bool 置 true（脏标记）  行 373: f78.clearSelection()
    public function _handleUndo():Void {
        if (!untyped FlxG.keys.pressed.check(FlxKey.CONTROL))    // 358 CONTROL 门（pressed）
            return;
        if (untyped FlxG.keys.justPressed.check(FlxKey.Z)) {
            if (untyped FlxG.keys.pressed.check(FlxKey.SHIFT))
                HistoryController.redo(f70);
            else
                HistoryController.undo(f70);
            untyped f90.dirty = true;                                 // 372
            f78.clearSelection();                                     // 373
        }
        else if (untyped FlxG.keys.justPressed.check(FlxKey.Y)) {     // 375 Y 也走 redo
            HistoryController.redo(f70);                              // 377
            untyped f90.dirty = true;                                 // 378
            f78.clearSelection();                                     // 379
        }
    }

    // 77.20: 官方 1752 B —— 结构（行号锚点 162 / 166 / 167 / 169 / 170）
    //   gate: wheel != 0 && CONTROL（跳过目标 0x140fe9d29 = 行 169 —— Q/E 在 gate 外，恒判定）
    //   162: factor = SHIFT ? 1.06 : 1.12；z = pow(factor, wheel) * f18
    //   166: clamp fa8 .. fb0（两次 seta，先下限后上限），结果写 f18
    //   167: f20 = (Float) wheelObj.<+0x14 Int>（movd/cvtd2pd/movsd，非 z！旧版 f20 = z 已订正）
    //   169: Q(_stepZoomPreset(-1))；170: E(_stepZoomPreset(+1))
    public function _handleZoom():Void {
        var w:Int = FlxG.mouse.wheel;
        if (w != 0 && untyped FlxG.keys.pressed.check(FlxKey.CONTROL)) {
            var factor = untyped FlxG.keys.pressed.check(FlxKey.SHIFT) ? 1.06 : 1.12;
            var z = Math.pow(factor, w) * f18;
            if (fa8 > z) z = fa8;
            if (z > fb0) z = fb0;
            f18 = z;
            f20 = w;
        }
        if (untyped FlxG.keys.justPressed.check(FlxKey.Q)) _stepZoomPreset(-1);
        if (untyped FlxG.keys.justPressed.check(FlxKey.E)) _stepZoomPreset(1);
    }

    // 77.23: 官方 744 B（0x140fe9fb0–0x140fea298）行号锚点 469/471/474/475/476
    //   序言 mov %rcx,%rsi ⇒ 后面 0x8(%rsi)/0x48(%rsi) 都是 this 字段：+0x08 Int（=f08 网格预设枚举）、+0x48 Float
    //   469: 扫 static snapPresets:Array<Int>（全局槽 0x141f791d0，元素 4 字节）与 f08 求最近下标，best=+inf
    //   474: idx = Std.int(Math.min(Math.max(0, idx+dir), len-1))（maxsd 先行，再与 len-1 comisd）
    //   475: f08 = snapPresets[idx]；476: f48 = 0.15（movabs 0x3fc3333333333333）
    // 78.13: 官方 700 B（0x140fe9fb0–0x140fea27c）行 469/471/474(×4)/475/476
    //   469: snapPresets 静态数组惰性初始化守卫（[rip] + test/jne）
    //   471: |snapPresets[i] - f08| 走 cvtdq2pd + andps 绝对掩码，tracking 用 cmovbe
    //   474: idx+dir → cvtdq2pd → maxsd(0) → 与装箱的 (len-1) 做 comisd/seta → Std.int
    //   475: f08 = snapPresets[idx]（越界 jae）  476: f48 = 0.15（movabs 0x3fc3333333333333）
    public function _stepSnapPreset(dir:Int):Void {
        var idx:Int = 0;
        var best:Float = Math.POSITIVE_INFINITY;
        var n:Int = snapPresets.length;
        var i:Int = 0;
        while (i < n) {
            var d:Float = Math.abs(snapPresets[i] - f08);
            if (d < best) {
                best = d;
                idx = i;
            }
            i++;
        }
        var lim:Dynamic = snapPresets.length - 1;                 // 474 官方把 len-1 装箱
        untyped {
            idx = Std.int(Math.max(0, idx + dir));                // 474 maxsd
            if (idx > lim) idx = lim;                             // 474 comisd/seta
        }
        f08 = snapPresets[idx];                                   // 475
        f48 = 0.15;                                               // 476
    }

    // 77.21: 官方 680 B（0x140fea2a0–0x140fea548）行号锚点 459/460/461/462
    //   459: i = dir + _findNearestZoomIndex(f18)（0x140fe27a0，lea (%rsi,%rax,1)）
    //   460: i 先夹负（jns 否则 0）再夹上限 n-1（__ToDouble 比 len-1，Dynamic）
    //   461: i = floor(i)；f18 = fa0[i]（fa0 是 Dynamic ⇒ 动态取下标 + 越界判 jae）
    //   462: f20 = (double) wheelObj.<+0x14 Int>（与 _handleZoom 167 同一形态）
    public function _stepZoomPreset(dir:Int):Void {
        var i:Int = dir + _findNearestZoomIndex(f18);            // 459 lea (%rsi,%rax,1)
        var lim:Dynamic = fa0.length - 1;                        // 460 官方把 len-1 装箱（0x14169aba0），比较走 __ToDouble
        untyped {
            if (i < 0) i = 0;                                    // 460 jns → 否则 0.0
            if (i > lim) i = lim;                                // 460 comisd/seta 上限夹
        }
        f18 = fa0[Std.int(i)];                                   // 461 Std.int(0x14069d790) → movsd (%rax,%rbx,8)
        f20 = FlxG.mouse.wheel;                                  // 462 (double) wheelObj.<+0x14>
    }

    // 1c: 官方 412 B —— 与 applyZoomLerp 同公式，字段对 +0x28/+0x30，速度共用 +0xc0；**返回 Void**（官方无置位返回）
    // 官方形态：speed 取负 → *dt → exp → 1-e → clamp[0,1] → 之后才加载 cur/target（45 B 差的来源）
    public function applyScrollLerp(dt:Float):Void {
        var f = 1 - Math.exp(-fc0 * dt);
        f = Math.min(Math.max(f, 0), 1);
        var target = f30;
        var cur = f28;
        var d = target - cur;
        if (Math.abs(d) <= 0.0001) return;
        var nc = cur + d * f;
        f28 = nc;
        if (Math.abs(target - nc) <= 0.0001) f28 = target;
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

    // 1c: 官方 477 B —— 顺序固定：_handleScroll(dt) → _handleZoom → _handleModes → _handleEdit(dt) → _handleUndo → _handleArrowMove
    // 尾部三个 Float 倒计时 +0x48/+0x50/+0x58：>0 才减 dt，减到负则贴 0
    public function update(dt:Float):Void {
        _handleScroll(dt);
        _handleZoom();
        _handleModes();
        _handleEdit(dt);
        _handleUndo();
        _handleArrowMove();
        if (f48 > 0) {
            var v = f48 - dt;
            f48 = (v > 0) ? v : 0;
        }
        if (f50 > 0) {
            var v = f50 - dt;
            f50 = (v > 0) ? v : 0;
        }
        if (f58 > 0) {
            var v = f58 - dt;
            f58 = (v > 0) ? v : 0;
        }
    }

}
