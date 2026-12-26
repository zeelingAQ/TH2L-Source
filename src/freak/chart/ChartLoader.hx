package freak.chart;

import freak.chart.SongChart;

/**
 * 谱面读取。
 * 两条入口：
 *   1) loadNative()  —— 0.6 的 "freak-engine" 格式（本工程 data/bf-erazor.json 是网页版真包里的原文件）
 *   2) loadLegacy()  —— 0.5 官方包 assets/modpack/data/** 里的旧格式（player1/notes[].sectionNotes），
 *                       引擎内部由 PsychImporter/CodenameImporter 转换；这里复刻转换规则。
 */
class ChartLoader {
	public static function loadNative(json:String):SongChart {
		var raw:Dynamic = haxe.Json.parse(json);
		var c = new SongChart();
		c.format = field(raw, "format", SongChart.FORMAT_ID);
		c.song = field(raw, "song", "");
		c.bpm = num(raw, "bpm", 120);
		c.speed = num(raw, "speed", 1);
		c.gfVersion = field(raw, "gfVersion", "gf");
		c.player1 = field(raw, "player1", "bf");
		c.player2 = field(raw, "player2", "dad");
		c.stage = field(raw, "stage", "stage");

		var m = raw.meta;
		if (m != null) c.meta = {artist: field(m, "artist", ""), charter: field(m, "charter", ""), title: field(m, "title", c.song)};

		for (tc in iter(raw.timeChanges)) {
			c.timeChanges.push({t: num(tc, "t", 0), bpm: num(tc, "bpm", c.bpm)});
		}
		if (c.timeChanges.length == 0) c.timeChanges.push({t: 0, bpm: c.bpm});
		c.timeChanges.sort(function(a, b) return a.t < b.t ? -1 : (a.t > b.t ? 1 : 0));

		for (s in iter(raw.strumlines)) {
			c.strumlines.push({
				character: field(s, "character", c.player2),
				hideEmpty: truth(field(s, "hideEmpty", "false")),
				playable: truth(field(s, "playable", "false"))
			});
		}

		for (n in iter(raw.notes)) {
			c.notes.push({t: num(n, "t", 0), d: Std.int(num(n, "d", 0)), p: Std.int(num(n, "p", 0)), l: num(n, "l", 0)});
		}
		c.notes.sort(function(a, b) return a.t < b.t ? -1 : (a.t > b.t ? 1 : 0));

		for (e in iter(raw.events)) {
			c.events.push({
				t: num(e, "t", 0),
				name: field(e, "name", ""),
				k: Std.int(num(e, "k", 0)),
				v1: e.v1 == null ? null : Std.string(e.v1),
				params: e.p
			});
		}
		c.events.sort(function(a, b) return a.t < b.t ? -1 : (a.t > b.t ? 1 : 0));

		// 方向数：由数据反推（0.6 的 8K 谱面会出现 d>=4）
		var maxD = 3;
		for (n in c.notes) if (n.d > maxD) maxD = n.d;
		c.keysPerStrumline = maxD >= 4 ? 8 : 4;
		if (c.strumlines.length == 0) {
			c.strumlines = [
				{character: c.player2, hideEmpty: false, playable: false},
				{character: c.player1, hideEmpty: false, playable: true}
			];
		}
		return c;
	}

	/**
	 * 旧格式（0.5 包 / PSYCH 系）→ freak-engine 模型。
	 * 旧格式 notes 是按 section 分组的：{sectionBeats, sectionNotes[[t, d, sustainMs]]}，t 已是毫秒。
	 */
	public static function loadLegacy(json:String):SongChart {
		var raw:Dynamic = haxe.Json.parse(json);
		var c = new SongChart();
		c.format = "legacy";
		c.song = field(raw, "song", "");
		c.bpm = num(raw, "bpm", 120);
		c.speed = num(raw, "speed", 1);
		c.player1 = field(raw, "player1", "bf");
		c.player2 = field(raw, "player2", "dad");
		c.gfVersion = field(raw, "gfVersion", "gf");
		c.stage = field(raw, "stage", "stage");
		c.meta = {artist: field(raw, "artist", ""), charter: field(raw, "charter", ""), title: c.song};
		c.timeChanges.push({t: 0, bpm: c.bpm});

		var sections = iter(raw.notes);
		var sectionBeats = num(raw, "sectionBeats", 4);
		for (sec in sections) {
			var sb = num(sec, "sectionBeats", sectionBeats);
			if (sb > 0) sectionBeats = sb;
			for (entry in iter(sec.sectionNotes)) {
				var arr:Array<Dynamic> = cast entry;
				if (arr.length < 2) continue;
				var t:Float = cast arr[0];
				var d:Int = Std.int(cast arr[1]);
				var sus:Float = arr.length > 2 && arr[2] != null ? cast arr[2] : 0;
				if (t < 0) continue; // 旧引擎用 -1 标记被删除的音符
				var lane = d % 4;
				var side = d >= 4 ? 1 : 0;
				if (d >= 8) { lane = d % 4; side = 1; }
				c.notes.push({t: t, d: lane, p: side, l: sus});
			}
		}
		c.notes.sort(function(a, b) return a.t < b.t ? -1 : (a.t > b.t ? 1 : 0));
		c.strumlines = [
			{character: c.player2, hideEmpty: false, playable: false},
			{character: c.player1, hideEmpty: false, playable: true}
		];
		return c;
	}

	// ---- 容错取值 ----
	static inline function field(o:Dynamic, k:String, def:String):String {
		if (o == null) return def;
		var v:Dynamic = Reflect.field(o, k);
		return v == null ? def : Std.string(v);
	}

	static inline function num(o:Dynamic, k:String, def:Float):Float {
		if (o == null) return def;
		var v:Dynamic = Reflect.field(o, k);
		if (v == null) return def;
		if (Std.isOfType(v, Int) || Std.isOfType(v, Float)) return cast v;
		var f = Std.parseFloat(Std.string(v));
		return Math.isNaN(f) ? def : f;
	}

	static inline function truth(v:Dynamic):Bool {
		var s = Std.string(v).toLowerCase();
		return s == "true" || s == "1";
	}

	static function iter(v:Dynamic):Array<Dynamic> {
		if (v == null) return [];
		var a:Array<Dynamic> = cast v;
		return a == null ? [] : a;
	}
}
