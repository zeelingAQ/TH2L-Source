package tjson;
// 骨架重建：官方成员表确认 EncodeStyle 是接口（impl23 空 class 导致 Type not found）

interface EncodeStyle {

    public function beginArray(depth:Int):String;
    public function endArray(depth:Int):String;
    public function beginObject(depth:Int):String;
    public function endObject(depth:Int):String;
    public function firstEntry(depth:Int):String;
    public function entrySeperator(depth:Int):String;
    public function keyValueSeperator(depth:Int):String;
}
