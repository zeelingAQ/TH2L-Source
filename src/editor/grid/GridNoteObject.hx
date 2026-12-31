package editor.grid;

// 反编译骨架（自动生成）：类名与 40 个方法名取自官方 FreakEngine.exe 的反射字符串，
// 方法体/参数/返回类型未知。本轮目标仅为「结构接线」：类进产物、方法进 StackFrame，
// 方法体是空桩（return null），不代表行为已对齐；行为对齐属 L3 反编译阶段。
// 对应清单：refs/exe_names_official.txt / work/missing_classes_methods.tsv

@:keep
class GridNoteObject {
    public var notes:Array<Dynamic>;   // 77.55：官方 findNoteAt 按 +0x220 直取（Array 长度 0x10 / 元素 0x18）

    public function _lowerBoundStep():Dynamic {
        return null;
    }

    public function addNoteAt(?o:Dynamic, ?lane:Int, ?step:Float, ?extra:Dynamic):Dynamic {
        return null;
    }

    public function boot():Dynamic {
        return null;
    }

    public function clearNotes():Dynamic {
        return null;
    }

    public function computeHeadRect():Dynamic {
        return null;
    }

    public function computeSustainBodyRect():Dynamic {
        return null;
    }

    public function computeSustainHandleRect():Dynamic {
        return null;
    }

    public function defaultDirectionOffsetsX():Dynamic {
        return null;
    }

    public function defaultDirectionOffsetsY():Dynamic {
        return null;
    }

    public function draw():Dynamic {
        return null;
    }

    public function ensurePoolCapacity():Dynamic {
        return null;
    }

    public function findNoteAt(lane:Int, step:Float, ?out:Dynamic):Dynamic {
        var idx:Int = (findNoteIndex(lane, step) : Int);   // 158（0x9e）官方 call 0x140a771b0
        var r:Dynamic = null;
        if (idx >= 0) r = notes[idx];                     // 159（0x9f）数组取值自带空检查
        untyped { out = r; }
        return r;
    }

    public function findNoteIndex(?lane:Int, ?step:Float):Dynamic {
        return null;
    }

    public function getDirectionOffset():Dynamic {
        return null;
    }

    public function getHeadStepSpan():Dynamic {
        return null;
    }

    public function getNoteCount():Dynamic {
        return null;
    }

    public function getNoteEndStep():Dynamic {
        return null;
    }

    // 77.45：0x140a77bb0 —— (x:Float, y:Float, ?out:Dynamic) 三参（rdx=out 指针，xmm2/xmm3 两 Float）
    public function hitTestScreen(x:Float, y:Float, ?out:Dynamic):Dynamic {
        return null;
    }

    public function laneToAnim():Dynamic {
        return null;
    }

    public function loadNoteAtlas():Dynamic {
        return null;
    }

    public function makePooledNoteSprite():Dynamic {
        return null;
    }

    public function makePooledSustainBodySprite():Dynamic {
        return null;
    }

    public function makePooledSustainHandleSprite():Dynamic {
        return null;
    }

    public function markDirty():Dynamic {
        return null;
    }

    public function needsRefresh():Dynamic {
        return null;
    }

    public function new() {}

    public function normalizeStep():Dynamic {
        return null;
    }

    public function normalizeSustainSteps():Dynamic {
        return null;
    }

    public function noteStepEqual():Dynamic {
        return null;
    }

    public function pointInRect():Dynamic {
        return null;
    }

    public function rectVisible():Dynamic {
        return null;
    }

    public function refreshVisuals():Dynamic {
        return null;
    }

    // 77.45：0x140a7d5f0 —— removeNote(o)
    public function removeNote(?o:Dynamic):Dynamic {
        return null;
    }

    public function removeNoteAt(?lane:Int, ?step:Float):Dynamic {
        return null;
    }

    public function screenXInLane():Dynamic {
        return null;
    }

    public function setLaneNoteColor():Dynamic {
        return null;
    }

    public function setLaneSustainColor():Dynamic {
        return null;
    }

    public function setNoteSustainSteps():Dynamic {
        return null;
    }

    public function toggleNoteAt():Dynamic {
        return null;
    }

    public function update():Dynamic {
        return null;
    }

}