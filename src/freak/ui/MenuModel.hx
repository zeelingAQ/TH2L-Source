package freak.ui;

import freak.ui.MenuTable;
import freak.ui.Item;
import freak.ui.Screen;

/**
 * 菜单运行状态机：分区光标、横移/纵移、确认、返回、历史栈。
 *
 * 主菜单按 0.6 实机布局分成 5 个区（见 MenuLayout）：
 *   top（顶栏 5 键）→ act（ACT 行）→ cards（曲目卡列）→ nav（底部导航），rail（右侧竖排）从 cards 往右进。
 * 其它界面是普通列表，只有一个区。
 */
class MenuModel {
	public var lang:Lang;
	public var stack:Array<String> = ["main"];
	public var table:Map<String, Screen> = new Map();
	/** 当前区：nav / top / act / cards / rail */
	public var zone:String = "nav";
	/** 各区自己的光标位置 */
	public var zoneCursor:Map<String, Int> = new Map();
	/** 当前主题（blood / day / cloud） */
	public var theme:String = "blood";
	/** 已选难度（harmless/standard/bloodmoon），默认 standard */
	public var difficulty:String = "standard";
	/** 记录执行过的动作，便于渲染层/测试观察 */
	public var trail:Array<String> = [];

	public static var ZONE_ORDER:Array<String> = ["top", "act", "cards", "nav"];

	public function new(lang:Lang) {
		this.lang = lang;
		for (s in MenuTable.all()) table.set(s.id, s);
	}

	public function current():Screen return table.get(stack[stack.length - 1]);

	/** 当前屏是否分区布局 */
	public inline function isMain():Bool return current().layout == "main";

	public function zoneItems(z:String):Array<Item> {
		var s = current();
		return switch (z) {
			case "nav": s.items == null ? [] : s.items;
			case "top": s.top == null ? [] : s.top;
			case "rail": s.rail == null ? [] : s.rail;
			case "cards": s.cards == null ? [] : s.cards;
			case "act": s.act == null ? [] : [s.act];
			default: [];
		};
	}

	/** 当前区的条目 */
	public function items():Array<Item> {
		var z = isMain() ? zone : "nav";
		return zoneItems(z);
	}

	public var cursor(get, set):Int;
	function get_cursor():Int return zoneCursor.exists(zone) ? zoneCursor.get(zone) : 0;
	function set_cursor(v:Int):Int {
		zoneCursor.set(zone, v);
		return v;
	}

	/** 条目最终文案：0.6 优先 → 0.5 兜底 */
	public function label(it:Item):String {
		if (it.label != null && it.label != "") return lang.t(it.label, it.fallback);
		if (it.fallback != null) return lang.t05(it.fallback);
		return it.id;
	}

	public function title():String {
		var s = current();
		if (s.title != null && s.title != "") return lang.t(s.title, s.fallbackTitle);
		if (s.fallbackTitle != null) return lang.t05(s.fallbackTitle);
		return s.id;
	}

	/** 区内横移 */
	public function move(delta:Int):Void {
		var n = items().length;
		if (n == 0) return;
		cursor = (cursor + delta % n + n) % n;
	}

	/** 纵向换区（dir = -1 上 / +1 下），空区跳过 */
	public function moveVertical(dir:Int):Bool {
		if (!isMain()) return false;
		var i = ZONE_ORDER.indexOf(zone);
		if (i < 0) i = ZONE_ORDER.length - 1;
		for (step in 1...ZONE_ORDER.length + 1) {
			var j = i + dir * step;
			if (j < 0 || j >= ZONE_ORDER.length) break;
			var z = ZONE_ORDER[j];
			if (zoneItems(z).length > 0) {
				zone = z;
				return true;
			}
		}
		return false;
	}

	/** 从曲目卡往右进右侧竖排主题栏 */
	public function moveRightRail():Bool {
		if (!isMain() || zone != "cards") return false;
		if (zoneItems("rail").length == 0) return false;
		zone = "rail";
		return true;
	}

	public inline function selected():Item {
		var it = items();
		var c = cursor;
		return it.length == 0 || c >= it.length ? null : it[c];
	}

	public function back():Bool {
		if (stack.length <= 1) return false;
		stack.pop();
		zone = "nav";
		for (k in zoneCursor.keys()) zoneCursor.set(k, 0);
		return true;
	}

	public function goto(screen:String):Void {
		if (!table.exists(screen)) return;
		stack.push(screen);
		zone = "nav";
		for (k in zoneCursor.keys()) zoneCursor.set(k, 0);
	}

	/** 确认当前项：解析 "goto:x" / "pick:x" / "theme:x" / "exit" 等动作 */
	public function confirm():String {
		var it = selected();
		if (it == null) return "";
		if (it.enabled == false) {
			trail.push("locked:" + it.id);
			return "locked";
		}
		var act = it.action == null ? "" : it.action;
		trail.push(act);
		if (StringTools.startsWith(act, "goto:")) {
			var target = act.substr(5);
			if (table.exists(target)) goto(target);
			else trail.push("missing-screen:" + target);
		} else if (StringTools.startsWith(act, "pick:")) {
			difficulty = act.substr(5);
		} else if (StringTools.startsWith(act, "theme:")) {
			theme = act.substr(6);
		} else if (act == "back") {
			back();
		}
		return act;
	}

	/** 难度说明（0.5 的三段文案） */
	public function difficultyDesc():String {
		var key = switch (difficulty) {
			case "harmless": "v05.main.DIFF_DESC_H";
			case "bloodmoon": "v05.main.DIFF_DESC_B";
			default: "v05.main.DIFF_DESC_S";
		}
		return lang.t05(key);
	}

	/** 是否有某项（按 id 查当前区 / 当前屏全部区） */
	public function has(id:String):Bool return indexOf(id) >= 0;

	public function indexOf(id:String):Int {
		var it = items();
		for (i in 0...it.length) if (it[i].id == id) return i;
		return -1;
	}

	/** 全屏范围内找某个 id（跨区） */
	public function find(id:String):{zone:String, index:Int} {
		for (z in ["nav", "top", "act", "cards", "rail"]) {
			var it = zoneItems(z);
			for (i in 0...it.length) if (it[i].id == id) return {zone: z, index: i};
		}
		return null;
	}
}
