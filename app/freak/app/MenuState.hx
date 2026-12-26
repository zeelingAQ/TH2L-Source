package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import openfl.display.BitmapData;
import openfl.utils.Assets;

/**
 * 合并版主菜单（0.6 打底，把 0.5 的功能补进来）：
 * 底图 = 0.6 联机版真实主菜单（pages_menu.png，844×390 等比放大到 720 高、左右各裁 139px），
 * 人物 / ERZOR 卡 / LOCKED 卡 / 右侧主题切换 / 顶栏进度与货币全部是 0.6 原样；
 * 底部按钮区重绘成 7 槽：0.6 的 Shop / Wishes / Modules / Arena / Awards，
 * 加上 0.5 独有的 Novel / Workday（紫色底色区分，图标取 0.5 main/inovel.png、iwork.png）。
 */
class MenuState extends FlxState {
	static inline var BASE_H = 390.0;
	static var LABELS:Array<String> = ["Shop", "Wishes", "Modules", "Novel", "Workday", "Arena", "Awards"];
	static var ICONS:Array<String> = ["menu_ico_shop", "menu_ico_wishes", "menu_ico_mod", "novel", "work", "menu_ico_arena", "menu_ico_awards"];
	static var IDS:Array<String> = ["shop", "wishes", "modules", "novel", "workday", "arena", "awards"];
	static var FROM05:Array<Bool> = [false, false, false, true, true, false, false];

	var sc:Float = 1;
	var cursor:Int = 0;
	var pills:Array<FlxSprite> = [];
	var pillsOn:Array<FlxSprite> = [];
	var texts:Array<FlxText> = [];
	var pillX:Array<Float> = [];
	var pillW:Float = 152;
	var pillY:Float = 656;
	var pillH:Float = 46;

	public function new() super();

	function bmp(name:String):BitmapData {
		return Assets.getBitmapData("assets/menu/" + name + ".png");
	}

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF08080C;
		sc = FlxG.height / BASE_H;

		var base = new FlxSprite();
		base.loadGraphic(bmp("base"));
		base.origin.set(0, 0);
		base.scale.set(sc, sc);
		base.antialiasing = true;
		var contentW = 844 * sc;
		base.x = (FlxG.width - contentW) / 2;
		base.y = 0;
		add(base);

		var bar = new FlxSprite(0, FlxG.height - 82);
		bar.makeGraphic(FlxG.width, 82, 0xFF0C0C12);
		add(bar);

		var n = LABELS.length;
		var gap = 16.0;
		var total = n * pillW + (n - 1) * gap;
		var startX = (FlxG.width - total) / 2;
		for (i in 0...n) {
			var x = startX + i * (pillW + gap);
			pillX.push(x);

			var off = new FlxSprite(x, pillY);
			off.makeGraphic(Std.int(pillW), Std.int(pillH), FROM05[i] ? 0xFF241A2E : 0xFF191A22);
			add(off);
			pills.push(off);

			var on = new FlxSprite(x, pillY);
			on.makeGraphic(Std.int(pillW), Std.int(pillH), 0xFF33506E);
			on.visible = false;
			add(on);
			pillsOn.push(on);

			var ic = new FlxSprite(x + 7, pillY + 5);
			ic.loadGraphic(bmp(ICONS[i]));
			ic.setGraphicSize(36, 36);
			ic.updateHitbox();
			ic.antialiasing = true;
			add(ic);

			var t = new FlxText(x + 48, pillY + 14, pillW - 52, LABELS[i], 15);
			t.color = 0xFFD8DCE6;
			add(t);
			texts.push(t);
		}


		Input.init();
		paint();
	}

	function paint():Void {
		for (i in 0...pills.length) {
			pillsOn[i].visible = (i == cursor);
			texts[i].color = (i == cursor) ? 0xFFFFFFFF : (FROM05[i] ? 0xFFCDBBE0 : 0xFFD8DCE6);
		}
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		if (FlxG.keys.justPressed.LEFT || FlxG.keys.justPressed.A) {
			cursor = (cursor - 1 + pills.length) % pills.length;
			paint();
		}
		if (FlxG.keys.justPressed.RIGHT || FlxG.keys.justPressed.D) {
			cursor = (cursor + 1) % pills.length;
			paint();
		}

		var clk = Input.take();
		if (clk) {
			var mx = Input.x;
			var my = Input.y;
			if (my > pillY && my < pillY + pillH) {
				for (i in 0...pillX.length) {
					if (mx > pillX[i] && mx < pillX[i] + pillW) {
						cursor = i;
						paint();
						FlxG.switchState(new ModuleState(IDS[i]));
						return;
					}
				}
			}
			if (my > 320 && my < 425 && mx > 740 && mx < 1180) {
				FlxG.switchState(new PlayState());
				return;
			}
		}

		if (FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.ENTER) FlxG.switchState(new PlayState());
	}
}
