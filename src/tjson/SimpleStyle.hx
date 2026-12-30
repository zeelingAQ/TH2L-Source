package tjson;
// 骨架重建：紧凑输出，无空白（原文件 impl23 里括号不配对）

class SimpleStyle implements EncodeStyle {

    public function new() {}

    public function beginArray(depth:Int):String return "[";
    public function endArray(depth:Int):String return "]";
    public function beginObject(depth:Int):String return "{";
    public function endObject(depth:Int):String return "}";
    public function firstEntry(depth:Int):String return "";
    public function entrySeperator(depth:Int):String return ",";
    public function keyValueSeperator(depth:Int):String return ":";
}
