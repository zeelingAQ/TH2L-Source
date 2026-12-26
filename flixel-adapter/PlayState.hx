package freak.states;

import flixel.FlxState;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import freak.chart.SongChart;
import freak.chart.ChartLoader;
import freak.play.Session;
import freak.play.ActiveNote;
import freak.play.EventRunner;

/**
 * 【未随本工程编译验证】—— 本文件放在 flixel-adapter/ 下，不在默认 classpath 里。
 * 作用：演示把已验证的无渲染内核（Session / EventRunner）接到 HaxeFlixel 的接线方式。
 * 需要 haxelib flixel + lime，且工程 hxml 里加上 -cp flixel-adapter。 
 */
class PlayState extends FlxState {
	var chart:SongChart;
	var session:Session;
	var events:EventRunner;
	var sprites:Array<FlxSprite> = [];
	var hud:FlxText;

	override public function create():Void {
		super.create();
		chart = ChartLoader.loadNative(Assets.getText("assets/charts/bf-erazor/bf-erazor.json"));
		session = new Session(chart, false);
		events = new EventRunner(chart, session.camera, session.conductor);

		hud = new FlxText(10, 10, 0, "", 16);
		hud.color = FlxColor.WHITE;
		add(hud);
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);

		// 音频时钟驱动一切（真实引擎也是这么做的）
		var pos = FlxG.sound.music != null ? FlxG.sound.music.time : FlxG.game.ticks;
		session.update(pos);
		events.update(session.conductor.songPosition);

		// 输入 → 判定
		var binds:Array<Array<flixel.input.keyboard.FlxKey>> = [
			[flixel.input.keyboard.FlxKey.A, flixel.input.keyboard.FlxKey.S, flixel.input.keyboard.FlxKey.D, flixel.input.keyboard.FlxKey.F]
		];
		for (i in 0...4) {
			if (FlxG.keys.anyJustPressed(binds[0].slice(i, i + 1))) {
				session.press(1, i); // 轨线 1 = 玩家
			}
		}

		// 同步精灵：按可视音符重建（演示用，正式版应做对象池）
		for (s in sprites) s.kill();
		sprites = [];
		for (n in session.visibleNotes()) {
			var spr = new FlxSprite();
			spr.makeGraphic(50, 50, 0xFF00FFFF);
			spr.x = session.scroller.laneX(n.strumline, n.lane, chart.strumlines.length);
			spr.y = session.scroller.yFor(n.data, session.conductor.songPosition);
			sprites.push(spr);
			add(spr);
		}

		// 摄像机：把 CameraRig 的状态映射到 flixel 相机
		var cam = session.camera.update(session.conductor.songPosition, elapsed * 1000);
		FlxG.camera.scroll.x = cam.x - FlxG.width / 2 / session.camera.zoom;
		FlxG.camera.scroll.y = cam.y - FlxG.height / 2 / session.camera.zoom;
		FlxG.camera.zoom = session.camera.zoom;

		hud.text = 'SICK ${session.stats.sick}  MISS ${session.stats.miss}  COMBO ${session.stats.combo}  ACC ${Math.round(session.accuracy() * 100)}%';
	}
}
