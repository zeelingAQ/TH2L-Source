package freak.ui;

import haxe.Json;

/**
 * 文案解析：0.6 的 .lang（key=value）为主，0.5 的 CSV（main/options/lang/shop/flash/manual）作补充。
 * 规则：一个界面项先查 0.6 键；0.6 没有（或为空）就落到 0.5 的同义键。
 */
class Lang {
	public var table(default, null):Map<String, String> = new Map();
	public var legacy(default, null):Map<String, String> = new Map();

	public function new() {}

	public static function load(json:String):Lang {
		var l = new Lang();
		var raw:Dynamic = Json.parse(json);
		var en:Dynamic = Reflect.field(raw, "en");
		var v05:Dynamic = Reflect.field(raw, "v05");
		for (k in Reflect.fields(en)) l.table.set(k, Std.string(Reflect.field(en, k)));
		for (k in Reflect.fields(v05)) l.legacy.set(k, Std.string(Reflect.field(v05, k)));
		return l;
	}

	public function has06(key:String):Bool return table.exists(key);

	/** 0.6 优先；fallback 为 0.5 键（如 "v05.main.NOVEL"） */
	public inline function t(key:String, ?fallback:String):String {
		if (table.exists(key) && table.get(key) != "") return table.get(key);
		if (fallback != null && legacy.exists(fallback)) return legacy.get(fallback);
		return key; // 都没有 → 原样返回键，便于暴露缺失
	}

	public inline function t05(key:String):String return legacy.exists(key) ? legacy.get(key) : key;

	public function missingKeys(keys:Array<String>):Array<String> {
		return [for (k in keys) if (!table.exists(k)) k];
	}
}
