package;

import flixel.FlxGame;
import openfl.display.Sprite;

/** 安卓/iOS 入口：1280×720 逻辑分辨率，直接进合并后的主菜单 */
class Main extends Sprite {
	public function new() {
		super();
		addChild(new FlxGame(1280, 720, freak.app.MenuState, 60, 60, true));
	}
}
