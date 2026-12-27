package freak.app;

import flixel.FlxG;
import openfl.events.MouseEvent;

/**
 * 触摸/鼠标输入：直接吃 openfl 的 stage 鼠标事件（html5 与 android WebView 都会把触摸映射成 MOUSE_DOWN），
 * 不用 FlxG.mouse（在 html5+WebGL 下实测不派发）。
 * 坐标换算到游戏逻辑坐标（1280×720）。
 */
class Input {
	public static var clicked:Bool = false;
	public static var x:Float = 0;
	public static var y:Float = 0;

	/** 指针当前位置（逻辑坐标 1280×720），hover 用；hasMove 表示指针至少动过一次 */
	public static var mx:Float = 0;
	public static var my:Float = 0;
	public static var hasMove:Bool = false;

	static var ready:Bool = false;

	public static function init():Void {
		if (ready) return;
		ready = true;
		FlxG.stage.addEventListener(MouseEvent.MOUSE_DOWN, onDown);
		FlxG.stage.addEventListener(MouseEvent.MOUSE_MOVE, onMove);
	}

	static function toLogic(e:MouseEvent):Void {
		var sw = FlxG.stage.stageWidth;
		var sh = FlxG.stage.stageHeight;
		if (sw <= 0) sw = FlxG.width;
		if (sh <= 0) sh = FlxG.height;
		mx = e.stageX * FlxG.width / sw;
		my = e.stageY * FlxG.height / sh;
		hasMove = true;
	}

	static function onMove(e:MouseEvent):Void toLogic(e);

	static function onDown(e:MouseEvent):Void {
		clicked = true;
		toLogic(e);
		x = mx;
		y = my;
	}

	/** 取一次点击；取完即清 */
	public static function take():Bool {
		if (!clicked) return false;
		clicked = false;
		return true;
	}
}
