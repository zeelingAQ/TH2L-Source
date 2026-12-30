package tjson;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FancyStyle {

    public function beginArray(depth:Int):String;
    	public function endArray(depth:Int):String;
    	public function firstEntry(depth:Int):String;
    	public function entrySeperator(depth:Int):String;
    	public function keyValueSeperator(depth:Int):String;
    }

    class SimpleStyle implements EncodeStyle {
    	public function new() {}

    	public function beginObject(depth:Int):String {
    		return "{";
    	}

    	public function endObject(depth:Int):String {
    		return "}";
    	}

    	public function beginArray(depth:Int):String {
    		return "[";
    	}

    	public function endArray(depth:Int):String {
    		return "]";
    	}

    	public function firstEntry(depth:Int):String {
    		return "";
    	}

    	public function entrySeperator(depth:Int):String {
    		return ",";
    	}

    	public function keyValueSeperator(depth:Int):String {
    		return ":";
    	}
    }
    public function beginObject(depth:Int):String;
    	public function endObject(depth:Int):String;
    	public function beginArray(depth:Int):String;
    	public function endArray(depth:Int):String;
    	public function firstEntry(depth:Int):String;
    	public function entrySeperator(depth:Int):String;
    	public function keyValueSeperator(depth:Int):String;
    }

    class SimpleStyle implements EncodeStyle {
    	public function new() {}

    	public function beginObject(depth:Int):String {
    		return "{";
    	}

    	public function endObject(depth:Int):String {
    		return "}";
    	}

    	public function beginArray(depth:Int):String {
    		return "[";
    	}

    	public function endArray(depth:Int):String {
    		return "]";
    	}

    	public function firstEntry(depth:Int):String {
    		return "";
    	}

    	public function entrySeperator(depth:Int):String {
    		return ",";
    	}

    	public function keyValueSeperator(depth:Int):String {
    		return ":";
    	}
    }
    private function charTimesN(n:Int):String {
    		return if (n < charTimesNCache.length) {
    			charTimesNCache[n];
    		} else {
    			charTimesNCache[n] = charTimesN(n - 1) + tab;
    		}
    	}
    public function endArray(depth:Int):String;
    	public function firstEntry(depth:Int):String;
    	public function entrySeperator(depth:Int):String;
    	public function keyValueSeperator(depth:Int):String;
    }

    class SimpleStyle implements EncodeStyle {
    	public function new() {}

    	public function beginObject(depth:Int):String {
    		return "{";
    	}

    	public function endObject(depth:Int):String {
    		return "}";
    	}

    	public function beginArray(depth:Int):String {
    		return "[";
    	}

    	public function endArray(depth:Int):String {
    		return "]";
    	}

    	public function firstEntry(depth:Int):String {
    		return "";
    	}

    	public function entrySeperator(depth:Int):String {
    		return ",";
    	}

    	public function keyValueSeperator(depth:Int):String {
    		return ":";
    	}
    }
    public function endObject(depth:Int):String;
    	public function beginArray(depth:Int):String;
    	public function endArray(depth:Int):String;
    	public function firstEntry(depth:Int):String;
    	public function entrySeperator(depth:Int):String;
    	public function keyValueSeperator(depth:Int):String;
    }

    class SimpleStyle implements EncodeStyle {
    	public function new() {}

    	public function beginObject(depth:Int):String {
    		return "{";
    	}

    	public function endObject(depth:Int):String {
    		return "}";
    	}

    	public function beginArray(depth:Int):String {
    		return "[";
    	}

    	public function endArray(depth:Int):String {
    		return "]";
    	}

    	public function firstEntry(depth:Int):String {
    		return "";
    	}

    	public function entrySeperator(depth:Int):String {
    		return ",";
    	}

    	public function keyValueSeperator(depth:Int):String {
    		return ":";
    	}
    }
    public function entrySeperator(depth:Int):String;
    	public function keyValueSeperator(depth:Int):String;
    }

    class SimpleStyle implements EncodeStyle {
    	public function new() {}

    	public function beginObject(depth:Int):String {
    		return "{";
    	}

    	public function endObject(depth:Int):String {
    		return "}";
    	}

    	public function beginArray(depth:Int):String {
    		return "[";
    	}

    	public function endArray(depth:Int):String {
    		return "]";
    	}

    	public function firstEntry(depth:Int):String {
    		return "";
    	}

    	public function entrySeperator(depth:Int):String {
    		return ",";
    	}

    	public function keyValueSeperator(depth:Int):String {
    		return ":";
    	}
    }
    public function firstEntry(depth:Int):String;
    	public function entrySeperator(depth:Int):String;
    	public function keyValueSeperator(depth:Int):String;
    }

    class SimpleStyle implements EncodeStyle {
    	public function new() {}

    	public function beginObject(depth:Int):String {
    		return "{";
    	}

    	public function endObject(depth:Int):String {
    		return "}";
    	}

    	public function beginArray(depth:Int):String {
    		return "[";
    	}

    	public function endArray(depth:Int):String {
    		return "]";
    	}

    	public function firstEntry(depth:Int):String {
    		return "";
    	}

    	public function entrySeperator(depth:Int):String {
    		return ",";
    	}

    	public function keyValueSeperator(depth:Int):String {
    		return ":";
    	}
    }
    public function keyValueSeperator(depth:Int):String;
    }

    class SimpleStyle implements EncodeStyle {
    	public function new() {}

    	public function beginObject(depth:Int):String {
    		return "{";
    	}

    	public function endObject(depth:Int):String {
    		return "}";
    	}

    	public function beginArray(depth:Int):String {
    		return "[";
    	}

    	public function endArray(depth:Int):String {
    		return "]";
    	}

    	public function firstEntry(depth:Int):String {
    		return "";
    	}

    	public function entrySeperator(depth:Int):String {
    		return ",";
    	}

    	public function keyValueSeperator(depth:Int):String {
    		return ":";
    	}
    }
    public function new(vjson:String, ?vfileName:String = "JSON Data", ?stringProcessor:String->Dynamic = null) {
    		json = vjson;
    		fileName = vfileName;
    		currentLine = 1;
    		lastSymbolQuoted = false;
    		pos = 0;
    		floatRegex = ~/^-?[0-9]*\.[0-9]+$/;
    		intRegex = ~/^-?[0-9]+$/;
    		strProcessor = (stringProcessor == null ? defaultStringProcessor : stringProcessor);
    		cache = new Array();
    	}
}
