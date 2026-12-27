package freak.app;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.text.FlxText.FlxTextAlign;
import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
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

	static var CHARS:Array<Dynamic> = [
		{frame: "seiko0000", plateY: 439.0, headY: 430.0},
		{frame: "bf0000", plateY: 529.0, headY: 520.0}
	];

	static var SONG_CARDS:Array<Dynamic> = [
		{img: "erazor", x: 748.0, y: 306.0, w: 0.67, song: "bf-erazor"},
		{img: "locked", x: 803.0, y: 440.0, w: 0.657, song: null},
		{img: "locked", x: 803.0, y: 573.0, w: 0.657, song: null}
	];

	var S:Float = 1;
	var bump:Array<FlxSprite> = [];
	var bumpId:Array<String> = [];
	var cursor:Int = 0;
	var barTexts:Array<FlxText> = [];
	var ready:Bool = false;

	// 两态按键（0.6 实测：hover 只把底盘换色，图标/文字/位置/尺寸全不变；press 与 hover 逐像素一致）
	var hoverOn:Map<String, FlxSprite> = new Map();
	var hoverOff:Map<String, FlxSprite> = new Map();
	var hoverId:String = null;
	var sBase:Map<FlxSprite, Array<Float>> = new Map();
	var curHand:FlxSprite;
	var curArrow:FlxSprite;
	var clock:FlxText;

	public function new() super();

	inline function bmd(p:String):BitmapData return Assets.getBitmapData(p);
	inline function snd(p:String):Dynamic return Assets.getSound(p);

	function addImg(path:String, x:Float, y:Float, k:Float = 1, angle:Float = 0, additive:Bool = false, alpha:Float = 1):FlxSprite {
		var s = new FlxSprite();
		s.loadGraphic(bmd(path));
		s.antialiasing = true;
		s.origin.set(0, 0);
		s.scale.set(S * k, S * k);
		s.x = x * S;
		s.y = y * S;
		s.angle = angle;
		s.alpha = alpha;
		if (additive) s.blend = BlendMode.ADD;
		add(s);
		return s;
	}

	/** 去色：与静态稿 gray(im, keep) 完全一致（keep=0 全灰，0.10 留一成原色） */
	function grayBmd(bd:BitmapData, keep:Float):BitmapData {
		var o = bd.clone();
		o.lock();
		var w = o.width, h = o.height;
		var y = 0;
		while (y < h) {
			var x = 0;
			while (x < w) {
				var c = o.getPixel32(x, y);
				var a = (c >>> 24) & 0xFF;
				if (a != 0) {
					var r = (c >> 16) & 0xFF, g = (c >> 8) & 0xFF, b = c & 0xFF;
					var l = (r + g + b) / 3.0;
					var nr = Std.int(l * (1 - keep) + r * keep);
					var ng = Std.int(l * (1 - keep) + g * keep);
					var nb = Std.int(l * (1 - keep) + b * keep);
					o.setPixel32(x, y, (a << 24) | (nr << 16) | (ng << 8) | nb);
				}
				x++;
			}
			y++;
		}
		o.unlock();
		return o;
	}

	/** 高光提亮：亮度 >100 的像素向白靠拢，峰值 55%（静态稿顶栏白框做法） */
	function liftBmd(bd:BitmapData):BitmapData {
		var o = bd.clone();
		o.lock();
		var w = o.width, h = o.height;
		var y = 0;
		while (y < h) {
			var x = 0;
			while (x < w) {
				var c = o.getPixel32(x, y);
				var a = (c >>> 24) & 0xFF;
				if (a != 0) {
					var r = (c >> 16) & 0xFF, g = (c >> 8) & 0xFF, b = c & 0xFF;
					var l = (r + g + b) / 3.0;
					var t = (l - 100) / 60;
					if (t < 0) t = 0;
					if (t > 1) t = 1;
					var ww = t * 0.55;
					var nr = Std.int(r * (1 - ww) + 255 * ww);
					var ng = Std.int(g * (1 - ww) + 255 * ww);
					var nb = Std.int(b * (1 - ww) + 255 * ww);
					o.setPixel32(x, y, (a << 24) | (nr << 16) | (ng << 8) | nb);
				}
				x++;
			}
			y++;
		}
		o.unlock();
		return o;
	}

	/** 把一张带 alpha 的位图整体刷成纯色，保留原始 alpha（含抗锯齿边），几何完全不变 */
	function solidBmd(bd:BitmapData, rgb:Int):BitmapData {
		var o = bd.clone();
		o.lock();
		var c = rgb & 0xFFFFFF;
		for (yy in 0...o.height) {
			for (xx in 0...o.width) {
				var p:Int = o.getPixel32(xx, yy);
				var a:Int = (p >>> 24) & 0xFF;
				if (a > 0) o.setPixel32(xx, yy, (a << 24) | c);
			}
		}
		o.unlock();
		return o;
	}

	/** 登记一对两态精灵：idle 显示 off，hover 显示 on */
	function twoState(id:String, on:FlxSprite, off:FlxSprite):Void {
		on.visible = false;
		hoverOn.set(id, on);
		hoverOff.set(id, off);
		on.angle = 0;
		off.angle = 0;
		sBase.set(on, [on.scale.x, on.scale.y]);
		sBase.set(off, [off.scale.x, off.scale.y]);
	}

	/**
	 * hover 进场 / 退场动画 —— 逐行对应 0.5 script_15.lua 1641-1679 行（UPPER BUTTOMS）：
	 *   进：setProperty(angle,30) → doTweenAngle(→90, 0.4, elasticOut)
	 *       startTween(scale, {gs+0.04}, 0.4, elasticOut)
	 *   出：setProperty(angle,-90) → doTweenAngle(→0, 0.4, expoOut)
	 *       startTween(scale, {gs}, 0.4, elasticOut)
	 * 方形盘转 90° 轮廓不变（素材自带 −10° 倾角），所以肉眼看到的是图标侧翻 + 过冲回弹。
	 */
	function animIn(s:FlxSprite):Void {
		var b = sBase.get(s);
		if (b == null) return;
		FlxTween.cancelTweensOf(s);
		FlxTween.cancelTweensOf(s.scale);
		s.angle = 30;
		FlxTween.angle(s, 30, 90, 0.4, {ease: FlxEase.elasticOut});
		FlxTween.tween(s.scale, {x: b[0] * 1.04, y: b[1] * 1.04}, 0.4, {ease: FlxEase.elasticOut});
	}

	function animOut(s:FlxSprite):Void {
		var b = sBase.get(s);
		if (b == null) return;
		FlxTween.cancelTweensOf(s);
		FlxTween.cancelTweensOf(s.scale);
		s.angle = -90;
		FlxTween.angle(s, -90, 0, 0.4, {ease: FlxEase.expoOut});
		FlxTween.tween(s.scale, {x: b[0], y: b[1]}, 0.4, {ease: FlxEase.elasticOut});
	}

	/** 直接贴一张已合成的 BitmapData */
	function addBmd(bd:BitmapData, x:Float, y:Float, k:Float = 1, alpha:Float = 1):FlxSprite {
		var s = new FlxSprite();
		s.loadGraphic(bd);
		s.antialiasing = true;
		s.origin.set(0, 0);
		s.scale.set(S * k, S * k);
		s.x = x * S;
		s.y = y * S;
		s.alpha = alpha;
		add(s);
		return s;
	}

	/** 图集单帧静态贴图：按 xml 名字精确取帧（避免 addByPrefix 前缀歧义），保留 trim offset */
	function addFrameSpr(png:String, xml:String, frame:String, x:Float, y:Float, k:Float = 1):FlxSprite {
		var s = new FlxSprite();
		s.frames = flixel.graphics.frames.FlxAtlasFrames.fromSparrow(bmd(png), Assets.getText(xml));
		s.animation.addByNames("i", [frame], 0);
		s.animation.play("i");
		s.antialiasing = true;
		s.origin.set(0, 0);
		s.scale.set(S * k, S * k);
		s.x = x * S;
		s.y = y * S;
		add(s);
		return s;
	}

	/** 文本：cx 为水平中心（或左边界），baseline 为基线（按字体 ascender 反推 y） */
	function addText(cx:Float, baseline:Float, size:Float, txt:String, font:String, color:Int = 0xFFFFFFFF,
			border:Float = 0, borderColor:Int = 0xFF181821, spacing:Float = 0, center:Bool = true):FlxText {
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
		f.antialiasing = true;
		f.updateHitbox();
		f.x = center ? (cx * S - f.width / 2) : cx * S;
		f.y = baseline * S - f.height * 0.80;
		f.origin.set(f.width / 2, f.height / 2);
		add(f);
		return f;
	}

	/** 文本：以 (cx,cy) 为几何中心（对应静态稿 anchor='mm'） */
	function addTextC(cx:Float, cy:Float, size:Float, txt:String, font:String, color:Int = 0xFFFFFFFF,
			border:Float = 0, borderColor:Int = 0xFF181821, spacing:Float = 0):FlxText {
		var f = addText(0, 0, size, txt, font, color, border, borderColor, spacing, true);
		f.x = cx * S - f.width / 2;
		f.y = cy * S - f.height / 2;
		return f;
	}

	/** 文本：左边界 x、垂直中心 cy（对应静态稿 anchor='lm'） */
	function addTextL(x:Float, cy:Float, size:Float, txt:String, font:String, color:Int = 0xFFFFFFFF,
			border:Float = 0, borderColor:Int = 0xFF181821, spacing:Float = 0):FlxText {
		var f = addText(0, 0, size, txt, font, color, border, borderColor, spacing, false);
		f.x = x * S;
		f.y = cy * S - f.height / 2;
		return f;
	}

	/** ACT1 右侧灰环：原版外径 20 / 内径 8.8 浅灰(223)甜甜圈，中间露白 */
	function ringBmd():BitmapData {
		var bd = new BitmapData(32, 26, true, 0);
		var a = new Shape();
		a.graphics.beginFill(0xFFDFDFDF, 1);
		a.graphics.drawCircle(14.7, 12.9, 10);
		var b = new Shape();
		b.blendMode = BlendMode.ERASE;
		b.graphics.beginFill(0xFF000000, 1);
		b.graphics.drawCircle(14.7, 12.9, 4.4);
		bd.draw(a);
		bd.draw(b);
		return bd;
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
		FlxG.camera.bgColor = 0xFF0E0E14;
		Input.init();

		// 0.6 实测契约（1600×720 / 844×390 两次采样 + Options 里的 "Screen Ratio: Base"）：
		// 等比适配 + 居中 + 补边。RatioScaleMode 下 FlxG.width/height 恒为 1280×720，
		// 引擎把整层放大/缩小并对齐，所以 S 恒为 1，所有坐标就是 1280×720 的设计值。
		FlxG.scaleMode = new flixel.system.scaleModes.RatioScaleMode();
		S = 1;

		build();
		ready = true;

		// 主菜单 BGM = Sunlight Blessing（0.6 实际播放曲）
		FlxG.sound.playMusic(snd(MUS + "Sunlight Blessing.ogg"), 0.75, true);
	}

	/** 窗口尺寸变化不再重建：S 恒为 1，缩放交给 RatioScaleMode 统一处理 */
	function onStageResize(e:Event):Void {}

	function build():Void {
		// ① 背景：day_bg(1280×570) y=75 + day_x1 向右补宽
		//    太阳层：GL 顶点实测 = day_sunx1.png(966×966) 画成 1112.2×1112.2 @(483.9,-193.1)，k=1.1513
		//    （此前误用 0.5 版 sun_layer_06.png 整屏铺，素材与位姿都错，普通 alpha 叠加）
		addImg(M + "bg/day_bg.png", 0, 75);
		addImg(M + "bg/day_x1.png", 1280, 75);
		addImg(M + "bg/day_sunx1.png", 483.9, -193.1, 1.1513);

		// ② Mia idle：mei.png 是两帧横拼图集(1986×767)，必须按 xml 取单帧，否则会出现两个 Mia
		//    静态稿：aframe('idle0000') @(-15,-12) 0.93 + eyes 'idle0002' 同位置叠眼睛
		addFrameSpr(M + "mei/mei.png", M + "mei/mei.xml", "idle0000", -15, -12, 0.93);
		addFrameSpr(M + "mei/eyes.png", M + "mei/eyes.xml", "idle0002", -15, -12, 0.93);

		// ③ 选歌区（0.6 实测：erazor 748,306 @0.67；locked 803,440/573 @0.657 alpha 0.65；胶囊 795,247 @0.6667 sy0.96）
		addImg(M + "song/selectGlow.png", 518, 271, 0.66);
		for (c in SONG_CARDS) {
			addImg(M + "song/" + c.img + ".png", c.x, c.y, c.w, 0, false, c.song == null ? 0.65 : 1.0);
			hot(c.x, c.y, 410, 106, c.song == null ? "locked" : "song:" + c.song);
		}
		var cap = addImg(M + "act.png", 795, 247, 0.6667);
		cap.scale.y *= 0.96;
		var ring = new FlxSprite(880 * S, 250 * S);
		ring.pixels = ringBmd();
		ring.dirty = true;
		ring.antialiasing = true;
		ring.scale.set(S, S);
		add(ring);
		addTextC(844, 264, 19.5, "ACT1", "vipna.otf", 0xFF1E1C28);
		addTextL(930, 266, 25, "Save our Haven", "vipna.otf", 0xFFFFFFFF, 0, 0xFF181821);
		addText(869, 397, 16, "02:24", "right.ttf", 0xFF1A1822, 0, 0xFF181821, 0, true);
		addTextL(901, 393, 14, "by rareblin ft. eden_essence", "right.ttf");

		// ④ 右侧主题条（0.6 实测：variant 1212,232 @0.667；白块 1218,337 @0.671 sy0.979；
		//    太阳 1216,335 @0.640 深底；月 1215,283 @0.650；云 1215,386 @0.667）
		addImg(M + "variant.png", 1212, 232, 0.667);
		var selBlock = addImg(M + "var_select.png", 1218, 337, 0.671);
		selBlock.scale.y *= 0.979;
		addImg(M + "var_blood.png", 1215, 283, 0.650);
		addImg(M + "var_cloud.png", 1215, 386, 0.667);
		var vsun = addImg(M + "var_sun.png", 1216, 335, 0.640);
		vsun.color = 0xFF161620;
		hot(1210, 244, 60, 60, "variant:var_blood");
		hot(1210, 322, 60, 60, "variant:var_sun");
		hot(1210, 386, 60, 60, "variant:var_cloud");

		// ⑤ 顶栏五键（buttom.png 素材自带 −9.35° 倾角，勿再旋转；组 84×84 中心落在 x+28,38）
		//    hover 实测：底盘整体刷成 rgb(206,207,216)，图标不动（白色填充与白盘同色而"消失"只剩描边）
		for (i in 0...TOP_ICONS.length) {
			var x = [18.0, 85.0, 155.0, 224.0, 292.0][i];
			var last = (i == TOP_ICONS.length - 1);
			var k = 0.669;
			var pl = bmd(M + (last ? "but_orders.png" : "buttom.png"));
			var ic = bmd(M + TOP_ICONS[i] + ".png");
			var idle = new BitmapData(84, 84, true, 0);
			idle.draw(last ? grayBmd(pl, 0.10) : liftBmd(pl));
			idle.draw(last ? grayBmd(ic, 0.0) : ic);
			var hov = new BitmapData(84, 84, true, 0);
			hov.draw(solidBmd(pl, 0xFFCED0D8));
			hov.draw(last ? grayBmd(ic, 0.0) : ic);
			var id = "top:" + TOP_ICONS[i];
			var sx = (x + 28) * S, sy = 38 * S;
			var off = addBmd(idle, 0, 0, k);
			off.origin.set(off.width / 2, off.height / 2);
			off.x = sx - off.width / 2;
			off.y = sy - off.height / 2;
			var on = addBmd(hov, 0, 0, k);
			on.origin.set(on.width / 2, on.height / 2);
			on.x = sx - on.width / 2;
			on.y = sy - on.height / 2;
			twoState(id, on, off);
			hot(x, 10, 56, 56, id);
		}
		for (i in 0...3) addImg(IMG + "menu/" + ["coins.png", "keys.png", "cds.png"][i], 1041 + i * 74, 10, 0.668);
		addText(568, 30, 18, "GAME PROGRESS", "right.ttf", 0xFFFFFFFF, 0, 0xFF181821, -0.15, false);
		addText(642, 58, 36, "0.0%", "vipna.otf", 0xFFFFFFFF, 0, 0xFF181821, 0, true);
		// 货币数字：0.6 实际字体 audex 21；$ 与三个 0 分开落点
		var dollar = addTextC(1086.5, 57, 21, "$", "audex.ttf", 0xFFFFFFFF, 2);
		for (i in 0...3) addTextC(1100 + i * 74, 58, 21, "0", "audex.ttf", 0xFFFFFFFF, 2);

		// ⑥ 底栏：长条在下、盘在上（素材自带 −12°，勿再旋转）+ 条内居中标签
		//    底栏前先压一层底部暗化：GL 实测有 (0,620,1280,100) 的遮罩，逐像素反推 alpha≈0.33
		addBmd(new BitmapData(1280, 100, true, 0xFF000000), 0, 620, 1, 0.33);
		for (i in 0...BAR_IDS.length) {
			var x = 149.0 + 200 * i;
			var id = "bar:" + BAR_IDS[i];
			var bar = addImg(M + "but_menu.png", 205 + 200 * i, 660, 0.625);
			bar.scale.y *= 1.04;
			// hover 实测：同形同位的胶囊整体刷成纯白 rgb(255,255,255)，盘/图标/文字均不动
			var white = solidBmd(bmd(M + "but_menu.png"), 0xFFFFFFFF);
			var hb = addBmd(white, 205 + 200 * i, 660, 0.625);
			hb.scale.y *= 1.04;
			twoState(id, hb, bar);
			// 盘与图标都去色（Awards 留 62% 原色，其余留 10%），图标缩到 82/99 后落在盘内 (8,8)
			addBmd(grayBmd(bmd(M + "menu_" + BAR_IDS[i] + ".png"), BAR_IDS[i] == "awards" ? 0.62 : 0.10), x, 650, 0.67);
			addBmd(grayBmd(bmd(M + BAR_ICONS[i] + ".png"), 0.0), x + 8 * 0.67, 650 + 8 * 0.67, 0.67 * 82 / 99);
			barTexts.push(addTextL(268 + 200 * i, 691, 23, BAR_LABELS[i], "right.ttf", 0xFF9696A1, 0, 0, 0.4));
			hot(149 + 200 * i, 645, 200, 74, "bar:" + BAR_IDS[i]);
		}
		addImg(M + "timer.png", 36, 667, 0.66);
		// 左下是本地时钟，不是播放计时：0.5 script_15.lua 原文
		//   makeSprite('time','game_interface/main/hour',25,658) + setTextString('timet', os.date("%H:%M"))
		clock = addTextC(76, 682, 13, "--:--", "vipna.otf");

		// ⑨ 指针层：箭头 cursor.png(56×59) / 悬停手指 cursorHand.png(50×53)，画在最上层
		curArrow = addImg(IMG + "menu/cursor.png", 0, 0, 0.68);
		curHand = addImg(IMG + "menu/cursorHand.png", 0, 0, 0.68);
		curArrow.visible = false;
		curHand.visible = false;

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

		// ⑧ 问号徽标：底盘由卡面 erazor.png 自带（+10° 深蓝方盘），只画字。
		//    字体 sport.ttf 48；白层 border 5.72、黑层 border 2.8 并右移 3.3 / 下移 1.0（右黑更厚）。
		var qf = Assets.getFont(FON + "sport.ttf").fontName;
		var wq = new FlxText(0, 0, 0, "?", Std.int(48 * S));
		wq.setFormat(qf, Std.int(48 * S), 0xFFFDFBFF, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, 0xFFFCFAFF);
		wq.borderStyle = FlxTextBorderStyle.OUTLINE;
		wq.borderSize = 5.72 * S;
		wq.borderColor = 0xFFFCFAFF;
		wq.antialiasing = true;
		wq.updateHitbox();
		wq.x = 1105 * S;
		wq.y = 337 * S;
		add(wq);

		var bq = new FlxText(0, 0, 0, "?", Std.int(48 * S));
		bq.setFormat(qf, Std.int(48 * S), 0xFFFDFBFF, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, 0xFF16141E);
		bq.borderStyle = FlxTextBorderStyle.OUTLINE;
		bq.borderSize = 2.8 * S;
		bq.borderColor = 0xFF16141E;
		bq.antialiasing = true;
		bq.updateHitbox();
		bq.x = 1105 * S + 3.3 * S;
		bq.y = 337 * S + 1.0 * S;
		add(bq);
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
				default: null;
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
		updateClock();
		updatePointer();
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

	/** 左下本地时间 HH:MM，每帧刷新（0.6 里就是系统钟点） */
	function updateClock():Void {
		if (clock == null) return;
		var d = Date.now();
		var hh = d.getHours();
		var mm = d.getMinutes();
		var t = (hh < 10 ? "0" : "") + hh + ":" + (mm < 10 ? "0" : "") + mm;
		if (clock.text != t) {
			clock.text = t;
			// 文本换字会改宽度，按几何中心 (76,682) 重新居中
			clock.x = 76 * S - clock.width / 2;
			clock.y = 682 * S - clock.height / 2;
		}
	}

	function hitId(mx:Float, my:Float):String {
		for (i in 0...bump.length) {
			var b = bump[i];
			var bx = b.x / S, by = b.y / S, bw = b.width / S, bh = b.height / S;
			if (mx >= bx && mx <= bx + bw && my >= by && my <= by + bh) return bumpId[i];
		}
		return null;
	}

	/** 只有顶栏圆盘键参与旋转/放大；底栏胶囊按用户口径「调白就行」 */
	function spin(id:String):Bool {
		if (id == null) return false;
		return id.indexOf("bar:") != 0;
	}

	/** 指针与 hover：命中可点区 → 换白底盘 + 手指；否则箭头。按下不做任何视觉变化（0.6 实测） */
	function updatePointer():Void {
		if (!Input.hasMove) return;
		var mx = Input.mx / S, my = Input.my / S;
		var hit = hitId(mx, my);
		if (hit != hoverId) {
			if (hoverId != null) {
				var p = hoverOn.get(hoverId);
				if (p != null) p.visible = false;
				var q = hoverOff.get(hoverId);
				if (q != null) {
					q.visible = true;
					if (spin(hoverId)) animOut(q);
				}
			}
			hoverId = hit;
			if (hit != null) {
				var p = hoverOn.get(hit);
				if (p != null) {
					p.visible = true;
					if (spin(hit)) animIn(p);
				}
				var q = hoverOff.get(hit);
				if (q != null) q.visible = false;
			}
		}
		if (hit != null) {
			curHand.visible = true;
			curArrow.visible = false;
			curHand.x = mx * S - 7 * S;
			curHand.y = my * S - 9 * S;
		} else {
			curHand.visible = false;
			curArrow.visible = true;
			curArrow.x = mx * S;
			curArrow.y = my * S;
		}
	}
}
