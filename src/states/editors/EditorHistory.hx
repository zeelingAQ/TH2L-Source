package states.editors;

// L3 反编译第 1 批：EditorHistory（官方 states.editors.EditorHistory，源文件 states/editors/EventEditorState.hx:4344）
//
// 官方帧与 .pdata 长度（本类 7 帧，合计 3,174 B；另有 483 B 内联副本归 EventEditorState）：
//   new      0x1414fab80  350  可选参数默认 0x32 = 50
//   canRedo  0x1414fb050  318
//   canUndo  0x1414fb190  318
//   clear    0x1414fb2d0  300
//   push     0x1414fb400  495
//   redo     0x1414fb5f0  629
//   undo     0x1414fb870  764
//
// 结构（反汇编取证，台账 59/61）：
//   this+0x08 = history : Array<Dynamic>   撤销栈
//   this+0x10 = future  : Array<Dynamic>   重做栈（push 时整体换新空数组 = 截断重做段）
//   this+0x18 = maxUndo : Int              上限，默认 50
// 语义：
//   push  : history.push(s); history.length > maxUndo 时 shift() 丢最旧（单次调用，非循环）；future = []
//   undo  : 要 history.length > 1；future.push(history.pop())；返回 history[history.length-1]（返回快照，由调用方换装）
//   redo  : 要 future.length > 0；取 s = future.pop()，history.push(s)；返回 s
//   canUndo = history.length > 1；canRedo = future.length > 0
//   clear  : history / future 都清空

@:keep
class EditorHistory {
    /** 撤销栈 */
    var history:Array<Dynamic>;

    /** 重做栈 */
    var future:Array<Dynamic>;

    /** 历史上限，官方默认 50 */
    var maxUndo:Int;

    public function new(?maxUndo:Int = 50) {
        history = [];
        future = [];
        this.maxUndo = maxUndo;
    }

    public function canUndo():Bool {
        return history.length > 1;
    }

    public function canRedo():Bool {
        return future.length > 0;
    }

    public function clear():Void {
        history = [];
        future = [];
    }

    public function push(state:Dynamic):Void {
        history.push(state);
        // 超上限丢最旧：单次 shift（官方非 while-pop 循环）
        if (history.length > maxUndo) {
            if (history.length != 0) history.shift();
        }
        // 截断重做段：整体换新空数组
        future = [];
    }

    public function undo():Dynamic {
        if (history.length > 1) {
            future.push(history.pop());
            return history[history.length - 1];
        }
        return null;
    }

    public function redo():Dynamic {
        if (future.length > 0) {
            var state:Dynamic = future.pop();
            history.push(state);
            return state;
        }
        return null;
    }
}
