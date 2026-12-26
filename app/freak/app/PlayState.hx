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
 * 打歌：真正的 0.6 谱面 + 0.6 音频 + 0.6 舞台与音符贴图。
 * 工程内置完整 0.6 素材树（charts / audio / images / ui / fonts / lang / data），
 * 每首歌从 assets/charts/<id>/<id>.json 与 assets/audio/music/<id>/inst.ogg 读。
 */
class PlayState extends FlxState {
	static var LANE_COLORS:Array<Int> = [0xFFC24B99, 0xFF00C8D7, 0xFF12C21A, 0xFFD63A3F];
	static inline var STRUM_Y = 600.0;

	var songId:String;
	var chart:SongChart;
	var session:Session;
	var noteSprites:Array<FlxSprite> = [];
	var hud:FlxText;
	var rating:FlxText;
	var comboText:FlxText;
	var started:Bool = false;
	var startDelay:Float = 0;
	var loadError:Bool = false;

	public function new(song:String) {
		super();
		this.songId = song;
	}

	function full(n:String):BitmapData return Assets.getBitmapData("assets/" + n + ".png");

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF101018;
		Input.init();

		var sky = new FlxSprite();
		sky.loadGraphic(full("images/stages/limestreet/day/sky"));
		sky.origin.set(0, 0);
		var k = FlxG.width / sky.width;
		sky.scale.set(k, k);
		add(sky);

		var bd = new FlxSprite();
		bd.loadGraphic(full("images/stages/limestreet/day/builds0"));
		bd.origin.set(0, 0);
		bd.scale.set(k, k);
		bd.y = FlxG.height - bd.height - 40;
		add(bd);

		var fr = new FlxSprite();
		fr.loadGraphic(full("images/stages/limestreet/day/front"));
		fr.origin.set(0, 0);
		fr.scale.set(k, k);
		fr.y = FlxG.height - fr.height;
		add(fr);

		var dark = new FlxSprite(0, 0);
		dark.makeGraphic(FlxG.width, FlxG.height, 0x55000000);
		add(dark);

		hud = new FlxText(16, 10, 1240, "", 16);
		hud.color = 0xFFEDEDF4;
		add(hud);

		comboText = new FlxText(0, 150, FlxG.width, "", 64);
		comboText.color = 0xFFFFFFFF;
		comboText.alignment = "center";
		add(comboText);

		rating = new FlxText(0, 300, FlxG.width, "正在读取谱面…", 22);
		rating.color = 0xFFFFC85A;
		rating.alignment = "center";
		add(rating);

		var json:String = null;
		var path = "assets/charts/" + songId + "/" + songId + ".json";
		if (Assets.exists(path)) json = Assets.getText(path);
		if (json == null) {
			loadError = true;
			rating.text = "找不到谱面 " + path;
			return;
		}
		chart = ChartLoader.loadNative(json);
		session = new Session(chart, false);
		session.scroller.strumY = STRUM_Y;
		session.scroller.laneWidth = 112;

		for (l in 0...4) {
			var r = new FlxSprite(0, 0);
			r.loadGraphic(full("ui/note"));
			r.setGraphicSize(96, 96);
			r.updateHitbox();
			r.x = session.scroller.laneX(0, l, 1) + 8;
			r.y = STRUM_Y - 48;
			r.color = LANE_COLORS[l];
			r.alpha = 0.28;
			add(r);
		}

		for (i in 0...140) {
			var sp = new FlxSprite(0, -200);
			sp.loadGraphic(full("ui/note"));
			sp.setGraphicSize(88, 88);
			sp.updateHitbox();
			sp.visible = false;
			add(sp);
			noteSprites.push(sp);
		}

		rating.text = "READY — 点击屏幕开始";
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		if (loadError) {
			if (Input.take() || FlxG.keys.justPressed.ESCAPE) FlxG.switchState(new MenuState());
			return;
		}

		if (!started) {
			startDelay += elapsed;
			hud.text = songId + "   " + chart.bpm + " BPM   " + Std.string(chart.notes.length) + " notes   "
				+ Std.string(chart.events.length) + " events   " + Std.string(chart.timeChanges.length) + " 段变速";
			if (startDelay > 0.4 && (Input.take() || FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.ENTER)) {
				started = true;
				var audio = "assets/audio/music/" + songId + "/inst.ogg";
				if (Assets.exists(audio)) FlxG.sound.playMusic(audio, 0.9);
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
		hud.text = songId + "   SCORE " + Std.string(session.stats.score)
			+ "   ACC " + Std.string(Math.round(session.accuracy() * 10000) / 100) + "%"
			+ "   MISS " + Std.string(session.stats.miss) + "   MAX " + Std.string(session.stats.maxCombo);

		if (session.finished) {
			if (FlxG.sound.music != null && FlxG.sound.music.playing) FlxG.sound.music.stop();
			rating.text = "FINISHED  SCORE " + Std.string(session.stats.score) + "   点击回主菜单";
			if (Input.take()) FlxG.switchState(new MenuState());
		}
	}
}
