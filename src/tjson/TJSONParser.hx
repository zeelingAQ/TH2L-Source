package tjson;
// 骨架：原文件在早期合并里被截断（throw 字符串缺引号 + 花括号失衡），改按官方成员表重建

class TJSONParser {

    public var pos:Dynamic;
    public var json:Dynamic;
    public var lastSymbolQuoted:Dynamic;
    public var fileName:Dynamic;
    public var currentLine:Dynamic;
    public var cache:Dynamic;
    public var floatRegex:Dynamic;
    public var intRegex:Dynamic;
    public var strProcessor:Dynamic;
    public function doParse(a:Dynamic = null, b:Dynamic = null, c:Dynamic = null, d:Dynamic = null):Dynamic { return null; }
    public function doObject(a:Dynamic = null, b:Dynamic = null, c:Dynamic = null, d:Dynamic = null):Dynamic { return null; }
    public function doArray(a:Dynamic = null, b:Dynamic = null, c:Dynamic = null, d:Dynamic = null):Dynamic { return null; }
    public function convertSymbolToProperType(a:Dynamic = null, b:Dynamic = null, c:Dynamic = null, d:Dynamic = null):Dynamic { return null; }
    public var looksLikeFloat:Dynamic;
    public var looksLikeInt:Dynamic;
    public function getNextSymbol(a:Dynamic = null, b:Dynamic = null, c:Dynamic = null, d:Dynamic = null):Dynamic { return null; }
    public function defaultStringProcessor(a:Dynamic = null, b:Dynamic = null, c:Dynamic = null, d:Dynamic = null):Dynamic { return null; }
    public function new(json:String, ?fileName:String = "JSON Data", ?stringProcessor:Dynamic = null) {
        this.json = json;
        this.fileName = fileName;
        this.strProcessor = stringProcessor;
    }
}
