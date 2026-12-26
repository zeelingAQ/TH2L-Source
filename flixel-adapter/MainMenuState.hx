package freak.states;

import flixel.FlxState;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import freak.ui.Lang;
import freak.ui.MenuModel;
import freak.ui.MenuLayout;
import freak.ui.AssetResolver;
import freak.ui.Item;

/**
 * 【未随本工程编译验证】—— 放在 flixel-adapter/ 下，不在默认 classpath。
 *
 * 按 0.6 联机版实机布局画主菜单：顶栏 5 键 / ACT 行 / 曲目卡列 / 右侧竖排主题 / 底部图标导航。
 * 坐标一律取 MenuLayout（照 844×390 实机截图量取），再按 FlxG.width 等比放大。
 * 素材走 AssetResolver：0.6 优先，0.6 没有的才用 0.5（例如 Novel / Workday 的图标只有 0.5 有）。
 */
class MainMenuState extends FlxState {
	var model:MenuModel;
	var assets:AssetResolver;
	var cursorSpr:FlxSprite;
	var sx:Float = 1;
	var sy:Float = 1;

	override public function create():Void {
		super.create();
		model = new MenuModel(Lang.load(Assets.getText("assets/ui/lang.json")));
		assets = AssetResolver.load(Assets.getText("assets/ui/assets-map.json"));
		sx = FlxG.width / MenuLayout.REF_W;
		sy = FlxG.height / MenuLayout.REF_H;

		// 面板背景（day / cloud / blood 三套，随 model.theme 切换）
		var bgName = switch (model.theme) {
			case "day": "day_bg.png";
			case "cloud": "cloud_bg.png";
			default: "blood_bg.png";
		}
		var bg = sprite(bgName, MenuLayout.panel.x, MenuLayout.panel.y, MenuLayout.panel.w, MenuLayout.panel.h);
		if (bg != null) bg.scrollFactor.set(0, 0);

		// 立绘
		sprite("mei.png", MenuLayout.character.x, MenuLayout.character.y, MenuLayout.character.w, MenuLayout.character.h);

		// 顶栏 5 键（0.6 的五个功能图标）
		var topIcons = ["ico_set.png", "ico_help.png", "ico_orders.png", "ico_netplay.png", "ico_donate.png"];
		var top = model.zoneItems("top");
		for (i in 0...top.length) {
			var s = MenuLayout.topSlot(i, top.length);
			var half = 13.0;
			sprite(topIcons[i], s.x - half, s.y - half, half * 2, half * 2);
		}

		// ACT 行
		var actItem = model.zoneItems("act")[0];
		sprite("act.png", MenuLayout.act.x, MenuLayout.act.y, 180 * 0.5, 50 * 0.5);
		sprite("switch.png", MenuLayout.act.x + 78, MenuLayout.act.y + 2, 22, 22);
		text(model.label(actItem), MenuLayout.act.x + 108, MenuLayout.act.y + 2, 150, 22, 16);

		// 曲目卡（3 张，解锁卡显示封面，未解锁用 locked.png）
		var cards = model.zoneItems("cards");
		for (i in 0...cards.length) {
			var r = MenuLayout.cardSlot(i, cards.length);
			var it = cards[i];
			var n = it.enabled == false ? "locked.png" : "erazor.png";
			sprite(n, r.x, r.y, r.w, r.h * 0.78);
			if (it.enabled != false) text(model.label(it), r.x + 8, r.y + r.h * 0.62, r.w - 16, 16, 12);
		}

		// 右侧竖排主题
		var railIcons = ["var_blood.png", "var_sun.png", "var_cloud.png"];
		var rail = model.zoneItems("rail");
		spriteRaw("variant.png", MenuLayout.rail.x, MenuLayout.rail.y, MenuLayout.rail.w, MenuLayout.rail.h);
		for (i in 0...rail.length) {
			var r = MenuLayout.railSlot(i, rail.length);
			spriteRaw(railIcons[i], r.x - r.w * 0.4, r.y - r.h * 0.34, r.w * 0.8, r.h * 0.68);
		}

		// 底部图标导航（7 项：0.6 五项 + 0.5 的 Novel / Workday）
		var nav = model.items();
		for (i in 0...nav.length) {
			var s = MenuLayout.navSlot(i, nav.length);
			var tile = 26.0;
			spriteRaw(iconFor(nav[i].id), s.x - s.w * 0.46, s.y - tile * 0.5, tile, tile);
			var pw = s.w * 0.62;
			spriteRaw("but_menu.png", s.x - s.w * 0.10, s.y - 10, pw, 20);
			text(model.label(nav[i]), s.x - s.w * 0.10, s.y - 8, pw, 18, 12);
		}

		// 时钟
		sprite("timer.png", MenuLayout.clockBox.x, MenuLayout.clockBox.y, MenuLayout.clockBox.w, MenuLayout.clockBox.h);

		cursorSpr = new FlxSprite();
		cursorSpr.makeGraphic(4, 4, 0x00000000);
		add(cursorSpr);
	}

	static function iconFor(id:String):String {
		return switch (id) {
			case "shop": "menu_ico_shop.png";
			case "wishes": "menu_ico_wishes.png";
			case "modules": "menu_ico_mod.png";
			case "novel": "snovel.png";      // 仅 0.5 有
			case "workday": "swork.png";     // 仅 0.5 有
			case "arena": "menu_ico_arena.png";
			case "awards": "menu_ico_awards.png";
			default: null;
		}
	}

	/** 按参考帧坐标放一个精灵（0.6 优先、0.5 兜底） */
	function sprite(name:String, x:Float, y:Float, w:Float, h:Float):FlxSprite {
		var p = assets == null ? null : assets.primary(name);
		if (p == null || p == "") return null;
		var s = new FlxSprite(x * sx, y * sy);
		s.loadGraphic("assets/" + p);
		s.setGraphicSize(Std.int(w * sx), Std.int(h * sy));
		s.updateHitbox();
		add(s);
		return s;
	}

	/** 不经过 AssetResolver 的原始素材（两个版本都有的通用件） */
	function spriteRaw(name:String, x:Float, y:Float, w:Float, h:Float):FlxSprite {
		if (name == null) return null;
		var s = new FlxSprite(x * sx, y * sy);
		s.loadGraphic("assets/" + assets.primary(name));
		s.setGraphicSize(Std.int(w * sx), Std.int(h * sy));
		s.updateHitbox();
		add(s);
		return s;
	}

	function text(str:String, x:Float, y:Float, w:Float, h:Float, size:Int):FlxText {
		var t = new FlxText(x * sx, y * sy, w * sx, str, Std.int(size * sx));
		t.color = FlxColor.WHITE;
		add(t);
		return t;
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		if (FlxG.keys.justPressed.LEFT) model.move(-1);
		if (FlxG.keys.justPressed.RIGHT) model.move(1);
		if (FlxG.keys.justPressed.UP) model.moveVertical(-1);
		if (FlxG.keys.justPressed.DOWN) model.moveVertical(1);
		if (FlxG.keys.justPressed.ENTER) model.confirm();
		if (FlxG.keys.justPressed.ESCAPE) model.back();

		// 光标框跟着当前区当前槽位
		var s = slotRect();
		cursorSpr.x = s[0] * sx;
		cursorSpr.y = s[1] * sy;
		cursorSpr.scale.set(s[2] * sx, s[3] * sy);
	}

	function slotRect():Array<Float> {
		var n = model.items().length;
		var i = model.cursor;
		switch (model.zone) {
			case "nav":
				var s = MenuLayout.navSlot(i, n);
				return [s.x - s.w * 0.5, s.y - 15, s.w, 30];
			case "cards":
				var c = MenuLayout.cardSlot(i, n);
				return [c.x, c.y, c.w, c.h];
			case "rail":
				var r = MenuLayout.railSlot(i, n);
				return [r.x - r.w * 0.5, r.y - r.h * 0.5, r.w, r.h];
			case "act":
				return [MenuLayout.act.x, MenuLayout.act.y, MenuLayout.act.w, MenuLayout.act.h];
			default:
				var t = MenuLayout.topSlot(i, n);
				return [t.x - 14, t.y - 14, 28, 28];
		}
	}
}
