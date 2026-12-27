package;

import flixel.FlxGame;
import openfl.display.Sprite;

/** 安卓/iOS 入口：1280×720 逻辑分辨率。psych-base 分支先跑底座探针 */
class Main extends Sprite {
	public function new() {
		super();
		addChild(new FlxGame(1280, 720, PsychProbe, 60, 60, true));
	}
}
