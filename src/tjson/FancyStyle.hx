package tjson;
// 骨架重建：缩进美化输出（原文件 impl23 里括号不配对，且混入了一个嵌套 class）

class FancyStyle implements EncodeStyle {

    public var indent:String;

    public function new(?indent:String = "  ") {
        this.indent = (indent == null) ? "  " : indent;
    }

    inline function pad(depth:Int):String {
        var s = "\n";
        var i = 0;
        while (i < depth) { s += indent; i++; }
        return s;
    }

    public function beginArray(depth:Int):String return "[" + pad(depth + 1);
    public function endArray(depth:Int):String return pad(depth) + "]";
    public function beginObject(depth:Int):String return "{" + pad(depth + 1);
    public function endObject(depth:Int):String return pad(depth) + "}";
    public function firstEntry(depth:Int):String return "";
    public function entrySeperator(depth:Int):String return "," + pad(depth);
    public function keyValueSeperator(depth:Int):String return ": ";
}
