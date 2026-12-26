package freak.play;

import freak.chart.SongChart;
import freak.chart.NoteData;
import freak.audio.FreakConductor;
import freak.camera.CameraRig;

/** 单个音符的运行时状态 */
class ActiveNote {
	public var data:NoteData;
	public var strumline:Int;
	public var lane:Int;
	public var hit:Bool = false;
	public var missed:Bool = false;
	public var rating:String = "";

	public function new(d:NoteData, strumline:Int, lane:Int) {
		this.data = d;
		this.strumline = strumline;
		this.lane = lane;
	}
}

/**
 * 无渲染的演奏内核：把 谱面 + 时钟 + 滚动 + 摄像机 串起来。
 * 可 headless 跑（tests/Verify.hx 就是用它跑真实谱面），也可被 flixel 的 PlayState 直接驱动。
 */
class Session {
	public var chart:SongChart;
	public var conductor:FreakConductor;
	public var scroller:NoteScroller;
	public var camera:CameraRig;

	public var notes:Array<ActiveNote> = [];
	public var stats = {sick: 0, good: 0, bad: 0, shit: 0, miss: 0, combo: 0, maxCombo: 0, score: 0};
	public var finished:Bool = false;

	public function new(chart:SongChart, ?downscroll:Bool = false) {
		this.chart = chart;
		this.conductor = FreakConductor.fromChart(chart);
		this.scroller = new NoteScroller(chart.speed, downscroll);
		this.camera = new CameraRig();
		for (n in chart.notes) notes.push(new ActiveNote(n, n.p, n.d));
		notes.sort(function(a, b) return a.data.t < b.data.t ? -1 : (a.data.t > b.data.t ? 1 : 0));
	}

	/** 由播放器的音频位置驱动（毫秒） */
	public function update(audioPositionMs:Float):Void {
		conductor.update(audioPositionMs);
		camera.update(conductor.songPosition, 16);
		// 过期音符判 miss
		for (n in notes) {
			if (n.hit || n.missed) continue;
			if (conductor.expired(n.data.t)) {
				n.missed = true;
				n.rating = "miss";
				stats.miss++;
				stats.combo = 0;
			}
		}
		if (conductor.songPosition > chart.duration() + 2000) finished = true;
	}

	/** 按下某轨线某方向的键；返回被击中的音符 */
	public function press(strumline:Int, lane:Int):Null<ActiveNote> {
		var best:Null<ActiveNote> = null;
		var bestAbs:Float = 1e9;
		for (n in notes) {
			if (n.hit || n.missed) continue;
			if (n.strumline != strumline || n.lane != lane) continue;
			var diff = Math.abs(conductor.songPosition - n.data.t);
			if (diff > FreakConductor.SHIT) continue;
			if (diff < bestAbs) {
				bestAbs = diff;
				best = n;
			}
		}
		if (best != null) {
			var j = conductor.judge(best.data.t);
			best.hit = true;
			best.rating = j.rating;
			Reflect.setField(stats, j.rating, Reflect.field(stats, j.rating) + 1);
			stats.combo++;
			if (stats.combo > stats.maxCombo) stats.maxCombo = stats.combo;
			stats.score += switch (j.rating) {
				case "sick": 350; case "good": 200; case "bad": 100; case "shit": 50; default: 0;
			};
		}
		return best;
	}

	/** 当前应渲染的音符（可视区内） */
	public function visibleNotes():Array<ActiveNote> {
		var out = [];
		for (n in notes) {
			if (n.hit || n.missed) continue;
			if (scroller.onScreen(n.data, conductor.songPosition)) out.push(n);
			else if (n.data.t - conductor.songPosition > 4000) break; // 后面的更远，提前退出
		}
		return out;
	}

	public function accuracy():Float {
		var total = stats.sick + stats.good + stats.bad + stats.shit + stats.miss;
		if (total == 0) return 1;
		var w = stats.sick * 1.0 + stats.good * 0.75 + stats.bad * 0.4 + stats.shit * 0.2;
		return w / total;
	}
}
