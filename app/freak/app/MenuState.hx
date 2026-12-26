package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import freak.ui.Lang;
import freak.ui.MenuTable;
import freak.ui.Screen;

/**
 * 合并后的主菜单（0.6 分区布局 + 0.5 补的 Novel / Workday）。
 * 坐标取自 LAYOUT.md 的 844×390 量取表，整体按 1280/844 放大后垂直居中。
 */
class MenuState extends FlxState {
	static inline var REF_W = 844.0;
	static inline var REF_H = 390.0;
	static var SLOTS:Array<Float> = [205.0, 292.0, 379.0, 466.0, 552.0, 639.0, 726.0];

	var s:Float = 1;
	var oy:Float = 0;
	var lang:Lang;
	var screen:Screen;
	var cursor:Int = 0;
	var navBoxes:Array<FlxSprite> = [];
	var navTexts:Array<FlxText> = [];

	public function new() super();

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF0E0E14;
		s = FlxG.width / REF_W;
		oy = (FlxG.height - REF_H * s) / 2;
		lang = Lang.load(openfl.utils.Assets.getText("assets/lang.json"));
		screen = MenuTable.main();
		build();
	}

	inline function rx(x:Float):Float return x * s;
	inline function ry(y:Float):Float return oy + y * s;

	function box(x:Float, y:Float, w:Float, h:Float, color:Int, alpha:Float = 1):FlxSprite {
		var sp = new FlxSprite(rx(x), ry(y));
		sp.makeGraphic(Std.int(w * s), Std.int(h * s), color);
		sp.alpha = alpha;
		add(sp);
		return sp;
	}

	function label(x:Float, y:Float, w:Float, txt:String, size:Int, color:Int = 0xFFEDEDF4, align:String = "left"):FlxText {
		var t = new FlxText(rx(x), ry(y), w * s, txt, Std.int(size * s));
		t.color = color;
		t.alignment = align;
		add(t);
		return t;
	}

	inline function short(k:String, ?fb:String):String {
		var v = lang.t(k, fb);
		return v.length > 18 ? v.substr(0, 18) : v;
	}

	function build():Void {
		box(48, 10, 760, 26, 0xFF1B1B24);
		if (screen.top != null) {
			var i = 0;
			for (it in screen.top) {
				box(54 + i * 26, 14, 20, 18, 0xFF2C3340);
				i++;
			}
			var names = [for (it in screen.top) short(it.label, it.fallback)].join("  ·  ");
			label(54, 40, 760, "顶栏：" + names, 8, 0xFF8FA3B8);
		}

		box(505, 143, 240, 28, 0xFF2A2130);
		if (screen.act != null) label(515, 149, 220, short(screen.act.label, screen.act.fallback), 12, 0xFFFFD8E0);

		if (screen.cards != null) {
			var n = 0;
			for (c in screen.cards) {
				if (n >= 3) break;
				box(480, 172 + n * 62, 268, 56, 0xFF1F2A34, 0.95);
				label(490, 180 + n * 62, 250, short(c.label, c.fallback), 11, 0xFFDCE7F2);
				n++;
			}
			label(480, 358 - 26, 260, "共 " + screen.cards.length + " 张曲目卡（可视 3）", 8, 0xFF7E8EA0);
		}

		if (screen.rail != null) {
			var i = 0;
			for (r in screen.rail) {
				box(726, 134 + i * 56, 36, 50, 0xFF2B2430);
				i++;
			}
		}

		box(60, 350, 700, 36, 0xFF15151C);
		var idx = 0;
		for (it in screen.items) {
			if (idx >= SLOTS.length) break;
			var sx = SLOTS[idx] - 38;
			var sp = box(sx, 353, 76, 30, 0xFF232733);
			navBoxes.push(sp);
			navTexts.push(label(sx, 362, 76, short(it.label, it.fallback), 8, 0xFFB9C4D2, "center"));
			idx++;
		}

		label(20, 296, 800, "TH2L 合并版（0.6 打底 / 0.5 补齐）· 36 屏 · 110 项断言", 9, 0xFF6E7C8C);
		label(20, 312, 800, "← → 切底栏，点 ACT 行或曲目卡开始打歌（Erazor）", 9, 0xFFFFC85A);
		paintCursor();
	}

	function paintCursor():Void {
		for (i in 0...navBoxes.length) {
			navBoxes[i].color = (i == cursor) ? 0xFF3A5A7A : 0xFF232733;
			navTexts[i].color = (i == cursor) ? 0xFFFFFFFF : 0xFFB9C4D2;
		}
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		if (FlxG.keys.justPressed.LEFT || FlxG.keys.justPressed.A) {
			cursor = (cursor - 1 + navBoxes.length) % navBoxes.length;
			paintCursor();
		}
		if (FlxG.keys.justPressed.RIGHT || FlxG.keys.justPressed.D) {
			cursor = (cursor + 1) % navBoxes.length;
			paintCursor();
		}

		if (FlxG.mouse.justPressed) {
			var mx = FlxG.mouse.x;
			var my = FlxG.mouse.y;
			if (my > ry(350) && my < ry(386)) {
				for (i in 0...SLOTS.length) {
					if (Math.abs(mx - rx(SLOTS[i])) < 40 * s) {
						cursor = i;
						paintCursor();
						return;
					}
				}
			}
			if (my > ry(138) && my < ry(352) && mx > rx(470) && mx < rx(756)) {
				FlxG.switchState(new PlayState());
			}
		}

		if (FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.ENTER) FlxG.switchState(new PlayState());
	}
}
