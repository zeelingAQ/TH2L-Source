package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import openfl.display.BitmapData;
import openfl.utils.Assets;
import freak.chart.ChartLoader;
import freak.chart.SongChart;
import freak.play.Session;

/**
 * 打歌：真实 0.6 谱面（Erazor / 154 BPM / 276 音符 / 439 事件 / 3 段变速）。
 * 舞台背景取 0.6 images/stages/limestreet/day，判定线与音符用 0.6 ui/note.png 分轨染色。
 */
class PlayState extends FlxState {
	static var LANE_COLORS:Array<Int> = [0xFFC24B99, 0xFF00C8D7, 0xFF12C21A, 0xFFD63A3F];
	static inline var STRUM_Y = 600.0;

	var chart:SongChart;
	var session:Session;
	var noteSprites:Array<FlxSprite> = [];
	var hud:FlxText;
	var rating:FlxText;
	var comboText:FlxText;
	var started:Bool = false;
	var startDelay:Float = 0;

	public function new() super();

	function img(n:String):BitmapData return Assets.getBitmapData("assets/menu/" + n + ".png");

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF101018;
		Input.init();

		var sky = new FlxSprite();
		sky.loadGraphic(img("stage/sky"));
		sky.origin.set(0, 0);
		var k = FlxG.width / sky.width;
		sky.scale.set(k, k);
		sky.alpha = 0.95;
		add(sky);

		var bd = new FlxSprite();
		bd.loadGraphic(img("stage/builds0"));
		bd.origin.set(0, 0);
		bd.scale.set(k, k);
		bd.y = FlxG.height - bd.height - 40;
		add(bd);

		var fr = new FlxSprite();
		fr.loadGraphic(img("stage/front"));
		fr.origin.set(0, 0);
		fr.scale.set(k, k);
		fr.y = FlxG.height - fr.height;
		add(fr);

		var dark = new FlxSprite(0, 0);
		dark.makeGraphic(FlxG.width, FlxG.height, 0x66000000);
		add(dark);

		chart = ChartLoader.loadNative(Assets.getText("assets/charts/bf-erazor.json"));
		session = new Session(chart, false);
		session.scroller.strumY = STRUM_Y;
		session.scroller.laneWidth = 112;

		for (l in 0...4) {
			var r = new FlxSprite(0, 0);
			r.loadGraphic(img("notes/note"));
			r.setGraphicSize(96, 96);
			r.updateHitbox();
			r.x = session.scroller.laneX(0, l, 1) + 8;
			r.y = STRUM_Y - 48;
			r.color = LANE_COLORS[l];
			r.alpha = 0.28;
			add(r);
		}

		hud = new FlxText(16, 10, 1240, "", 16);
		hud.color = 0xFFEDEDF4;
		add(hud);

		comboText = new FlxText(0, 150, FlxG.width, "", 64);
		comboText.color = 0xFFFFFFFF;
		comboText.alignment = "center";
		add(comboText);

		rating = new FlxText(0, 300, FlxG.width, "READY — 点击屏幕开始", 22);
		rating.color = 0xFFFFC85A;
		rating.alignment = "center";
		add(rating);

		for (i in 0...120) {
			var sp = new FlxSprite(0, -200);
			sp.loadGraphic(img("notes/note"));
			sp.setGraphicSize(88, 88);
			sp.updateHitbox();
			sp.visible = false;
			add(sp);
			noteSprites.push(sp);
		}
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);

		if (!started) {
			startDelay += elapsed;
			hud.text = chart.meta.title + "  ·  " + chart.bpm + " BPM  ·  " + Std.string(chart.notes.length) + " notes  ·  " + Std.string(chart.events.length) + " events";
			if (startDelay > 0.4 && (Input.take() || FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.ENTER)) {
				started = true;
				FlxG.sound.playMusic("assets/music/inst.ogg", 0.9);
				rating.text = "";
			}
			return;
		}

		var pos:Float = (FlxG.sound.music != null && FlxG.sound.music.playing) ? FlxG.sound.music.time : 0;
		session.update(pos);

		var vis = session.visibleNotes();
		for (i in 0...noteSprites.length) {
			var sp = noteSprites[i];
			if (i >= vis.length) sp.visible = false;
			else {
				var n = vis[i];
				sp.visible = true;
				sp.x = session.scroller.laneX(n.strumline, n.lane, 1) + 12;
				sp.y = session.scroller.yFor(n.data, session.conductor.songPosition) - 44;
				sp.color = LANE_COLORS[n.lane % 4];
			}
		}

		if (Input.take()) {
			var lane = Std.int(Input.x / (FlxG.width / 4));
			if (lane < 0) lane = 0;
			if (lane > 3) lane = 3;
			var hit = session.press(0, lane);
			rating.text = (hit != null) ? hit.rating.toUpperCase() + "  +" + Std.string(session.stats.score) : "MISS";
		}

		comboText.text = session.stats.combo > 2 ? Std.string(session.stats.combo) : "";
		hud.text = chart.meta.title + "   SCORE " + Std.string(session.stats.score)
			+ "   ACC " + Std.string(Math.round(session.accuracy() * 10000) / 100) + "%"
			+ "   MISS " + Std.string(session.stats.miss) + "   MAXCOMBO " + Std.string(session.stats.maxCombo);

		if (session.finished) {
			if (FlxG.sound.music != null && FlxG.sound.music.playing) FlxG.sound.music.stop();
			rating.text = "FINISHED  SCORE " + Std.string(session.stats.score) + "   点击回主菜单";
			if (Input.take()) FlxG.switchState(new MenuState());
		}
	}
}
