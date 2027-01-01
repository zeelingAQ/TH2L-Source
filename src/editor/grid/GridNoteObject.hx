package editor.grid;

import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import openfl.geom.Rectangle;
import backend.assets.AtlasLoader;

// 反编译骨架（自动生成）：类名与 40 个方法名取自官方 FreakEngine.exe 的反射字符串，
// 方法体/参数/返回类型未知。本轮目标仅为「结构接线」：类进产物、方法进 StackFrame，
// 方法体是空桩（return null），不代表行为已对齐；行为对齐属 L3 反编译阶段。
// 对应清单：refs/exe_names_official.txt / work/missing_classes_methods.tsv

@:keep
// 77.63：官方 new 内 call 0x1402b8380 = FlxTypedSpriteGroup.new ⇒ 本类继承 flixel.group.FlxSpriteGroup
class GridNoteObject extends FlxSpriteGroup {
    // 77.80：**字段必须按官方偏移声明**（hxcpp 按声明序排 8 字节槽，Int 占 4、Bool 占 1）。
    // 官方实测偏移：f218@0x218、notes@0x220、f238(Float)@0x238、atlas@0x260、
    // 三池@0x268/0x270/0x278、f280(Int)@0x280、f284(Int)@0x284、f288(Bool)@0x288。
    // 旧顺序（notes,f288,f218,…）把 f288 排到了 0x238、f280 排到 0x260，与官方整段错位 —— 这是
    // markDirty 146% / getHeadStepSpan 136% 被判「只能用 untyped 按名访问」的真因。
    public var f218:EditorGrid;        // +0x218 = EditorGrid（ctor 第 1 个形参）
    public var notes:Array<Dynamic>;   // +0x220（new 行 0x25 建数组）
    public var f228:Float;             // +0x228 **Float = 1.0**（77.87 new 里 movabs 0x3ff0000000000000）
    public var f230:Float;             // +0x230 **Float = 0.24**（0x3fceb851eb851eb8，体宽比例）
    public var f238:Float;             // +0x238 **Float = 4.0**（0x4010000000000000，handle 高下界）
    public var f240:Float;             // +0x240 **Float = 1.0**（体高下界）
    public var f248:Bool;              // +0x248 Bool = false（new 里 mov WORD [rdi+0x248],0 一次清 2 字节）
    public var f249:Bool;              // +0x249 Bool = false（同上；needsRefresh 与 f2d4 比对）
    public var f250:Map<String,Int>;   // +0x250 = defaultDirectionOffsetsX()（new 行 0x4c）
    public var f258:Map<String,Int>;   // +0x258 = defaultDirectionOffsetsY()（new 行 0x4d）
    public var f260:Dynamic;           // +0x260 note atlas（loadNoteAtlas 落 +0x260）
    public var f268:Array<FlxSprite>;  // +0x268 note 精灵池（new 行 0x32）
    public var f270:Array<FlxSprite>;  // +0x270 sustain-body 精灵池（0x33）
    public var f278:Array<FlxSprite>;  // +0x278 sustain-handle 精灵池（0x34）
    public var f280:Int;               // +0x280 已分配数（ensurePoolCapacity 循环变量）
    public var f284:Int;               // +0x284 draw 上界
    public var f288:Bool;              // +0x288 置脏标志（new 里置 true）
    // —— 以下 0x290–0x2e8 由 77.87 的 new 反读新增 ——
    public var f290:Float;             // +0x290 **Float = NaN**（0x141f0a1b0）
    public var f298:Float;             // +0x298 **Float = NaN**
    public var f2a0:Float;             // +0x2a0 **Float = NaN**
    public var f2a8:Float;             // +0x2a8 **Float = NaN**
    public var f2b0:Int;               // +0x2b0 Int = -1
    public var f2b4:Int;               // +0x2b4 Int = -1（与 0x2b8 一起被一条 qword -1 写）
    public var f2b8:Int;               // +0x2b8 Int = -1
    public var f2c0:Float;             // +0x2c0 **Float = NaN**
    public var f2c8:Float;             // +0x2c8 **Float = NaN**
    public var f2d0:Int;               // +0x2d0 Int = -1
    public var f2d4:Bool;              // +0x2d4 Bool = false（movb 0）
    public var f2d8:Rectangle;         // +0x2d8 **缓存矩形 #1**（refreshVisuals 里作 computeHeadRect 的出参槽，行 0xf8）
    public var f2e0:Rectangle;         // +0x2e0 **缓存矩形 #2**（作 computeSustainBodyRect 出参，行 0xfd）
    public var f2e8:Rectangle;         // +0x2e8 **缓存矩形 #3**（作 computeSustainHandleRect 出参）
    // notes 见上：+0x220，Array（len 在 +0x10、元素基址在 +0x18）

    public function _lowerBoundStep(step:Float):Int {        // 官方 672 B / 行 389-396
        var lo:Int = 0;                                  // 389（0x185）
        var hi:Int = notes.length;                       // 390（读 +0x220 的 +0x10 长度）
        while (lo < hi) {                                // 393（0x189）
            var mid:Int = (lo + hi) >> 1;
            if (notes[mid].step < step) lo = mid + 1;    // comisd + seta + cmove 双向选择
            else hi = mid;
        }
        return lo;                                        // 396（0x18c）
    }

    public function addNoteAt(o:Dynamic, lane:Int, step:Float, extra:Dynamic, ?sustainSteps:Dynamic):Dynamic {
        // 官方 1,232 B / 行 115-127；形参：arg1=输出槽(rdx)、arg2=lane(r8d)、arg3=step(xmm3)、arg5=sustainSteps(栈上 Dynamic，null→box 0)
        var st:Float = normalizeStep(step);                  // 115（0x73）官方内联 isNaN/负值归零
        var found:Dynamic = findNoteAt(lane, st);            // 116（0x74）
        if (found != null) return found;                     // 117（0x75）
        var nn:Dynamic = {                                   // 119  0x140017530 Anon create(3)：step@0x30 / sustainSteps@0x58 / lane@0x80
            step: st,
            lane: lane,
            sustainSteps: (sustainSteps == null ? 0 : sustainSteps)
        };
        var idx:Int = (_lowerBoundStep(st) : Int);           // 122（0x7a）
        notes.insert(idx, nn);                               // 123（0x7b）clamp → 0x141688580 → 扩容 → 存元素
        f288 = true;                                        // 125
        return nn;                                           // 127（0x7f）
    }

    public function boot():Dynamic {
        return null;
    }

    public function clearNotes():Dynamic {                 // 官方 416 B / 行 109-110
        notes.resize(0);                                   // 109（0x6d）hxcpp resize 内联：GetElementSize×length → memset 0 → length=0
        f288 = true;                                      // 110（0x6e）movb $1,0x288
        return null;
    }

    public function computeHeadRect(note:Dynamic, lane:Int, scale:Float, out:Rectangle):Rectangle {   // 官方 3,283 B / 827 条 / 行 518-544
        var vx:Float = this.f218.viewport.x;               // 0x206（518）HXCPP_CHECK_POINTER(this.f218)
        var vw:Int = Std.int(this.f218.viewport.width);    // 0x207（519）tag 3/4/5/0 → Int
        var ln:Int = note.lane;                            // 0x208（520）
        var lw:Float = this.f218.laneWidth;                // 0x209（521）[grid+0x238]
        var y1:Float = this.f218.viewport.y + this.f218.viewport.strumLineY + (note.step - this.f218.scrollStep) * this.f218.basePixelsPerStep * this.f218.zoomY;   // 0x20a（522）
        var eps:Float = 16.0 / this.f218.snapDivision;     // 0x20b（523）16.0 / [grid+0x25c]
        var y2:Float = this.f218.viewport.y + this.f218.viewport.strumLineY + (note.step + eps - this.f218.scrollStep) * this.f218.basePixelsPerStep * this.f218.zoomY;   // （524-526）
        var yTop:Float = Math.min(y1, y2);
        var yBot:Float = Math.max(y1, y2);
        var mid:Int = Std.int(this.f218.laneCount * 0.5);  // 0x20f（527）NaN/奇数 → -1
        var isMid:Int = (ln == mid) ? 1 : 0;               // 0x210（528）
        var x:Float = vx + ln * lw + (isMid + 1) + scale;
        var w:Float = lw - (isMid + 1) - 2 * scale;
        if (w < 1.0) w = 1.0;                              // 宽下界 1.0
        var y:Float = yTop + 1.0 + scale;
        var h:Float = yBot - (yTop + 1.0) - 2 * scale;
        if (h < 1.0) h = 1.0;                              // 高下界 1.0
        if (x < vx) x = vx;
        var rmax:Float = vw + vx - w;
        if (rmax < vx) rmax = vx;
        if (x > rmax) x = rmax;
        out.setTo(x, y, w, h);                             // 0x220（544）setTo 0x1408fd590
        return out;
    }

    public function computeSustainBodyRect(n:Dynamic, src:Rectangle, out:Rectangle):Bool {   // 官方 1,902 B / 行 549-567
        var s:Float = n.sustainSteps;                      // 0x225（549）Dynamic→Float 五分支
        if (s < 0) return false;                           // 0x226（550）
        if (s <= 0.0001) return false;                     // 0x226（550）
        var grid:EditorGrid = this.f218;                   // 0x228（552）rbx = this+0x218
        var end:Float = n.step + s;                        // 552（"step" 动态取 → __ToDouble + s）
        var y:Float = (end - grid.scrollStep) * grid.basePixelsPerStep * grid.zoomY;   // 0x248/0x240/0x250
        y = y + grid.viewport.strumLineY;                  // "strumLineY" 动态取 + __ToDouble
        y = y + grid.viewport.y;                           // "y" 动态取，0x14031e5f0 Dynamic 加
        var top:Float = src.y + src.height * 0.62;         // 0x229（553）：src.y(0x20) + src.height(0x08)×0.62（0x14194bbe0）
        var h:Float = Math.max(y, top) - Math.min(y, top);  // 553：comisd + 交换 ⇒ 取大减小 = 体高跨度
        if (this.f240 > h) return false;                   // 0x233（563）：体高下界（this+0x240）
        // 77.95：官方宽 clamp 是**两条独立 if**（不是一条 Math.min/Math.max 链），第二条要**再读一次 src.width**
        // —— 那次读走 hxcpp 槽解引用助手 `0x140005d00`（62 B 空检查）再取 `[rax+0x10]`，正是我方差的 85–152 B。
        var maxW:Float = this.f230 * src.width;            // 0x234（564）：this+0x230 × src.width（0x10）
        if (maxW < 2.0) maxW = 2.0;                        // 564：comisd，常量 0x1417fa488 = 2.0（宽下界）
        var w:Float = maxW;                                // 0x235（565）
        if (w > src.width) w = src.width;                  // 565：第二条 clamp，重读 src.width ⇒ 官方这里多一次空检查
        var rx:Float = src.x + (src.width - w) * 0.5;      // 0x237（567）：水平居中
        out.setTo(rx, Math.min(y, top), w, h);             // 0x238（568）：call 0x1408fd590
        return true;
    }

    public function computeSustainHandleRect(n:Dynamic, src:Rectangle, out:Rectangle):Bool {   // 官方 1,744 B / 行 574-585
        var s:Float = n.sustainSteps;                      // 574（0x23e）Dynamic→Float 五分支
        if (s < 0) return false;                           // 575（0x23f）
        if (s <= 0.0001) return false;                     // 575（0x23f，0x1417ffff8）
        var grid:EditorGrid = this.f218;                   // 577（0x241）
        var end:Float = n.step + s;                        // 577（0x240，"step" 动态取后 __ToDouble + s）
        var y:Float = (end - grid.scrollStep) * grid.basePixelsPerStep * grid.zoomY;   // 578-580（0x250/0x240/0x248）
        y = y + grid.viewport.strumLineY;                  // 581（"strumLineY" 动态取 + __ToDouble）
        y = y + grid.viewport.y;                           // 582（"y" 动态取，走 0x14031e5f0 Dynamic 加）
        var w:Float = src.width;                           // 583（src+0x10）
        var cw:Float = Math.min(w, Math.max(4.0, w * 0.58));   // 583（0.58=0x14194bbd8，下界 4.0=0x141800000）
        var h:Float = src.height;                          // 584（src+0x08）
        var ch:Float = Math.min(h, Math.max(2.0, this.f238));  // 584（下界 2.0=0x1417fa488）
        var rx:Float = src.x + (w - cw) * 0.5;             // 584（src+0x18，0.5=0x1417fccf8）
        var ry:Float = y - ch * 0.5;                       // 585
        out.setTo(rx, ry, cw, ch);                         // 585（call 0x1408fd590 = Rectangle.setTo，77.83 定案）
        return true;                                       // mov $1,%dil
    }

    public function defaultDirectionOffsetsX():Map<String,Int> {   // 官方 752 B / 行 0x278-0x27c
        var m = new Map<String,Int>();                             // 表 = haxe.ds.StringMap（exists 0x1403e6f60）
        m.set("left", 0);                                          // set 0x1416a19f0，键串 0x141833c78/4
        m.set("down", 0);                                          // 0x141834d40/4
        m.set("up", 0);                                            // 0x141834d30/2
        m.set("right", 0);                                         // 0x141833c88/5
        m.set("mine", 0);                                          // 0x14194bac0/4
        return m;
    }

    public function defaultDirectionOffsetsY():Map<String,Int> {   // 官方 752 B / 行 0x283-0x287
        var m = new Map<String,Int>();
        m.set("left", -1);                                         // Y 版 left = -1
        m.set("down", 0);
        m.set("up", 0);
        m.set("right", -1);                                        // Y 版 right = -1
        m.set("mine", 0);
        return m;
    }

    override public function draw():Void {   // 官方 864 B / 行 89-97
        var n:Int = f284;                    // 90（0x5a）movslq 0x284
        if (n <= 0) return;                   // jle 到收尾
        var i:Int = 0;
        while (i < n) {                       // 循环头无行号槽（nopl 对齐）
            var b:FlxSprite = f270[i];        // 92（0x5c）
            if (b.visible) b.draw();          // 93（0x5d）cmpb $0,0xd(%rbx) + call *0x120
            var h:FlxSprite = f278[i];        // 94（0x5e）
            if (h.visible) h.draw();          // 95（0x5f）
            var nt:FlxSprite = f268[i];       // 96（0x60）
            if (nt.visible) nt.draw();        // 97（0x61）
            i++;
        }
    }

    public function ensurePoolCapacity(target:Int):Void {   // 官方 800 B / 行 451-460
        while (f280 < target) {                              // 循环头 cmp %r12d,0x280(%rdi); jl
            var b = makePooledSustainBodySprite();            // 451（0x1c3）0x140a79bd0 —— 三法统一返回 FlxSprite（77.90）
            var h = makePooledSustainHandleSprite();          // 452（0x1c4）0x140a79fd0
            var n = makePooledNoteSprite();                   // 453（0x1c5）0x140a792d0
            f270.push(b);                                     // 454（0x1c6）官方每推一次 = 2×NullReference + 数组扩容 + 落位
            f278.push(h);                                     // 455（0x1c7）
            f268.push(n);                                     // 456（0x1c8）
            add(b);                                           // 457（0x1c9）0x1402b8c60 FlxTypedSpriteGroup.add
            add(h);                                           // 458（0x1ca）
            add(n);                                           // 459（0x1cb）
            f280++;                                           // 460（0x1cc）incl 0x280(%rdi)
        }
    }

    public function findNoteAt(lane:Int, step:Float, ?out:Dynamic):Dynamic {
        var idx:Int = (findNoteIndex(lane, step) : Int);   // 158（0x9e）官方 call 0x140a771b0
        var r:Dynamic = null;
        if (idx >= 0) r = notes[idx];                     // 159（0x9f）数组取值自带空检查
        untyped { out = r; }
        return r;
    }

    public function findNoteIndex(lane:Int, step:Float):Int {   // 官方 772 B / 189 条指令 / 行 435-444
        // 官方实测：3 次 `call [rax+0x68]`（动态取字段：step、lane、step）+ **3 次 `__ToDouble`(0x1400083a0)**
        // ⇒ 源码里是**不带显式 cast** 的 Dynamic 直接参与 Float 运算，由编译器插 __ToDouble。
        // 77.91：把 77.81 的显式 `(o.step : Float)` 拿掉（那版会走 `call [rax+0x40]` 动态算术，字节 +373）
        var i:Int = _lowerBoundStep(step - 0.001);           // 435  常量 0x141854490 = 0.001
        var hi:Float = step + 0.001;                          // 438（0x1b6）
        while (i < notes.length) {                            // 439（0x1b7）
            var o:Dynamic = notes[i];
            if (o.step > hi) break;                           // 440（0x1b8）→ comisd（官方 0x140a773a2）
            if (o.lane == lane && Math.abs(o.step - step) <= 0.0001) return i;   // 441
            i++;                                              // 442（0x1ba）
        }
        return -1;                                            // 444（0x1bc）
    }

    public function getDirectionOffset(m:Map<String,Int>, dir:String):Float {   // 官方 464 B / 行 0x271-0x272
        if (m == null) return 0;                     // 0x271：arg1 null → 0.0
        if (!m.exists(dir)) return 0;                // 0x272：StringMap.exists 不命中 → 0.0
        return m.get(dir);                           // 命中 → 0x1416a1500 取出并 Float 化
    }

    public function getHeadStepSpan():Float {          // 官方 352 B
        // 16.0 / f218.0x25c（0x141800530 = 16.0；0x218 是宿主对象，其 +0x25c 是 Int）
        return 16.0 / f218.snapDivision;
    }

    public function getNoteCount():Int {                   // 官方 320 B
        return notes.length;                               // 读 +0x220 的 +0x10
    }

    public function getNoteEndStep(?n:Dynamic):Float {   // 官方 640 B / 行 173-174
        if (n == null) return 0;                          // 173（0xad）
        var ss:Float = untyped n.sustainSteps;            // 0x14188e1f0 "sustainSteps"，Dynamic 类型分派后 __ToDouble
        if (ss < 0) ss = 0;                               // comisd 0 + jbe ⇒ Math.max(0, ss)
        var st:Float = untyped n.step;                    // 0x1417f7d00 "step"
        return st + ss;                                   // 174（0xae）addsd
    }

    // 官方 4,800 B / 22 槽 / 行 178-214。返回 anon {note, index, part}：part 1=head 2=body 3=handle
    // 78.06 口径：每处 this.f218.* 直取（不缓存局部 grid），hxcpp 对字段链不做 CSE，缓存会系统性少掉空检查站点
    public function hitTestScreen(x:Float, y:Float, ?out:Dynamic):Dynamic {
        var pps:Float = this.f218.zoomY * this.f218.basePixelsPerStep;         // 179 每步像素高
        if (pps <= 0) { out = null; return null; }                            // 180 退化防线：out=null 并返回
        var vTop:Float = this.f218.viewport.y;                                // 182 视口顶
        var vBot:Float = this.f218.viewport.y + this.f218.viewport.height;    // 183 视口底
        var s0:Float = pps > 0 ? this.f218.scrollStep + (vTop - (this.f218.viewport.y + this.f218.viewport.strumLineY)) / pps : this.f218.scrollStep;   // 184
        var s1:Float = pps > 0 ? this.f218.scrollStep + (vBot - (this.f218.viewport.y + this.f218.viewport.strumLineY)) / pps : this.f218.scrollStep;   // 185
        var sLo:Float = (s0 < s1 ? s0 : s1) - 16.0;                           // 186 步窗下界（Min 内联形态）
        var sHi:Float = (s0 > s1 ? s0 : s1) + 16.0;                           // 187 步窗上界
        var i:Int = _lowerBoundStep(sLo);                                     // 189
        var notes:Array<Dynamic> = this.notes;                                // 191
        var best:Dynamic = null;                                              // 191
        while (i < notes.length) {                                            // 191
            var idx:Int = i;                                                  // 191 官方 r12d = 本趟下标（先于 i++）
            var n:Dynamic = notes[idx];                                       // 196
            if (n.step > sHi) break;                                          // 197 越过步窗上界即出循环
            i++;                                                              // 198
            if (n.lane >= 0 && n.lane < this.f218.laneCount) {                // 200 轨道越界剔除
                var left:Float = this.f218.viewport.x + n.lane * this.f218.laneWidth;                        // 201 与 screenXInLane 同式
                if (x >= left && x < left + this.f218.laneWidth) {            // 201 横向命中
                    computeHeadRect(n, n.lane, this.f228, this.f2d8);          // 203 头矩形 → f2d8
                    var hasBody:Bool = computeSustainBodyRect(n, this.f2d8, this.f2e0);        // 204 体矩形 → f2e0
                    if (this.f248 && computeSustainHandleRect(n, this.f2d8, this.f2e8)) {      // 205 有手柄才测 f2e8
                        if (x >= this.f2e8.x && x < this.f2e8.x + this.f2e8.width && y >= this.f2e8.y && y < this.f2e8.y + this.f2e8.height) {   // 207
                            best = { note: n, index: idx, part: 3 };           // 208 手柄
                        }
                    } else if (x >= this.f2d8.x && x < this.f2d8.x + this.f2d8.width && y >= this.f2d8.y && y < this.f2d8.y + this.f2d8.height) { // 209
                        best = { note: n, index: idx, part: 1 };               // 210 头
                    } else if (hasBody) {                                      // 211
                        if (x >= this.f2e0.x && x < this.f2e0.x + this.f2e0.width && y >= this.f2e0.y && y < this.f2e0.y + this.f2e0.height) {   // 211
                            best = { note: n, index: idx, part: 2 };           // 212 体
                        }
                    }
                }
            }
        }
        out = best;                                                            // 214 出参回写（官方 [r12]=rsi）
        return best;                                                           // 214
    }

    public function laneToAnim(lane:Int):String {   // 官方 720 B / 行 616-619
        switch (lane % 4) {                         // 0x80000003 + jge 符号修正 = Int 取模 idiom
            case 0: return "left";                  // 616（0x268）串 0x141833c78 长 4
            case 1: return "down";                  // 617（0x269）0x141834d40 长 4
            case 2: return "up";                    // 618（0x26a）0x141834d30 长 2
            case 3: return "right";                 // 619（0x26b）0x141833c88 长 5
        }
        return null;
    }

    public function loadNoteAtlas():Void {   // 官方 400 B / 行 466-468
        this.f260 = AtlasLoader.getSparrowAtlas("editor-ui/notes", "embed", true);   // 466 静态调用：r9 是 boxed Bool（0x14169ae60 = Bool→Dynamic 装箱）
        if (this.f260 == null) throw 'GridNoteObject: missing atlas "editor-ui/notes" in embed assets';  // 467/468 官方串 0x14194bae8(63 B)
    }

    public function makePooledNoteSprite():FlxSprite {
        return null;
    }

    public function makePooledSustainBodySprite():FlxSprite {
        return null;
    }

    public function makePooledSustainHandleSprite():FlxSprite {
        return null;
    }

    public function markDirty(?target:GridNoteObject):Void {   // 官方 288 B
        // 77.80：字段已按官方偏移重排（f288 落在 +0x288），因此这里可以**直接类型化写**，
        // 不再需要 untyped 按名访问（那是 146% 的根因）。官方此处就是一次 movb $1,0x288(%rsi)。
        target.f288 = true;
    }

    public function needsRefresh():Bool {   // 官方 1,504 B / 10 项快照比对
        if (this.f288) return true;                                        // 置脏
        if (this.f2d4 != this.f249) return true;
        if (Math.abs(this.f290 - this.f218.scrollStep) > 0.0001) return true;
        if (Math.abs(this.f298 - this.f218.zoomY) > 0.0001) return true;
        if (Math.abs(this.f2c8 - this.f218.viewport.strumLineY) > 0.5) return true;   // 容差 0.5
        if (this.f2a0 != this.f218.viewport.x) return true;
        if (this.f218.viewport.y == null) return true;
        if (this.f2a8 != this.f218.viewport.y) return true;
        if (this.f2b0 != this.f218.viewport.width) return true;
        if (this.f2b4 != this.f218.viewport.height) return true;
        if (this.f2b8 != this.f218.laneCount) return true;
        if (Math.abs(this.f2c0 - this.f218.laneWidth) > 0.0001) return true;
        return this.f2d0 != this.f218.snapDivision;
    }

    public function new(grid:EditorGrid) {   // 官方 1,003 B / 行槽 0x45,0x44,0x34,0x33,0x32,0x25,0x4a,0x4c,0x4d,0x4e,0x4f
        f2e8 = new Rectangle();                            // 0x2d8→0x2e8 顺序：官方先建 0x2e8、再 0x2e0、最后 0x2d8（倒序）
        f2e0 = new Rectangle();                            // 四个形参全是空箱 = 全用默认值 ⇒ 等价 new Rectangle()
        f2d8 = new Rectangle();
        f2d4 = false;                                     // 0x44（movb [rdi+0x2d4],0）
        f2d0 = -1;                                        // 0x44（mov dword [rdi+0x2d0],-1）
        f2c8 = Math.NaN;                                  // 0x45（movsd ← 0x141f0a1b0 = NaN）
        f2c0 = Math.NaN;
        f2b4 = -1;                                        // 0x44（qword -1 覆盖 0x2b4/0x2b8）
        f2b8 = -1;
        f2b0 = -1;
        f2a8 = Math.NaN;
        f2a0 = Math.NaN;
        f298 = Math.NaN;
        f290 = Math.NaN;
        f288 = true;                                      // movb [rdi+0x288],1
        f280 = 0;                                         // qword 0 覆盖 0x280/0x284
        f284 = 0;
        f278 = [];                                        // 0x34（call 0x140012560 = Array create）
        f270 = [];                                        // 0x33
        f268 = [];                                        // 0x32
        f248 = false;                                     // mov WORD [rdi+0x248],0 ⇒ 0x248/0x249 两个 Bool
        f249 = false;
        f240 = 1.0;                                       // movabs 0x3ff0000000000000
        f238 = 4.0;                                       // movabs 0x4010000000000000
        f230 = 0.24;                                      // movabs 0x3fceb851eb851eb8
        f228 = 1.0;                                       // qword ← rcx(1.0)
        notes = [];                                       // 0x25
        super();                                          // 0x4a（call 0x1402b8380，X/Y/maxSize 三参走空箱）
        f218 = grid;                                      // mov [rdi+0x218],[rsi]
        f250 = defaultDirectionOffsetsX();                // 0x4c（call 0x140a76340）
        f258 = defaultDirectionOffsetsY();                // 0x4d（call 0x140a76630）
        loadNoteAtlas();                                  // 0x4e（call 0x140a79140）
        ensurePoolCapacity(128);                          // 0x4f（mov edx,0x80 + call 0x140a76c80）
    }

    public function normalizeStep(step:Float):Float {        // 官方 320 B / 行 429-430
        if (Math.isNaN(step) || step < 0) step = 0;        // 429（0x1ad）0x14169f290 = isNaN
        return step;                                       // 430（0x1ae）
    }

    public function normalizeSustainSteps(v:Float):Float {   // 官方 320 B / 行 423-424
        if (Math.isNaN(v) || v < 0) v = 0;                 // 423（0x1a7）
        return v;                                          // 424（0x1a8）
    }

    public function noteStepEqual(a:Dynamic, b:Dynamic):Bool {   // 官方 384 B
        return Math.abs((a : Float) - (b : Float)) <= 0.0001;   // 两次 __ToDouble + abs 掩码 0x1417fcd00 + eps 0x1417ffff8
    }

    public function pointInRect(px:Float, py:Float, ?r:Rectangle):Bool {   // 官方 404 B / 行 413
        // 77.83：矩形宿主 = openfl.geom.Rectangle / lime.math.Rectangle（height@+0x08、width@+0x10、x@+0x18、y@+0x20）
        //        由官方 pointInRect 本体直读实锤：x 比 [r+0x18] 与 [r+0x18]+[r+0x10]，y 比 [r+0x20] 与 [r+0x20]+[r+0x08]
        // 必须用类型化形参：照官方反汇编里没有 "x"/"y"/"width" 这类字段名字符串，说明是直偏移访问
        return px >= r.x && px <= r.x + r.width && py >= r.y && py <= r.y + r.height;   // 413（0x19d）
    }

    public function rectVisible(?r:Rectangle, viewTop:Float, viewBottom:Float):Bool {   // 官方 413 B
        // 矩形 = Rectangle：y@+0x20、height@+0x08
        return (r.y + r.height) >= viewTop && viewBottom >= r.y;
    }

    public function refreshVisuals():Dynamic {
        return null;
    }

    // 77.45：0x140a7d5f0 —— removeNote(o)
    public function removeNote(o:Dynamic):Bool {              // 官方 560 B / 行 141-146
        if (o == null) return false;                       // 141（0x8d）
        var i:Int = 0;                                     // 142（0x8e）内联 while + Dynamic 相等 0x1416883c0
        while (i < notes.length) {
            if (notes[i] == o) break;
            i++;
        }
        if (i >= notes.length) return false;               // 143（0x8f）
        notes.splice(i, 1);                                // 144（0x90）rcx=arr, rdx=null(丢返回值), r8=i, r9=1
        f288 = true;                                      // 145  movb $1,0x288
        return true;                                       // 146（0x92）
    }

    public function removeNoteAt(lane:Int, step:Float):Bool {   // 官方 432 B / 行 132-136
        var i:Int = findNoteIndex(lane, step);                 // 132（0x84）
        if (i < 0) return false;                               // 133（0x85）
        notes.splice(i, 1);                                    // 134（0x86）
        f288 = true;                                          // 135
        return true;                                           // 136（0x88）
    }

    public function screenXInLane(x:Float, lane:Int):Bool {   // 官方 720 B / 行 404-405 / 签名此轮定死：(Float,Int)→Bool
        var g:EditorGrid = this.f218;                          // 0x194（404）rbx = [rdi+0x218] 带两次空检查
        var left:Float = g.viewport.x + lane * g.laneWidth;    // （404）"x" 动态取 → ToDouble + (double)lane*[grid+0x238]
        if (x < left) return false;                            // 0x195（405）comisd x,left; jb → false
        return x < left + g.laneWidth;                         // （405）left += [grid+0x238]; comisd left,x; seta
    }

    public function setLaneNoteColor(o:FlxSprite, lane:Int):Void {   // 官方 624 B / 行 590-596 / vtable 0x2c0=alpha 0x2c8=color
        o.alpha = 1.0;                                              // 0x24e（590）movsd xmm1,1.0 → call [rax+0x2c0]
        var m:Int = lane % 4;                                       // （591）and 0x80000003 取模
        switch (m) {                                                // （592）
            case 0: o.color = 0xC24B99;                             // 0x251（593）
            case 1: o.color = 0x00FFFF;                             // 0x252（594）
            case 2: o.color = 0x12FA05;                             // 0x253（595）
            default: o.color = 0xF9393F;                            // 0x254（596）
        }
    }

    public function setLaneSustainColor(o:FlxSprite, lane:Int, alpha:Float):Void {   // 官方 656 B / 行 602-608
        var a:Float = Math.max(0, alpha);                           // maxsd xmm0(0),xmm6
        if (a > 1.0) a = 1.0;                                       // comisd + 条件 movaps
        o.alpha = a;                                                // 0x25a（602）
        var m:Int = lane % 4;                                       // （603）
        switch (m) {                                                // （604）
            case 0: o.color = 0x6A94FF;                             // 0x25d（605）
            case 1: o.color = 0xB586FF;                             // 0x25e（606）
            case 2: o.color = 0x5FC9FF;                             // 0x25f（607）
            default: o.color = 0x7EDCFF;                            // 0x260（608）
        }
    }

    public function setNoteSustainSteps(n:Dynamic, owner:GridNoteObject, s:Float):Void {   // 官方 688 B / 行 164-168
        if (n == null) return;                                     // 164（0xa4）cmpq $0,(%rdi)
        if (Math.isNaN(s) || s < 0) s = 0;                          // 165（0xa5）0x14169f290 isNaN + comisd/seta
        if (Math.abs((n.sustainSteps : Float) - s) <= 0.0001) return;  // 166（0xa6）常量 0x1417ffff8=1e-4，comisd+jb
        n.sustainSteps = s;                                         // 167（0xa7）Dynamic __SetField 槽 0x78，Float 装箱 tag 2
        owner.f288 = true;                                         // 168（0xa8）movb $1,0x288(%rsi)
    }

    public function toggleNoteAt(lane:Int, step:Float):Bool {   // 官方 384 B / 行 151-153
        if (removeNoteAt(lane, step)) return false;            // 151（0x97）
        addNoteAt(null, lane, step, null, 0);                  // 152（0x98）官方 arg5 传 boxed Int 0
        return true;                                           // 153（0x99）
    }

    override public function update(elapsed:Float):Void {   // 官方 1,488 B；与 needsRefresh(1,504) 只差 16 B ⇒ 官方这里是那 13 项的**独立副本**，不是调用
        if (this.f288) { refreshVisuals(); return; }
        if (this.f2d4 != this.f249) { refreshVisuals(); return; }
        if (Math.abs(this.f290 - this.f218.scrollStep) > 0.0001) { refreshVisuals(); return; }
        if (Math.abs(this.f298 - this.f218.zoomY) > 0.0001) { refreshVisuals(); return; }
        if (Math.abs(this.f2c8 - this.f218.viewport.strumLineY) > 0.5) { refreshVisuals(); return; }
        if (this.f2a0 != this.f218.viewport.x) { refreshVisuals(); return; }
        if (this.f218.viewport.y == null) { refreshVisuals(); return; }
        if (this.f2a8 != this.f218.viewport.y) { refreshVisuals(); return; }
        if (this.f2b0 != this.f218.viewport.width) { refreshVisuals(); return; }
        if (this.f2b4 != this.f218.viewport.height) { refreshVisuals(); return; }
        if (this.f2b8 != this.f218.laneCount) { refreshVisuals(); return; }
        if (Math.abs(this.f2c0 - this.f218.laneWidth) > 0.0001) { refreshVisuals(); return; }
        if (this.f2d0 != this.f218.snapDivision) refreshVisuals();
    }

}