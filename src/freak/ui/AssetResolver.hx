package freak.ui;

import haxe.Json;

/**
 * 素材优先级解析：界面/图片一律先用 0.6，0.6 没有才落到 0.5。
 * 数据来自 data/assets-map.json（由网页版 assets/ 与 0.5 官方 WIN 包的文件清单实测生成）：
 *   both   两边同名文件 121 个
 *   only06 只在 0.6 有 596 个
 *   only05 只在 0.5 有 644 个
 */
class AssetResolver {
	var both:Map<String, {v06:String, v05:String}> = new Map();
	var only06:Map<String, String> = new Map();
	var only05:Map<String, String> = new Map();

	public function new() {}

	public static function load(json:String):AssetResolver {
		var r = new AssetResolver();
		var raw:Dynamic = Json.parse(json);
		var b:Dynamic = Reflect.field(raw, "both");
		if (b != null) {
			for (k in Reflect.fields(b)) {
				var e:Dynamic = Reflect.field(b, k);
				r.both.set(k, {v06: Std.string(Reflect.field(e, "v06")), v05: Std.string(Reflect.field(e, "v05"))});
			}
		}
		var o6:Dynamic = Reflect.field(raw, "only06");
		if (o6 != null) for (k in Reflect.fields(o6)) r.only06.set(k, Std.string(Reflect.field(o6, k)));
		var o5:Dynamic = Reflect.field(raw, "only05");
		if (o5 != null) for (k in Reflect.fields(o5)) r.only05.set(k, Std.string(Reflect.field(o5, k)));
		return r;
	}

	/** 首选路径（0.6 优先） */
	public function primary(name:String):String {
		if (both.exists(name)) return both.get(name).v06;
		if (only06.exists(name)) return only06.get(name);
		if (only05.exists(name)) return only05.get(name);
		return "";
	}

	/** 0.6 缺失时的 0.5 回退路径；没有则空串 */
	public function fallback(name:String):String {
		if (both.exists(name)) return both.get(name).v05;
		if (only06.exists(name)) return "";
		if (only05.exists(name)) return only05.get(name);
		return "";
	}

	/** 实际生效来源："0.6" / "0.5" / "" */
	public function source(name:String):String {
		if (both.exists(name) || only06.exists(name)) return "0.6";
		if (only05.exists(name)) return "0.5";
		return "";
	}

	public function counts():{both:Int, only06:Int, only05:Int} {
		return {both: count(both), only06: count(only06), only05: count(only05)};
	}

	static function count(m:Map<String, Dynamic>):Int {
		var n = 0;
		for (_ in m.keys()) n++;
		return n;
	}
}
