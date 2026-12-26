package freak.chart;

/**
 * 0.6 谱面数据模型。
 * 字段名与语义全部来自真实谱面（assets/charts 下各曲目的 json，format="freak-engine"）实测：
 *   notes: {t:毫秒, d:方向(0-3 四键 / 0-7 八键), p:轨线索引, l?:长条长度毫秒}
 *   events: {t, name, k:变体号, v1?:字符串参数, p?:参数对象}
 *   timeChanges: [{t, bpm}]  按 t 升序
 *   strumlines: [{character, hideEmpty, playable}]
 */
class SongChart {
	public static inline var FORMAT_ID:String = "freak-engine";

	public var format:String = FORMAT_ID;
	public var song:String = "";
	public var bpm:Float = 120;
	public var speed:Float = 1.0;
	public var gfVersion:String = "gf";
	public var player1:String = "bf";
	public var player2:String = "dad";
	public var stage:String = "stage";
	public var meta:MetaData;
	public var timeChanges:Array<TimeChangeData> = [];
	public var strumlines:Array<StrumlineData> = [];
	public var events:Array<EventData> = [];
	public var notes:Array<NoteData> = [];

	/** 合法方向数：每轨线 4 键（d 0-3）或 8 键（d 0-7） */
	public var keysPerStrumline:Int = 4;

	public function new() {
		meta = {artist: "", charter: "", title: ""};
	}

	/** 该谱面覆盖的时间长度（毫秒），长条计入尾端 */
	public function duration():Float {
		var end:Float = 0;
		for (n in notes) {
			var e = n.t + n.l;
			if (e > end) end = e;
		}
		for (ev in events) if (ev.t > end) end = ev.t;
		return end;
	}

	/** 按轨线分组，返回 [轨线索引][方向] → 音符数组，已按时间升序 */
	public function notesByStrumline():Array<Array<Array<NoteData>>> {
		var out = [];
		for (p in 0...strumlines.length) {
			var lanes = [];
			for (d in 0...keysPerStrumline) lanes.push([]);
			out.push(lanes);
		}
		for (n in notes) {
			if (n.p < 0 || n.p >= out.length) continue;
			var lane = out[n.p];
			if (n.d < 0 || n.d >= lane.length) continue;
			lane[n.d].push(n);
		}
		for (lanes in out) for (lane in lanes) lane.sort(function(a, b) return a.t < b.t ? -1 : (a.t > b.t ? 1 : 0));
		return out;
	}
}
