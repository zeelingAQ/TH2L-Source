package editor.grid;

// 反编译骨架（自动生成）：类名与 52 个方法名取自官方 FreakEngine.exe 的反射字符串，
// 方法体/参数/返回类型未知。本轮目标仅为「结构接线」：类进产物、方法进 StackFrame，
// 方法体是空桩（return null），不代表行为已对齐；行为对齐属 L3 反编译阶段。
// 对应清单：refs/exe_names_official.txt / work/missing_classes_methods.tsv

@:keep
class EditorGrid {
    // 字段表（77.43/77.44）：名字与顺序取自 decomp/out/class_members.tsv 的声明序（28 个字段 + 方法），
    // 宽度与偏移由 setter/getter 实测：laneCount +0x230 Int(movd) / laneWidth +0x238 Float(mulsd)
    // / basePixelsPerStep +0x240 / zoomY +0x248 / scrollStep +0x250(setScroll 写) / _dirtyStatic +0x2a0 Bool(movb)
    // getPixelsPerStep = movsd 0x248; mulsd 0x240 ⇒ basePixelsPerStep * zoomY（已核对）
    // screenToStep = (y - …)/ (zoomY*basePixelsPerStep) + scrollStep（已核对）
    public var viewport:Dynamic;        // +0x218（Dynamic，成员含 x/y/height/strumLineY）
    public var timing:Dynamic;          // +0x220
    public var style:Dynamic;           // +0x228
    public var laneCount:Int;           // +0x230
    public var laneWidth:Float;         // +0x238
    public var basePixelsPerStep:Float; // +0x240
    public var zoomY:Float;             // +0x248
    public var scrollStep:Float;        // +0x250
    public var measureSteps:Int;        // +0x258
    public var snapDivision:Int;        // +0x25c
    public var minScrollStep:Float;
    public var maxScrollStep:Float;
    public var clampScrollToRange:Bool;
    public var sectionStartSteps:Array<Dynamic>;
    public var bgSprite:Dynamic;
    public var laneDividers:Array<Dynamic>;
    public var stepLines:Array<Dynamic>;
    public var sectionLines:Array<Dynamic>;
    public var _dirtyStatic:Bool;       // +0x2a0
    public var _dirtyDynamic:Bool;
    public var _tmpRect:Dynamic;
    public var _tmpVisible:Dynamic;
    public var _lastBgW:Float;
    public var _lastBgH:Float;
    public var _cachedPps:Float;
    public var _usedStepLines:Int;
    public var _usedSectionLines:Int;
    public var _usedLaneDividers:Int;

    public function _clampLineY():Dynamic {
        return null;
    }

    public function _getStepDiv():Dynamic {
        return null;
    }

    public function addScroll():Dynamic {
        return null;
    }

    public function alignToStepSize():Dynamic {
        return null;
    }

    public function applyArgb():Dynamic {
        return null;
    }

    public function applySnapColor():Dynamic {
        return null;
    }

    public function beatToY():Dynamic {
        return null;
    }

    public function boot():Dynamic {
        return null;
    }

    public function clampStepToStart():Dynamic {
        return null;
    }

    public function containsScreenPoint():Dynamic {
        return null;
    }

    public function defaultStyle():Dynamic {
        return null;
    }

    public function draw():Dynamic {
        return null;
    }

    public function ensureLaneDividerCapacity():Dynamic {
        return null;
    }

    public function ensureSectionLineCapacity():Dynamic {
        return null;
    }

    public function ensureStepLineCapacity():Dynamic {
        return null;
    }

    public function fitLaneWidthToViewport():Dynamic {
        return null;
    }

    public function getGridHeight():Dynamic {
        return null;
    }

    public function getGridWidth():Dynamic {
        return null;
    }

    public function getPixelsPerStep():Dynamic {
        return null;
    }

    public function getStepDivisionLevel():Dynamic {
        return null;
    }

    public function getVisibleStepRange():Dynamic {
        return null;
    }

    public function laneCenterX():Dynamic {
        return null;
    }

    public function laneToX():Dynamic {
        return null;
    }

    public function lowerBound():Dynamic {
        return null;
    }

    public function makePooledLine():Dynamic {
        return null;
    }

    public function new() {}

    public function originScreenY():Dynamic {
        return null;
    }

    public function raiseLaneDividers():Dynamic {
        return null;
    }

    public function rebuildStaticBackground():Dynamic {
        return null;
    }

    public function refreshGrid():Dynamic {
        return null;
    }

    // 77.44：序言 cmpb $0,(%r8) + movzbl 0x1(%r8) ⇒ 第三参是 hxcpp 可选 Bool 引用 ⇒ (x:Float, ?snap:Bool):Int
    public function screenToLane(x:Float, ?snap:Bool):Int {
        return 0;
    }

    public function screenToStep():Dynamic {
        return null;
    }

    public function screenToTime():Dynamic {
        return null;
    }

    public function setBasePixelsPerStep():Dynamic {
        return null;
    }

    public function setLaneCount():Dynamic {
        return null;
    }

    public function setLaneWidth():Dynamic {
        return null;
    }

    public function setScroll():Dynamic {
        return null;
    }

    public function setSectionMarkers():Dynamic {
        return null;
    }

    public function setStyle():Dynamic {
        return null;
    }

    public function setTiming():Dynamic {
        return null;
    }

    public function setViewport():Dynamic {
        return null;
    }

    public function setZoom():Dynamic {
        return null;
    }

    public function set_measureSteps():Dynamic {
        return null;
    }

    public function set_snapDivision():Dynamic {
        return null;
    }

    public function stepToLocalY():Dynamic {
        return null;
    }

    public function stepToSectionIndex():Dynamic {
        return null;
    }

    public function stepToY():Dynamic {
        return null;
    }

    public function timeToY():Dynamic {
        return null;
    }

    public function update():Dynamic {
        return null;
    }

    public function updateLaneDividers():Dynamic {
        return null;
    }

    public function updateSectionLines():Dynamic {
        return null;
    }

    public function updateStepLines():Dynamic {
        return null;
    }

}