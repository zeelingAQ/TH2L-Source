package freak.play;

import freak.chart.NoteData;

/**
 * 音符滚动/命中几何（对应引擎里 PlayState + backend/objects 的滚动逻辑）。
 * 经典 FNF 位移公式：位移 = 时间差(ms) × 0.45 × speed。
 * 上滚（默认）：未来音符在上方（y 更小）；下滚：未来音符在下方。
 */
class NoteScroller {
	public var strumY:Float = 50;
	public var downscroll:Bool = false;
	public var speed:Float = 1;
	public var laneWidth:Float = 112;
	/** 命中检测的纵向容差（像素） */
	public var hitTolerance:Float = 60;

	public function new(speed:Float = 1, downscroll:Bool = false, strumY:Float = 50) {
		this.speed = speed;
		this.downscroll = downscroll;
		this.strumY = strumY;
	}

	public inline function pxPerMs():Float return 0.45 * speed;

	public function yFor(note:NoteData, songPosition:Float):Float {
		var d = (note.t - songPosition) * pxPerMs();
		return downscroll ? strumY + d : strumY - d;
	}

	public function tailYFor(note:NoteData, songPosition:Float):Float {
		var end = {t: note.t + note.l, d: note.d, p: note.p, l: 0.0};
		return yFor(end, songPosition);
	}

	public function laneX(strumline:Int, lane:Int, strumlines:Int):Float {
		var perStrum = 4 * laneWidth;
		var gap = 60.0;
		var total = strumlines * perStrum + (strumlines - 1) * gap;
		var startX = (1280 - total) / 2;
		return startX + strumline * (perStrum + gap) + lane * laneWidth;
	}

	/** 是否进入可视区（超界即可回收/生成） */
	public function onScreen(note:NoteData, songPosition:Float, screenH:Float = 720):Bool {
		var y = yFor(note, songPosition);
		return y > -200 && y < screenH + 200;
	}

	/** 音符与判定线的像素距离（用于视觉判定反馈） */
	public function distanceToStrum(note:NoteData, songPosition:Float):Float {
		return Math.abs(yFor(note, songPosition) - strumY);
	}
}
