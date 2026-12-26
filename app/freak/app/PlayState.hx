package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import freak.chart.ChartLoader;
import freak.chart.SongChart;
import freak.play.ActiveNote;
import freak.play.Session;

/**
 * 打歌：用真实 0.6 谱面（Erazor，154bpm，276 音符）驱动 Session / NoteScroller / FreakConductor。
 * 判定线在 y=600 上滚；音频用 assets/music/inst.ogg，时间轴取音频播放位置。
 */
class PlayState extends FlxState {
	static var LANE_COLORS = [0xFFC24B99, 0xFF00C8D7, 0xFF12C21A, 0xFFD63A3F];
	static inline var STRUM_Y = 600.0;

	var chart:SongChart;
	var session:Session;
	var noteSprites:Array<FlxSprite> = [];
	var receptors:Array<FlxSprite> = [];
	var hud:FlxText;
	var rating:FlxText;
	var started:Bool = false;
	var startDelay:Float = 0;

	public function new() super();

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF101018;
		chart = ChartLoader.loadNative(openfl.utils.Assets.getText("assets/charts/bf-erazor.json"));
		session = new Session(chart, false);
		session.scroller.strumY = STRUM_Y;
		session.scroller.laneWidth = 96;

		var lanes = 4;
		for (l in 0...lanes) {
			var r = new FlxSprite(session.scroller.laneX(0, l, 1));
			r.y = STRUM_Y;
			r.makeGraphic(92, 18, LANE_COLORS[l]);
			r.alpha = 0.35;
			add(r);
			receptors.push(r);
		}

		hud = new FlxText(16, 12, 900, chart.meta.title + "  ·  " + chart.bpm + " BPM  ·  " + Std.string(chart.notes.length) + " notes", 16);
		hud.color = 0xFFEDEDF4;
		add(hud);

		rating = new FlxText(16, 40, 900, "READY — 点击屏幕开始", 14);
		rating.color = 0xFFFFC85A;
		add(rating);

		for (i in 0...90) {
			var sp = new FlxSprite(0, -100);
			sp.makeGraphic(90, 16, 0xFFFFFFFF);
			sp.visible = false;
			add(sp);
			noteSprites.push(sp);
		}
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);

		if (!started) {
			startDelay += elapsed;
			if (startDelay > 0.35 && (FlxG.mouse.justPressed || FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.ENTER)) {
				started = true;
				FlxG.sound.playMusic("assets/music/inst.ogg", 0.9);
				rating.text = "";
			}
			return;
		}

		var pos:Float = (FlxG.sound.music != null && FlxG.sound.music.playing) ? FlxG.sound.music.time : 0;
		session.update(pos);

		// 渲染可视音符
		var vis = session.visibleNotes();
		for (i in 0...noteSprites.length) {
			var sp = noteSprites[i];
			if (i >= vis.length) sp.visible = false;
			else {
				var n:ActiveNote = vis[i];
				sp.visible = true;
				sp.x = session.scroller.laneX(n.strumline, n.lane, 1);
				sp.y = session.scroller.yFor(n.data, session.conductor.songPosition);
				sp.color = LANE_COLORS[n.lane % 4];
			}
		}

		// 触控：屏幕分四列，按下判该 lane
		if (FlxG.mouse.justPressed) {
			var lane = Std.int(FlxG.mouse.x / (FlxG.width / 4));
			if (lane < 0) lane = 0;
			if (lane > 3) lane = 3;
			var hit = session.press(0, lane);
			if (hit != null) rating.text = hit.rating.toUpperCase() + "  (+" + Std.string(session.stats.score) + ")";
			else rating.text = "MISS CLICK";
		}

		hud.text = chart.meta.title + "   score " + Std.string(session.stats.score) + "   combo " + Std.string(session.stats.combo)
			+ "   acc " + Std.string(Math.round(session.accuracy() * 10000) / 100) + "%   miss " + Std.string(session.stats.miss);

		if (session.finished) {
			FlxG.sound.music.stop();
			rating.text = "FINISHED — 点击回到主菜单";
			if (FlxG.mouse.justPressed) FlxG.switchState(new MenuState());
		}
	}
}
