package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import openfl.display.BitmapData;
import openfl.utils.Assets;

/**
 * 模块屏：把 0.5 的界面搬进 0.6 的框架里。
 * shop / workday 用 0.5 原版素材（images/game_interface/shop、main/ord、ui/items）按 1280×720 重新摆；
 * wishes / awards / modules 用 0.6 原版素材。
 */
class ModuleState extends FlxState {
	var id:String;
	var age:Float = 0;

	public function new(id:String) {
		super();
		this.id = id;
	}

	function img(name:String):BitmapData return Assets.getBitmapData("assets/menu/" + name + ".png");

	function bg(name:String, coverH:Float = 720):FlxSprite {
		var s = new FlxSprite();
		s.loadGraphic(img(name));
		s.origin.set(0, 0);
		var k = coverH / s.height;
		s.scale.set(k, k);
		s.x = (FlxG.width - s.width) / 2;
		s.y = (coverH - s.height) / 2;
		s.antialiasing = true;
		add(s);
		return s;
	}

	function pic(name:String, x:Float, y:Float, w:Float, ?h:Float):FlxSprite {
		var s = new FlxSprite();
		s.loadGraphic(img(name));
		s.origin.set(0, 0);
		var k = w / s.width;
		s.scale.set(k, k);
		s.x = x;
		s.y = y;
		s.antialiasing = true;
		add(s);
		return s;
	}

	function txt(x:Float, y:Float, w:Float, s:String, size:Int, color:Int = 0xFFEDEDF4, align:String = "left"):FlxText {
		var t = new FlxText(x, y, w, s, size);
		t.color = color;
		t.alignment = align;
		add(t);
		return t;
	}

	static var SHOP_ITEMS:Array<String> = ["cookie", "cake", "ice", "juice", "chili", "mint", "energy", "mic", "poison", "shield"];
	static var SHOP_PRICE:Array<Int> = [2, 2, 2, 2, 5, 5, 5, 3, 3, 4];
	static var SHOP_NAME:Array<String> = ["Cookie", "Cake", "Ice", "Juice", "Chili", "Mint", "Energy", "Mic", "Poison", "Shield"];

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF0A0A10;
		Input.init();
		switch (id) {
			case "shop": buildShop();
			case "workday": buildWorkday();
			case "wishes": buildWishes();
			case "awards": buildAwards();
			case "modules": buildModules();
			default: buildGeneric();
		}
		var tip = new FlxText(0, FlxG.height - 30, FlxG.width, "点任意处返回主菜单   ·   " + id.toUpperCase() + (is05() ? "  （0.5 界面，已并入 0.6）" : "  （0.6 界面）"), 13);
		tip.color = 0xFF8892A0;
		tip.alignment = "center";
		add(tip);
	}

	inline function is05():Bool return id == "shop" || id == "workday";

	function buildShop():Void {
		bg("shop/bg");
		pic("shop/title", 56, 26, 300);
		txt(360, 60, 800, "MIA'S SHOP  ·  10 件商品  ·  0.5 数据（items / price）", 20, 0xFFFFE0A8);

		var sw = 96.0, gap = 26.0;
		var total = 5 * sw + 4 * gap;
		var sx = (FlxG.width - total) / 2;
		for (i in 0...SHOP_ITEMS.length) {
			var cx = sx + (i % 5) * (sw + gap);
			var cy = 190 + Math.floor(i / 5) * 190;
			pic("shop/slot", cx, cy, sw, sw);
			var ic = pic("items/" + SHOP_ITEMS[i], cx + 16, cy + 14, sw - 32);
			txt(cx - 10, cy + sw + 6, sw + 20, SHOP_NAME[i], 14, 0xFFE8E8F2, "center");
			txt(cx - 10, cy + sw + 26, sw + 20, "$" + SHOP_PRICE[i], 15, 0xFFFFC85A, "center");
		}
	}

	function buildWorkday():Void {
		bg("shop/bg", 720);
		txt(380, 66, 840, "DAILY ORDERS  ·  0.5 每日委托（Normal / Solo）", 20, 0xFFFFE0A8);

		var names = ["p_darken", "p_erazor", "p_overshadow", "p_relevant"];
		var cw = 250.0, ch = 184.0, gx = 40.0, gy = 34.0;
		var startX = (FlxG.width - (2 * cw + gx)) / 2;
		var startY = 200.0;
		for (i in 0...4) {
			var cx = startX + (i % 2) * (cw + gx);
			var cy = startY + Math.floor(i / 2) * (ch + gy);
			pic("ord/" + names[i], cx, cy, cw, ch);
		}
		pic("ord/mode", 470, 620, 340);
		pic("ord/seiko", 90, 520, 110);
		pic("ord/bf", 1120, 540, 100);
	}

	function buildWishes():Void {
		bg("screens/wishes_invBg");
		txt(60, 40, 900, "SOLAR WISHES  ·  0.6 抽卡（Pets / Characters / Customization / Extra Songs / Arena Music）", 20, 0xFFDCE7F2);
		pic("screens/wishes_blocks1", 420, 130, 440);
		txt(60, 600, 1160, "五类库存页在 0.6 语言表里是 wishes.cat0…cat4；这里先用 0.6 的卡池底板占位。", 14, 0xFF9AA6B4);
	}

	function buildAwards():Void {
		bg("screens/awards_bg");
		txt(60, 36, 900, "AWARDS  ·  0.6 成就（横向卡带 01…17，1 OF 17）", 20, 0xFFEDEDF4);
		for (i in 0...4) {
			var x = 90 + i * 290.0;
			pic("screens/awards_card", x, 250, 270);
			txt(x, 470, 270, "0" + (i + 1) + "   " + (i == 0 ? "COMPLETED 200P" : "LOCKED"), 15, i == 0 ? 0xFFFFC85A : 0xFF8892A0, "center");
		}
	}

	function buildModules():Void {
		bg("screens/modules_bd");
		txt(60, 40, 1100, "MODULES  ·  0.6 模块（皮肤 / 谱面包 / 事件脚本）", 20, 0xFFDCE7F2);
		txt(60, 620, 1160, "0.6 的 Modules 页读 assets/data/modules；合并后这里会列出 0.5 的谱面包。", 14, 0xFF9AA6B4);
	}

	function buildGeneric():Void {
		bg("shop/bg");
		txt(60, 60, 1100, id.toUpperCase(), 44, 0xFFFFE0A8);
		txt(60, 140, 1100, "0.6 有这一屏，0.5 没有对应界面；素材已并进工程，逻辑按 0.6 的 goto 表占位。", 16, 0xFFB8C2CE);
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		age += elapsed;
		if (age < 0.35) return;
		if (Input.take() || FlxG.keys.justPressed.ESCAPE || FlxG.keys.justPressed.BACKSPACE)
			FlxG.switchState(new MenuState());
	}
}
