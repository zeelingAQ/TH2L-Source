package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.text.FlxText.FlxTextAlign;
import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.util.FlxColor;
import openfl.display.BitmapData;
import openfl.display.BlendMode;
import openfl.display.Shape;
import openfl.display.StageScaleMode;
import openfl.events.Event;
import openfl.utils.Assets;

/**
 * 主菜单：按 0.6 联机版实机 1280×720 截图逐层重建 + 0.5 的功能位。
 *
 * 渲染政策：渲染面 = 屏幕物理像素；逻辑基准 1280×720，所有元素乘 S = 屏高/720；
 * 素材从原始大图重采样、开 antialiasing，不做「1280×720 画布整体缩放」。
 *
 * 问号徽标不是图片：0.5 script_15.lua 399–400 行是两层文字
 *   makeText('songrs','? ',...,40) + setTextBorder(...,6,'FFFFFF') + setTextFont(...,'rapid.otf')
 *   makeText('songr' ,'? ',...,40) + setTextBorder(...,3,'181821')
 * 即白填充 + 6px 白描边，再叠 3px 黑描边；0.6 同字形 = sport.ttf（白芯 IoU 0.921）。
 * 这里用两个 FlxText 原样复刻：字号 48、旋转 +10°。
 */
class MenuState extends FlxState {
	static inline var BH = 720.0;

	static inline var M = "assets/images/menu/main/";
	static inline var IMG = "assets/images/";
	static inline var FON = "assets/fonts/";
	static inline var SFX = "assets/audio/sounds/";
	static inline var MUS = "assets/audio/music/";

	static var BAR_IDS = ["shop", "wishes", "mod", "arena", "awards"];
	static var BAR_LABELS = ["Shop", "Wishes", "Modules", "Arena", "Awards"];
	static var BAR_ICONS = ["menu_ico_shop", "menu_ico_wishes", "menu_ico_mod", "menu_ico_arena", "menu_ico_awards"];

	static var TOP_ICONS = ["ico_set", "ico_donate", "ico_help", "ico_netplay", "ico_orders"];
	static var TOP_ANGLES = [-3.0, -2.0, 2.0, -3.0, 3.0];

	static var CHARS = [
		{frame: "seiko0000", plateY: 439.0, headY: 430.0},
		{frame: "bf0000", plateY: 529.0, headY: 520.0}
	];

	static var SONG_CARDS = [
		{img: "erazor", x: 747.0, y: 306.0, song: "bf-erazor"},
		{img: "locked", x: 802.0, y: 440.0, song: null},
		{img: "locked", x: 802.0, y: 573.0, song: null}
	];

	var S:Float = 1;
	var bump:Array<FlxSprite> = [];
	var bumpId:Array<String> = [];
	var cursor:Int = 0;
	var barTexts:Array<FlxText> = [];
	var ready:Bool = false;

	public function new() super();

	inline function bmd(p:String):BitmapData return Assets.getBitmapData(p);
	inline function snd(p:String):Dynamic return Assets.getSound(p);

	function addImg(path:String, x:Float, y:Float, k:Float = 1, angle:Float = 0, add:Bool = false, alpha:Float = 1):FlxSprite {
		var s = new FlxSprite();
		s.loadGraphic(bmd(path));
		s.antialiasing = true;
		s.origin.set(0, 0);
		s.scale.set(S * k, S * k);
		s.x = x * S;
		s.y = y * S;
		s.angle = angle;
		s.alpha = alpha;
		if (add) s.blend = BlendMode.ADD;
		add(s);
		return s;
	}

	/** 文本：cx 为水平中心（或左边界），baseline 为基线（按字体 ascender 反推 y） */
	function addText(cx:Float, baseline:Double, size:Double, txt:String, font:String, color:Int = 0xFFFFFFFF,
			border:Double = 0, borderColor:Int = 0xFF181821, spacing:Double = 0, center:Bool = true):FlxText {
		var px = Std.int(size * S);
		var f = new FlxText(0, 0, 0, txt, px);
		var fn = Assets.getFont(FON + font).fontName;
		f.font = fn;
		f.setFormat(fn, px, color, center ? FlxTextAlign.CENTER : FlxTextAlign.LEFT, FlxTextBorderStyle.NONE, borderColor);
		if (border > 0) {
			f.borderStyle = FlxTextBorderStyle.OUTLINE;
			f.borderSize = border * S;
			f.borderColor = borderColor;
		}
		if (spacing != 0) f.letterSpacing = spacing * S;
		f.antialiasing = true;
		f.updateHitbox();
		f.x = center ? (cx * S - f.width / 2) : cx * S;
		f.y = baseline * S - f.height * 0.80;
		f.origin.set(f.width / 2, f.height / 2);
		add(f);
		return f;
	}

	/** 问号底盘：白晕 + 黑线 + 盘面（三层圆角矩形，非图片） */
	function plateBmd(side:Float, radius:Float, fill:Int):BitmapData {
		var pad = 9;
		var d = Std.int(side + pad * 2);
		var bd = new BitmapData(d, d, true, 0);
		var sh = new Shape();
		sh.graphics.beginFill(0xFDFDFF, 0.35);
		sh.graphics.drawRoundRect(0, 0, d, d, radius + 8);
		sh.graphics.beginFill(0xFDFDFF, 1.0);
		sh.graphics.drawRoundRect(pad * 0.35, pad * 0.35, d - pad * 0.7, d - pad * 0.7, radius + 5);
		sh.graphics.beginFill(0x16141E, 1.0);
		sh.graphics.drawRoundRect(pad, pad, side, side, radius);
		sh.graphics.beginFill(fill, 1.0);
		sh.graphics.drawRoundRect(pad, pad, side, side, radius);
		sh.graphics.beginFill(0xFF686C8C, 1.0);
		sh.graphics.drawRoundRect(pad + 4, pad + 4, side - 8, side - 8, radius - 4);
		bd.draw(sh);
		return bd;
	}

	override public function create():Void {
		super.create();
		FlxG.camera.bgColor = 0xFF08080C;
		Input.init();

		// 渲染面 = 屏幕物理像素（NO_SCALE + 把游戏尺寸改成 stage 尺寸），S = 屏高/720
		FlxG.scaleMode = StageScaleMode.NO_SCALE;
		var sw = Std.int(FlxG.stage.stageWidth), sh = Std.int(FlxG.stage.stageHeight);
		if (sw > 0 && sh > 0 && (Std.int(FlxG.width) != sw || Std.int(FlxG.height) != sh)) FlxG.resizeGame(sw, sh);
		S = FlxG.height / BH;

		build();
		ready = true;

		// 主菜单 BGM = Sunlight Blessing（0.6 实际播放曲）
		FlxG.sound.playMusic(snd(MUS + "Sunlight Blessing.ogg"), 0.75, true);
		FlxG.stage.addEventListener(Event.RESIZE, onResize);
	}

	function onResize(e:Event):Void {
		if (!ready) return;
		var sw = Std.int(FlxG.stage.stageWidth), sh = Std.int(FlxG.stage.stageHeight);
		if (sw <= 0 || sh <= 0) return;
		var ns = sh / BH;
		if (Math.abs(ns - S) < 0.01) return;
		S = ns;
		FlxG.resizeGame(sw, sh);
		removeAll();
		bump = [];
		bumpId = [];
		barTexts = [];
		build();
	}

	function build():Void {
		// ① 背景：day_bg(1280×570) y=75 + day_x1 向右补宽 + 太阳（加色）
		addImg(M + "bg/day_bg.png", 0, 75);
		addImg(M + "bg/day_x1.png", 1280, 75);
		var sun = addImg(M + "bg/day_sunx1.png", 350, -300, 1.4, 0, true);
		sun.color = FlxColor.fromRGB(4, 100, 88);
		for (g in cast([[1010.0, 157.0, 270.0, 1.0], [1164.0, 197.0, 270.0, 1.0], [877.0, 237.0, 230.0, 0.9], [1032.0, 239.0, 210.0, 0.85]])) {
			var s = addImg(IMG + "glow.png", g[0] - g[2] / 2, g[1] - g[2] / 2, g[2] / 512.0, 0, true, g[3]);
			s.color = FlxColor.fromRGB(255, 255, 205);
		}

		// ② Mia idle
		addImg(M + "mei/mei.png", -15, -12, 0.93);

		// ③ 选歌区
		addImg(M + "song/selectGlow.png", 518, 271, 0.66, 0, true, 0.9);
		for (c in SONG_CARDS) {
			addImg(M + "song/" + c.img + ".png", c.x, c.y, 0.66, 0, false, c.song == null ? 0.86 : 1.0);
			hot(c.x, c.y, 410, 106, c.song == null ? "locked" : "song:" + c.song);
		}
		addImg(M + "act.png", 797, 250, 0.66);
		addText(921, 272, 18, "ACT1", "vipna.otf", 0xFF1E1C28, 0, 0, 0, false);
		addText(930, 274, 25, "Save our Haven", "vipna.otf", 0xFFFFFFFF, 0, 0xFF181821, 0, false);

		// ④ 右侧主题条
		addImg(M + "variant.png", 1210, 230, 0.66);
		addImg(M + "var_scroll.png", 1234, 236, 0.66);
		addImg(M + "var_select.png", 1221, 320, 0.64);
		for (p in cast([["var_blood", 250.0], ["var_sun", 322.0], ["var_cloud", 394.0]])) {
			var ic = addImg(M + p[0] + ".png", 1219, p[1], 0.50);
			if (p[0] == "var_sun") ic.color = 0xFFFFFFFF;
			hot(1210, p[1] - 6, 60, 60, "variant:" + p[0]);
		}

		// ⑤ 顶栏五键 + 货币 + 进度两行
		for (i in 0...TOP_ICONS.length) {
			var x = 16.0 + 69 * i;
			var last = (i == TOP_ICONS.length - 1);
			addImg(M + (last ? "but_orders.png" : "buttom.png"), x, 9, 0.66, TOP_ANGLES[i]);
			var ic = addImg(M + TOP_ICONS[i] + ".png", 0, 0, 0.66, TOP_ANGLES[i]);
			ic.origin.set(ic.width / 2, ic.height / 2);
			ic.x = (x + 26.5) * S - ic.width / 2;
			ic.y = (9 + 27) * S - ic.height / 2;
			hot(x, 9, 56, 56, "top:" + TOP_ICONS[i]);
		}
		for (p in cast([["coins", 1041.0], ["keys", 1115.0], ["cds", 1189.0]])) addImg(IMG + "menu/" + p[0] + ".png", p[1], 10, 0.66);
		addText(568, 30, 18, "GAME PROGRESS", "right.ttf", 0xFFFFFFFF, 0, 0xFF181821, 0, false);
		addText(642, 58, 36, "0.0%", "vipna.otf", 0xFFFFFFFF, 0, 0xFF181821, 0, true);

		// ⑥ 底栏：盘（素材自带 −12°，勿再旋转）+ 长条 + 条内居中标签
		for (i in 0...BAR_IDS.length) {
			var x = 149.0 + 200 * i;
			addImg(M + "menu_" + BAR_IDS[i] + ".png", x, 650, 0.67);
			addImg(M + BAR_ICONS[i] + ".png", x + 17, 650 + 17, 0.62);
			addImg(M + "but_menu.png", 205 + 200 * i, 660, 0.625);
			barTexts.push(addText(269 + 200 * i, 691, 23, BAR_LABELS[i], "right.ttf", 0xFF96969F, 0, 0, 0.4, true));
			hot(149 + 200 * i, 645, 200, 74, "bar:" + BAR_IDS[i]);
		}

		// ⑦ 左下：team.png 白牌（自带 −10°）+ 头像整帧 x 翻转 + 黄色键帽
		var frames = flixel.graphics.frames.FlxAtlasFrames.fromSparrow(bmd(M + "icons.png"), Assets.getText(M + "icons.xml"));
		for (c in CHARS) {
			addImg(M + "team.png", 31, c.plateY, 0.68, 0, false, 0.96);
			var hd = new FlxSprite();
			hd.frames = frames;
			hd.animation.addByPrefix("i", c.frame.substr(0, c.frame.length - 4), 0, false);
			hd.animation.play("i");
			hd.antialiasing = true;
			hd.flipX = true;            // 原版头朝左 = 图集整帧水平镜像
			hd.origin.set(0, 0);
			hd.scale.set(S * 0.59, S * 0.59);
			hd.x = 14 * S;
			hd.y = c.headY * S;
			add(hd);
			hot(10, c.headY, 130, 100, "char:" + c.frame);
		}
		addImg(IMG + "ui/key.png", 33, 492, 0.73, -20);

		// ⑧ 问号徽标：字体文本（白填充 + 6 白描边 → 3 黑描边），字号 48，转 +10°
		var plate = new FlxSprite();
		plate.pixels = plateBmd(58, 13, 0xFF545778);
		plate.dirty = true;
		plate.antialiasing = true;
		plate.origin.set(plate.width / 2, plate.height / 2);
		plate.scale.set(S, S);
		plate.x = 1124 * S - plate.width * S / 2;
		plate.y = 359 * S - plate.height * S / 2;
		plate.angle = 10;
		add(plate);

		var qf = Assets.getFont(FON + "sport.ttf").fontName;
		for (b in cast([[6.0, 0xFFFCFAFF], [3.0, 0xFF16141E]])) {
			var q = new FlxText(0, 0, 0, "?", Std.int(48 * S));
			q.setFormat(qf, Std.int(48 * S), 0xFFFDFBFF, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, b[1]);
			q.borderStyle = FlxTextBorderStyle.OUTLINE;
			q.borderSize = b[0] * S;
			q.borderColor = b[1];
			q.antialiasing = true;
			q.updateHitbox();
			q.origin.set(q.width / 2, q.height / 2);
			q.x = 1124 * S - q.width / 2;
			q.y = 359.5 * S - q.height / 2;
			q.angle = 0;   // 字是正放的，只有底盘斜 +10°
			add(q);
		}
		hot(1094, 329, 60, 60, "rank");
	}

	function hot(x:Float, y:Float, w:Float, h:Float, id:String):Void {
		var s = new FlxSprite(x * S, y * S);
		s.makeGraphic(Std.int(Math.max(1, w * S)), Std.int(Math.max(1, h * S)), 0x00000000);
		add(s);
		bump.push(s);
		bumpId.push(id);
	}

	function playSfx(n:String) FlxG.sound.play(snd(SFX + n + ".ogg"));

	function tap(id:String):Void {
		if (StringTools.startsWith(id, "bar:")) {
			playSfx("click");
			var k = id.substr(4);
			switch (k) {
				case "shop": FlxG.switchState(new ModuleState("shop"));
				case "wishes": FlxG.switchState(new ModuleState("wishes"));
				case "mod": FlxG.switchState(new ModuleState("modules"));
				case "arena": FlxG.switchState(new ModuleState("arena"));
				case "awards": FlxG.switchState(new ModuleState("awards"));
				default:
			}
		} else if (StringTools.startsWith(id, "song:")) {
			playSfx("click");
			FlxG.switchState(new PlayState(id.substr(5)));
		} else if (id == "locked") {
			playSfx("cancel");
		} else {
			playSfx("switch1");
		}
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		if (FlxG.keys.justPressed.LEFT || FlxG.keys.justPressed.A) {
			cursor = (cursor + BAR_IDS.length - 1) % BAR_IDS.length;
			paint();
		}
		if (FlxG.keys.justPressed.RIGHT || FlxG.keys.justPressed.D) {
			cursor = (cursor + 1) % BAR_IDS.length;
			paint();
		}
		if (FlxG.keys.justPressed.ENTER) tap("bar:" + BAR_IDS[cursor]);
		if (FlxG.keys.justPressed.SPACE) FlxG.switchState(new PlayState("bf-erazor"));

		if (Input.take()) {
			var mx = Input.x / S, my = Input.y / S;
			for (i in 0...bump.length) {
				var b = bump[i];
				var bx = b.x / S, by = b.y / S, bw = b.width / S, bh = b.height / S;
				if (mx >= bx && mx <= bx + bw && my >= by && my <= by + bh) {
					tap(bumpId[i]);
					return;
				}
			}
		}
	}

	function paint():Void {
		for (i in 0...barTexts.length) barTexts[i].color = (i == cursor) ? 0xFFFFFFFF : 0xFF96969F;
	}
}
