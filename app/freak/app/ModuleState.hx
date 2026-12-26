package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import openfl.display.BitmapData;
import openfl.utils.Assets;
import freak.ui.Lang;
import freak.ui.MenuTable;
import freak.ui.Screen;

/**
 * 模块屏。0.5 独有的两屏用 0.5 原素材原数据（商店 / 每日委托），
 * 其余（Wishes / Awards / Modules / Arena / Novel / Orders）直接读合并后的界面表 MenuTable，
 * 条目文案来自 0.6 en.lang（缺的回退 0.5 CSV），不再是我编的占位字。
 */
class ModuleState extends FlxState {
	var id:String;
	var age:Float = 0;

	public function new(id:String) {
		super();
		this.id = id;
	}

	function m(n:String):BitmapData return Assets.getBitmapData("assets/menu/" + n + ".png");
	function full(n:String):BitmapData return Assets.getBitmapData("assets/" + n + ".png");

	function bgFull(n:String, a:Float = 1):FlxSprite {
		var s = new FlxSprite();
		s.loadGraphic(full(n));
		s.origin.set(0, 0);
		var k = Math.max(FlxG.width / s.width, FlxG.height / s.height);
		s.scale.set(k, k);
		s.x = (FlxG.width - s.width) / 2;
		s.y = (FlxG.height - s.height) / 2;
		s.alpha = a;
		s.antialiasing = true;
		add(s);
		return s;
	}

	function picBmp(b:BitmapData, x:Float, y:Float, w:Float):FlxSprite {
		var s = new FlxSprite();
		s.loadGraphic(b);
		s.origin.set(0, 0);
		var k = w / s.width;
		s.scale.set(k, k);
		s.x = x;
		s.y = y;
		s.antialiasing = true;
		add(s);
		return s;
	}

	function pic(n:String, x:Float, y:Float, w:Float):FlxSprite return picBmp(m(n), x, y, w);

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
			default: buildList();
		}
		var tip = new FlxText(0, FlxG.height - 30, FlxG.width, "点任意处返回主菜单   ·   " + id.toUpperCase()
			+ (is05() ? "   （0.5 界面，已并入 0.6）" : "   （0.6 界面，文案取自 en.lang）"), 13);
		tip.color = 0xFF8892A0;
		tip.alignment = "center";
		add(tip);
	}

	inline function is05():Bool return id == "shop" || id == "workday";

	function buildShop():Void {
		pic("shop/bg", 0, 0, FlxG.width);
		pic("shop/title", 56, 26, 300);
		txt(360, 60, 800, "MIA'S SHOP  ·  10 件商品  ·  0.5 数据（items / price）", 20, 0xFFFFE0A8);
		var sw = 96.0, gap = 26.0;
		var total = 5 * sw + 4 * gap;
		var sx = (FlxG.width - total) / 2;
		for (i in 0...SHOP_ITEMS.length) {
			var cx = sx + (i % 5) * (sw + gap);
			var cy = 190 + Math.floor(i / 5) * 190;
			pic("shop/slot", cx, cy, sw);
			pic("items/" + SHOP_ITEMS[i], cx + 16, cy + 14, sw - 32);
			txt(cx - 10, cy + sw + 6, sw + 20, SHOP_NAME[i], 14, 0xFFE8E8F2, "center");
			txt(cx - 10, cy + sw + 26, sw + 20, "$" + SHOP_PRICE[i], 15, 0xFFFFC85A, "center");
		}
	}

	function buildWorkday():Void {
		pic("shop/bg", 0, 0, FlxG.width);
		txt(60, 30, 900, "DAILY ORDERS  ·  0.5 每日委托（Normal / Solo）", 22, 0xFFFFE0A8);
		var names = ["p_darken", "p_erazor", "p_overshadow", "p_relevant"];
		var cw = 250.0, ch = 184.0, gx = 40.0, gy = 34.0;
		var startX = (FlxG.width - (2 * cw + gx)) / 2;
		var startY = 120.0;
		for (i in 0...4) {
			var cx = startX + (i % 2) * (cw + gx);
			var cy = startY + Math.floor(i / 2) * (ch + gy);
			pic("ord/" + names[i], cx, cy, cw);
		}
		pic("ord/mode", 470, 620, 340);
		pic("ord/seiko", 90, 520, 110);
		pic("ord/bf", 1120, 540, 100);
	}

	/** 其余屏：铺 0.6 原素材 + 读 MenuTable 的真实条目 */
	function buildList():Void {
		bgFull("images/menu/main/bg/day_bg", 1);
		var dark = new FlxSprite(0, 0);
		dark.makeGraphic(FlxG.width, FlxG.height, 0x99000000);
		add(dark);

		var lang:Lang = null;
		if (Assets.exists("assets/lang.json")) lang = Lang.load(Assets.getText("assets/lang.json"));

		var scr:Screen = null;
		for (s in MenuTable.all()) if (s.id == id) scr = s;

		var title = id.toUpperCase();
		if (lang != null) {
			var k = "main." + id;
			var t = lang.t(k, null);
			if (t != null && t != k) title = t.toUpperCase();
		}
		txt(60, 34, 1100, title, 34, 0xFFFFE0A8);

		if (scr == null || scr.items.length == 0) {
			txt(60, 110, 1100, "这一屏在 0.6 的 goto 表里没有条目（0.5 独有：只有入口名，没有可列内容）。", 16, 0xFFB8C2CE);
			return;
		}

		var items = scr.items;
		var cols = 2;
		var rows = Math.ceil(items.length / cols);
		var cw = 560.0;
		var chh = Math.min(46.0, 520.0 / Math.max(rows, 1));
		for (i in 0...items.length) {
			var it = items[i];
			var c = i % cols;
			var r = Math.floor(i / cols);
			var x = 80 + c * 600.0;
			var y = 110 + r * (chh + 6);
			var box = new FlxSprite(x, y);
			box.makeGraphic(Std.int(cw), Std.int(chh), 0x66000000);
			add(box);
			var lab = it.label;
			if (lang != null) {
				var v = lang.t(it.label, null);
				if (v != null && v != it.label) lab = v;
			}
			txt(x + 14, y + 6, cw - 20, lab, 17, 0xFFE6EBF2);
			txt(x + cw - 130, y + 8, 120, it.orig == null ? "0.6" : it.orig, 12, 0xFF7E8EA0, "right");
		}
		txt(60, FlxG.height - 62, 1160, "共 " + items.length + " 项 · 来源 " + (scr.orig == null ? "0.6" : scr.orig)
			+ (scr.note == null ? "" : " · " + scr.note), 13, 0xFF8FA0B2);
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		age += elapsed;
		if (age < 0.35) return;
		if (Input.take() || FlxG.keys.justPressed.ESCAPE || FlxG.keys.justPressed.BACKSPACE)
			FlxG.switchState(new MenuState());
	}
}
