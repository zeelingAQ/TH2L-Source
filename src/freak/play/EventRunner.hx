package freak.play;

import freak.chart.SongChart;
import freak.chart.EventData;
import freak.audio.FreakConductor;
import freak.camera.CameraRig;

/**
 * 谱面事件执行器。
 * 事件名/参数结构来自 0.6 真实谱面（bf-erazor.json 共 439 条，实测出现的类型）：
 *   camBop / coolBop / fight / basicHit            —— 镜头呼吸、演出触发器
 *   cameraZoom  p{zoom, ease, time}                —— 平滑缩放，time 单位为秒
 *   cameraFocus p{point:Player|Opponent|Girlfriend, ease, time}
 *   cameraMode  v1=opponent|player                 —— 跟随目标切换
 *   Time Signature Change p{numerator, denominator} —— 改拍号
 * 未知事件按原引擎行为：跳过，不报错。
 */
class EventRunner {
	public var events:Array<EventData>;
	public var cursor:Int = 0;
	public var camera:CameraRig;
	public var conductor:FreakConductor;
	public var log:Array<String> = [];

	/** 角色锚点（世界坐标），由渲染层提供 */
	public var anchors(default, null):Map<String, {x:Float, y:Float}> = new Map();

	public function new(chart:SongChart, camera:CameraRig, conductor:FreakConductor) {
		this.events = chart.events;
		this.camera = camera;
		this.conductor = conductor;
		anchors.set("Player", {x: 0, y: 0});
		anchors.set("Opponent", {x: 0, y: 0});
		anchors.set("Girlfriend", {x: 0, y: 0});
	}

	public function setAnchor(kind:String, x:Float, y:Float):Void {
		anchors.set(kind, {x: x, y: y});
	}

	/** 把 songPosition 之前的事件全部执行掉 */
	public function update(songPosition:Float):Void {
		while (cursor < events.length && events[cursor].t <= songPosition) {
			fire(events[cursor], songPosition);
			cursor++;
		}
	}

	public function fire(e:EventData, now:Float):Void {
		switch (e.name) {
			case "camBop":
				camera.bop(1.0);
			case "coolBop":
				camera.bop(1.4);
			case "cameraZoom":
				var p = e.params;
				if (p != null) {
					var z:Float = num(p, "zoom", camera.zoom);
					var ease:String = str(p, "ease", "linear");
					var secs:Float = num(p, "time", 0);
					camera.zoomTo(z, now, secs * 1000, ease);
					log.push('t=$now cameraZoom → $z / $ease / ${secs}s');
				}
			case "cameraFocus":
				var p = e.params;
				if (p != null) {
					var point:String = str(p, "point", "Player");
					var a = anchors.get(point);
					if (a != null) camera.follow(a.x, a.y);
					log.push('t=$now cameraFocus → $point');
				}
			case "cameraMode":
				var side = e.v1 == null ? "opponent" : e.v1;
				var a = anchors.get(side == "player" ? "Player" : "Opponent");
				if (a != null) camera.follow(a.x, a.y);
				log.push('t=$now cameraMode → $side');
			case "Time Signature Change":
				var p = e.params;
				if (p != null) {
					var n = Std.int(num(p, "numerator", conductor.sigNumerator));
					var d = Std.int(num(p, "denominator", conductor.sigDenominator));
					conductor.applyTimeSignature(n, d);
					log.push('t=$now 拍号 → $n/$d');
				}
			default:
				// fight / basicHit / autoBeats / 空名事件等：只是演出触发器，核心链路上无副作用
		}
	}

	static inline function num(o:Dynamic, k:String, def:Float):Float {
		var v:Dynamic = Reflect.field(o, k);
		if (v == null) return def;
		var f = Std.parseFloat(Std.string(v));
		return Math.isNaN(f) ? def : f;
	}

	static inline function str(o:Dynamic, k:String, def:String):String {
		var v:Dynamic = Reflect.field(o, k);
		return v == null ? def : Std.string(v);
	}
}
