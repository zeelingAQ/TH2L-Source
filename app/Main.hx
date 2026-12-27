package;

import debug.FPSCounter;
import flixel.FlxGame;
import openfl.display.Sprite;

/**
 * 安卓/iOS 入口：1280×720 逻辑分辨率，psych-base 分支先跑底座探针。
 *
 * fpsVar / game 两个静态字段是 psych 的 backend.ClientPrefs 等处的硬引用
 * （ClientPrefs.hx:180 `Main.fpsVar.visible`），必须照 1.0.4 原版 Main 补齐，否则编译不过。
 */
class Main extends Sprite {
	public static var fpsVar:FPSCounter;
	public static var game:FlxGame;

	public function new() {
		super();
		game = new FlxGame(1280, 720, PsychProbe, 60, 60, true);
		addChild(game);
		fpsVar = new FPSCounter(10, 3, 0xFFFFFF);
		fpsVar.visible = false;
		addChild(fpsVar);
	}
}
