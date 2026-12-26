package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import openfl.display.BitmapData;
import openfl.utils.Assets;

/**
 * 合并版主菜单：0.6 打底、把 0.5 的功能接进来。
 * 底图 = 0.6 联机版真实主菜单（844×390 等比放大到 720 高、左右各裁 139px），
 * 人物 / 主题切换 / 顶栏进度与货币都是 0.6 原像素；
 * 三张曲目卡换成 0.6 原版卡面（images/menu/main/song/*.png），点卡进打歌；
 * 底栏 7 槽 = 0.6 的 Shop/Wishes/Modules/Arena/Awards + 0.5 的 Novel/Workday（0.5 图标、紫色底）。
 */
class MenuState extends FlxState {
	static inline var BASE_H = 390.0;
	static var IDS:Array<String> = ["shop", "wishes", "modules", "novel", "workday", "arena", "awards"];
	static var LABELS:Array<String> = ["Shop", "Wishes", "Modules", "Novel", "Workday", "Arena", "Awards"];
	static var ICONS:Array<String> = ["menu_ico_shop", "menu_ico_wishes", "menu_ico_mod", "novel", "work", "menu_ico_arena", "menu_ico_awards"];
	static var FROM05:Array<Bool> = [false, false, false, true, true, false, false];
	static var SONGS:Array<String> = ["bf-erazor", "bf-darken", "pyroclastic"];
	static var CARDS:Array<String> = ["erazor", "darken", "pyroclastic"];
	static var CARD_Y:Array<Float> = [293, 419, 545];

	var sc:Float = 1;
	var cursor:Int = 0;
	var pillsOn:Array<FlxSprite> = [];
	var texts:Array<FlxText> = [];
	var pillX:Array<Float> = [];
	var pillW:Float = 152;
	var pillY:Float = 656;
	var pillH:Float = 46;
	var cardRect:Array<Array<Float>> = [];

	public function new() super();

	function menuBmp(n:String):BitmapData return Assets.getBitmapData("assets/menu/" + n + ".png");
	function fullBmp(n:String):BitmapData return Assets.getBitmapData("assets/" + n + ".png");

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF08080C;
		Input.init();
		sc = FlxG.height / BASE_H;

		var base = new FlxSprite();
		base.loadGraphic(menuBmp("base"));
		base.origin.set(0, 0);
		base.scale.set(sc, sc);
		base.antialiasing = true;
		base.x = (FlxG.width - 844 * sc) / 2;
		add(base);

		for (i in 0...CARDS.length) {
			var c = new FlxSprite();
			c.loadGraphic(fullBmp("images/menu/main/song/" + CARDS[i]));
			c.origin.set(0, 0);
			var k = 424 / c.width;
			c.scale.set(k, k);
			c.x = 747;
			c.y = CARD_Y[i];
			c.antialiasing = true;
			add(c);
			cardRect.push([747, CARD_Y[i], 747 + 424, CARD_Y[i] + c.height * k]);
		}

		var bar = new FlxSprite(0, FlxG.height - 82);
		bar.makeGraphic(FlxG.width, 82, 0xFF0C0C12);
		add(bar);

		var n = IDS.length;
		var gap = 16.0;
		var total = n * pillW + (n - 1) * gap;
		var startX = (FlxG.width - total) / 2;
		for (i in 0...n) {
			var x = startX + i * (pillW + gap);
			pillX.push(x);

			var off = new FlxSprite(x, pillY);
			off.makeGraphic(Std.int(pillW), Std.int(pillH), FROM05[i] ? 0xFF241A2E : 0xFF191A22);
			add(off);

			var on = new FlxSprite(x, pillY);
			on.makeGraphic(Std.int(pillW), Std.int(pillH), 0xFF33506E);
			on.visible = false;
			add(on);
			pillsOn.push(on);

			var ic = new FlxSprite(x + 7, pillY + 5);
			ic.loadGraphic(menuBmp(ICONS[i]));
			ic.setGraphicSize(36, 36);
			ic.updateHitbox();
			ic.antialiasing = true;
			add(ic);

			var t = new FlxText(x + 48, pillY + 14, pillW - 52, LABELS[i], 15);
			t.color = 0xFFD8DCE6;
			add(t);
			texts.push(t);
		}

		paint();
	}

	function paint():Void {
		for (i in 0...pillsOn.length) {
			pillsOn[i].visible = (i == cursor);
			texts[i].color = (i == cursor) ? 0xFFFFFFFF : (FROM05[i] ? 0xFFCDBBE0 : 0xFFD8DCE6);
		}
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		if (FlxG.keys.justPressed.LEFT || FlxG.keys.justPressed.A) {
			cursor = (cursor - 1 + IDS.length) % IDS.length;
			paint();
		}
		if (FlxG.keys.justPressed.RIGHT || FlxG.keys.justPressed.D) {
			cursor = (cursor + 1) % IDS.length;
			paint();
		}

		if (Input.take()) {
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
			for (i in 0...cardRect.length) {
				var r = cardRect[i];
				if (mx > r[0] && mx < r[2] && my > r[1] && my < r[3]) {
					FlxG.switchState(new PlayState(SONGS[i]));
					return;
				}
			}
		}

		if (FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.ENTER) FlxG.switchState(new PlayState("bf-erazor"));
	}
}
