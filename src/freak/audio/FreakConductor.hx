package freak.audio;

import freak.chart.SongChart;
import freak.chart.TimeChangeData;

/**
 * 节拍/时间轴（对应引擎里的 backend/audio/FreakConductor.hx）。
 *
 * 事实依据（均可从数据反推验证）：
 *   - 谱面时间轴单位是毫秒；crochet = 60000 / bpm。
 *   - timeChanges 可中途变速，变速点之间按各自 bpm 积分出 beat。
 *   - bf-erazor 首个音符 t=12467.5325、bpm=154 → beat 恰好 = 32.0000（见 tests）。
 *
 * 判定窗口沿用 FNF 系惯例（sick 45 / good 90 / bad 135 / shit 160 毫秒）。
 */
class FreakConductor {
	public static inline var SICK:Float = 45;
	public static inline var GOOD:Float = 90;
	public static inline var BAD:Float = 135;
	public static inline var SHIT:Float = 160;

	public var changes:Array<TimeChangeData>;
	/** 音频时钟（毫秒）。真实引擎里由 FlxG.sound 的 position 驱动。 */
	public var songPosition:Float = 0;
	/** 全局偏移（毫秒），正数=谱面整体延后 */
	public var offset:Float = 0;

	/** 拍号（谱面事件 "Time Signature Change" 会改它）。默认 4/4。 */
	public var sigNumerator:Int = 4;
	public var sigDenominator:Int = 8;

	var beatsAtChange:Array<Float> = [];

	public function new(changes:Array<TimeChangeData>) {
		this.changes = changes == null || changes.length == 0 ? [{t: 0, bpm: 120}] : changes.copy();
		this.changes.sort(function(a, b) return a.t < b.t ? -1 : (a.t > b.t ? 1 : 0));
		var beat:Float = 0;
		for (i in 0...this.changes.length) {
			if (i > 0) {
				var prev = this.changes[i - 1];
				beat += (this.changes[i].t - prev.t) * prev.bpm / 60000;
			}
			beatsAtChange.push(beat);
		}
	}

	public static function fromChart(c:SongChart):FreakConductor {
		return new FreakConductor(c.timeChanges);
	}

	public function crochet():Float {
		return 60000 / bpmAt(songPosition);
	}

	/** 一个 step 的毫秒数：分母 4 → 1/4 拍；分母 8 → 1/8 拍（即 crochet/2） */
	public function stepCrochet():Float {
		return crochet() * (4 / sigDenominator);
	}

	/** 拍号：分母决定 step 长度，分子决定每小节 step 数 */
	public function applyTimeSignature(numerator:Int, denominator:Int):Void {
		if (numerator > 0) sigNumerator = numerator;
		if (denominator > 0) sigDenominator = denominator;
	}

	public function stepsPerMeasure():Int return sigNumerator;

	public function bpmAt(t:Float):Float {
		var bpm = changes[0].bpm;
		for (ch in changes) {
			if (t >= ch.t) bpm = ch.bpm; else break;
		}
		return bpm;
	}

	/** 时间(ms) → 拍号（可为小数，可为负） */
	public function beatAt(t:Float):Float {
		var idx = 0;
		for (i in 0...changes.length) if (t >= changes[i].t) idx = i;
		var ch = changes[idx];
		return beatsAtChange[idx] + (t - ch.t) * ch.bpm / 60000;
	}

	/** 拍号 → 时间(ms) */
	public function timeAtBeat(b:Float):Float {
		var idx = 0;
		for (i in 0...changes.length) if (b >= beatsAtChange[i]) idx = i;
		var ch = changes[idx];
		return ch.t + (b - beatsAtChange[idx]) * 60000 / ch.bpm;
	}

	/** 当前拍内的细分步（0..3），以及是否刚好落在拍上 */
	public function stepInBeat():Float {
		var b = beatAt(songPosition);
		return (b - Math.floor(b)) * 4;
	}

	public function beat():Float return beatAt(songPosition);
	public function step():Float return beatAt(songPosition) * 4;

	/** 按音频时钟推进（由播放器每帧调用） */
	public function update(audioPositionMs:Float):Void {
		songPosition = audioPositionMs - offset;
	}

	/** 判定：返回 -1 提前 / 0 完美 / 1 延后，配合档位 */
	public function judge(noteTime:Float):{diff:Float, rating:String} {
		var diff = songPosition - noteTime;
		var a = Math.abs(diff);
		var rating = a <= SICK ? "sick" : a <= GOOD ? "good" : a <= BAD ? "bad" : a <= SHIT ? "shit" : "miss";
		return {diff: diff, rating: rating};
	}

	/** 该音符是否已经过了最长判定窗口（可判 miss） */
	public function expired(noteTime:Float):Bool {
		return songPosition - noteTime > SHIT;
	}
}
