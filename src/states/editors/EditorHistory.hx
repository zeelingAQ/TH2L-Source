package states.editors;

// L3 反编译第 1 批：EditorHistory（官方 states.editors.EditorHistory，定义在 EventEditorState.hx:4344）
//
// 官方 8 帧与 .pdata 长度（合计 3,657 B）：
//   new      0x1414fab80  350   ← 独立构造器，可选参数默认 0x32 = 50（取证：cmpb $0x0,(%rdx) → mov $0x32,%edi）
//   new      0x140520fa0  483   ← 同一构造器内联进 EventEditorState 调用处的副本，不在本类净增里
//   canRedo  0x1414fb050  318
//   canUndo  0x1414fb190  318
//   clear    0x1414fb2d0  300
//   push     0x1414fb400  495
//   redo     0x1414fb5f0  629
//   undo     0x1414fb870  764
//
// 语义判据：push/undo/redo/clear 四帧都从「读数组长度（+0x2c）→ 取元素」开始，形态一致，
// 判为「带游标的撤销栈」：history 数组 + 游标，push 时截断重做段，超上限丢最旧。
// 本轮先把帧名 / 帧数 / 方法集合对上（目标 7 帧、3,174 B），逐字节对齐留后续迭代。

@:keep
class EditorHistory {
    /** 撤销栈，元素为编辑器状态快照 */
    var history:Array<Dynamic>;

    /** 游标：canUndo = index > 0，canRedo = index < length */
    var index:Int;

    /** 上限，官方默认 50 */
    var maxUndo:Int;

    public function new(?maxUndo:Int = 50) {
        history = [];
        index = 0;
        this.maxUndo = maxUndo;
    }

    public function canUndo():Bool {
        return index > 0;
    }

    public function canRedo():Bool {
        return index < history.length;
    }

    public function clear():Void {
        history = [];
        index = 0;
    }

    public function push(state:Dynamic):Void {
        // 截断重做段：游标之后的历史全部丢弃
        if (index < history.length - 1) {
            while (history.length > index + 1) history.pop();
        }
        history.push(state);
        index = history.length - 1;
        // 超上限丢最旧
        if (maxUndo > 0 && history.length > maxUndo) {
            history.shift();
            index = history.length - 1;
        }
    }

    public function undo():Dynamic {
        if (index > 0) index--;
        return history[index];
    }

    public function redo():Dynamic {
        if (index < history.length - 1) index++;
        return history[index];
    }
}
