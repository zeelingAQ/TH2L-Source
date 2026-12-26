package freak.ui;

/**
 * 主菜单布局（照 0.6 联机版实机截图逐块量取）。
 *
 * 参考帧 844×390：这是 0.6 网页版在 844×390 窗口下的实机截图尺寸，
 * 所有矩形都按这张截图量出来的像素写，渲染时按画面实际宽高等比缩放。
 *
 * 真实结构（不是网格）：
 *   ① 顶栏        —— 5 个功能键（设置/帮助/订单/联机/赞助）+ 中部 GAME PROGRESS + 右侧货币
 *   ② 主面板      —— 圆角面板，左侧立绘 mei，背景按主题切换（day / cloud / blood）
 *   ③ ACT 行      —— 「ACT 1」胶囊 + 圆形切换键 + 章节名
 *   ④ 曲目卡列    —— 面板右侧竖排 3 张卡（解锁卡显示封面/时长/作者，未解锁盖 LOCKED）
 *   ⑤ 右侧竖排    —— 血月 / 晴 / 云 三主题（variant.png + var_blood / var_sun / var_cloud）
 *   ⑥ 底部导航    —— 图标+胶囊按钮横排（0.6 五项 + 0.5 补 Novel / Workday）
 */
class MenuLayout {
	public static inline var REF_W = 844.0;
	public static inline var REF_H = 390.0;

	/** 圆角主面板 */
	public static var panel = {x: 72.0, y: 30.0, w: 698.0, h: 338.0};
	/** 左侧立绘（mei） */
	public static var character = {x: 100.0, y: 58.0, w: 342.0, h: 300.0};
	/** ACT 行 */
	public static var act = {x: 505.0, y: 143.0, w: 240.0, h: 28.0};
	/** 曲目卡列（3 张，纵向） */
	public static var cards = {x: 480.0, y: 172.0, w: 268.0, h: 190.0};
	/** 右侧竖排主题栏 */
	public static var rail = {x: 726.0, y: 134.0, w: 36.0, h: 170.0};
	/** 底部图标导航带 */
	public static var navBar = {x: 60.0, y: 350.0, w: 700.0, h: 36.0};
	/** 左下时钟 */
	public static var clockBox = {x: 66.0, y: 352.0, w: 86.0, h: 32.0};
	/** 顶栏（整条） */
	public static var topBar = {x: 48.0, y: 10.0, w: 760.0, h: 26.0};

	/** 底部导航第 i 项（共 n 项）的槽位中心与宽度：从时钟右侧到面板右缘等分 */
	public static function navSlot(i:Int, n:Int):{x:Float, y:Float, w:Float} {
		var left = clockBox.x + clockBox.w + 10;
		var right = panel.x + panel.w;
		var step = (right - left) / n;
		return {x: left + step * (i + 0.5), y: navBar.y + navBar.h * 0.5, w: step};
	}

	/** 曲目卡第 i 张（共 n 张）：面板右侧竖排，间距 70 */
	public static function cardSlot(i:Int, n:Int):{x:Float, y:Float, w:Float, h:Float} {
		var gap = 8.0;
		var h = (cards.h - gap * (n - 1)) / n;
		return {x: cards.x, y: cards.y + (h + gap) * i, w: cards.w, h: h};
	}

	/** 右侧竖排主题第 i 个 */
	public static function railSlot(i:Int, n:Int):{x:Float, y:Float, w:Float, h:Float} {
		var step = rail.h / n;
		return {x: rail.x + rail.w * 0.5, y: rail.y + step * (i + 0.5), w: rail.w, h: step};
	}

	/** 顶栏第 i 个功能键（共 n 个，左侧起，间距 30） */
	public static function topSlot(i:Int, n:Int):{x:Float, y:Float} {
		return {x: topBar.x + 17 + 30.0 * i, y: topBar.y + topBar.h * 0.5};
	}

	/** 命中测试：触摸/鼠标落点属于哪个区域 */
	public static function hitZone(x:Float, y:Float):String {
		if (inBox(x, y, navBar)) return "nav";
		if (inBox(x, y, rail)) return "rail";
		if (inBox(x, y, cards)) return "cards";
		if (inBox(x, y, act)) return "act";
		if (inBox(x, y, topBar)) return "top";
		return "";
	}

	public static function inBox(x:Float, y:Float, b:{x:Float, y:Float, w:Float, h:Float}):Bool {
		return x >= b.x && x <= b.x + b.w && y >= b.y && y <= b.y + b.h;
	}

	/** 把参考帧坐标换算到实际画面 */
	public static function scaleX(x:Float, screenW:Int):Float return x * screenW / REF_W;
	public static function scaleY(y:Float, screenH:Int):Float return y * screenH / REF_H;
}
