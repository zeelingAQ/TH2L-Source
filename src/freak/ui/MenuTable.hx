package freak.ui;

/**
 * 合并后的界面表（0.6 为主、0.5 补齐）。
 *
 * 逐屏对过两版真实语言表的结论：
 *   0.6 en.lang 261 键：main 21 / game 21 / loading 6 / pause 10 / results 10 /
 *                       options 71 / orders 7 / order 24 / wishes 8 / awards 5 /
 *                       award 36 / awardshop 17 / netplay 20 / net 5
 *   0.5 六个 CSV 188 键：main 37 / options 43 / lang 30 / shop 57 / flash 5 / manual 16
 *
 * → 0.6 的选项、订单、抽卡、成就、联机、结算都是完整的，不能因为"没印象"就退回 0.5；
 *   0.5 真正独有的是：难度三档与说明、Novel / Workday 两个模式名、商店 10 件道具与台词、
 *   说明书 6 章、Grunt Sounds / Gamepad Rumble / Low HP Bleeding 三个选项项。
 */
class MenuTable {
	static function mk(id:String, label:String, fallback:String, action:String, orig:String,
			?desc:String, ?descFb:String):Item {
		return {id: id, label: label, fallback: fallback, action: action, orig: orig, desc: desc, descFallback: descFb};
	}

	/**
	 * 主菜单：按 0.6 实机布局分区（见 MenuLayout），不是网格。
	 *
	 *   底部导航（items，光标横移）= Shop · Wishes · Modules · Novel · Workday · Arena · Awards
	 *     —— Shop/Wishes/Modules/Arena/Awards 来自 0.6；Novel / Workday 只有 0.5 有，
	 *        用 0.5 原图标 snovel.png / swork.png，操作也照 0.5。
	 *   ACT 行（act）= 0.6 的「ACT 1 + 章节名 + 圆形切换键」，按它进曲目选择。
	 *   顶栏（top）= 0.6 的 5 个功能键（设置/说明书/订单/联机/致谢）。
	 *   右侧竖排（rail）= 0.6 的血月 / 晴 / 云 三主题。
	 *   曲目卡（cards）= 0.6：解锁卡显示封面/时长/作者，未解锁盖 LOCKED。
	 */
	public static function main():Screen {
		return {
			id: "main",
			title: "main.gameProgress",
			layout: "main",
			items: [
				mk("shop", "main.shop", "v05.main.SHOP", "goto:shop", "0.6+0.5"),
				mk("wishes", "main.wishes", "v05.main.GACHA", "goto:wishes", "0.6+0.5"),
				mk("modules", "main.mod", "v05.main.MODULES", "goto:modules", "0.6+0.5"),
				mk("novel", "", "v05.main.NOVEL", "goto:novel", "0.5"),
				mk("workday", "", "v05.main.WORKDAY", "goto:workday", "0.5"),
				mk("arena", "main.arena", "", "goto:arena", "0.6"),
				mk("awards", "main.awards", "", "goto:awards", "0.6")
			],
			act: mk("play", "main.act1", "v05.main.ACT_SAVING", "goto:act", "0.6+0.5"),
			top: [
				{id: "options", label: "pause.options", fallback: "v05.options.TITLE", action: "goto:options", orig: "0.6+0.5", iconOnly: true},
				{id: "help", label: "", fallback: "v05.manual.INDEX", action: "goto:manual", orig: "0.5", iconOnly: true},
				{id: "orders", label: "orders.title2", fallback: "v05.main.order_info", action: "goto:orders", orig: "0.6", iconOnly: true},
				{id: "netplay", label: "netplay.title", fallback: "", action: "goto:netplay", orig: "0.6", iconOnly: true},
				{id: "donate", label: "", fallback: "", action: "goto:credits", orig: "0.5", iconOnly: true}
			],
			rail: [
				{id: "theme_blood", label: "awardshop.bloodmoon", fallback: "", action: "theme:blood", orig: "0.6", iconOnly: true},
				{id: "theme_day", label: "awardshop.day", fallback: "", action: "theme:day", orig: "0.6", iconOnly: true},
				{id: "theme_cloud", label: "awardshop.cloudy", fallback: "", action: "theme:cloud", orig: "0.6", iconOnly: true}
			],
			cards: [
				mk("card_erazor", "", "v05.main.song_erazor", "goto:difficulty", "0.6"),
				{id: "card_locked1", label: "", action: "", orig: "0.6", enabled: false, iconOnly: true},
				{id: "card_locked2", label: "", action: "", orig: "0.6", enabled: false, iconOnly: true}
			],
			columns: 1,
			orig: "0.6+0.5",
			note: "布局照 0.6 联机版实机；底栏在 0.6 五项基础上插入 0.5 的 Novel / Workday"
		};
	}

	public static function acts():Screen {
		return {
			id: "act",
			title: "main.act",
			items: [
				mk("act1", "main.act1", "v05.main.ACT_SAVING", "goto:songselect", "0.6+0.5"),
				mk("act2", "main.act2", "v05.main.ACT_BLINDED", "goto:songselect", "0.6+0.5"),
				mk("blood1", "main.blood1", "", "goto:songselect", "0.6"),
				mk("blood2", "main.blood2", "", "goto:songselect", "0.6"),
				mk("cloud1", "main.cloud1", "", "goto:songselect", "0.6")
			],
			columns: 5,
			orig: "0.6",
			note: "0.6 的 ACT 列表（5 章）；前两章 0.5 有对应文案，另三章 0.6 独有"
		};
	}

	/** 难度选择：0.6 的 en.lang 里没有任何难度条目 → 整个界面采用 0.5 的结构与说明 */
	public static function difficulty():Screen {
		return {
			id: "difficulty",
			title: "",
			fallbackTitle: "v05.main.DIFF",
			items: [
				{id: "harmless", label: "", fallback: "v05.main.DIFF_HARMLESS", action: "pick:harmless", orig: "0.5", descFallback: "v05.main.DIFF_DESC_H"},
				{id: "standard", label: "", fallback: "v05.main.DIFF_STANDARD", action: "pick:standard", orig: "0.5", descFallback: "v05.main.DIFF_DESC_S"},
				{id: "bloodmoon", label: "", fallback: "v05.main.DIFF_BLOODMOON", action: "pick:bloodmoon", orig: "0.5", descFallback: "v05.main.DIFF_DESC_B"}
			],
			columns: 3,
			orig: "0.5",
			note: "0.6 无难度文案与三档说明，按 0.5 的界面与操作实现"
		};
	}

	public static function pause():Screen {
		return {
			id: "pause",
			title: "game.paused",
			items: [
				mk("resume", "pause.continue", "", "resume", "0.6"),
				mk("restart", "pause.restart", "", "restart", "0.6"),
				mk("practice", "pause.practice", "v05.manual.PRACTICE", "practice", "0.6+0.5"),
				mk("options", "pause.options", "v05.options.TITLE", "goto:options", "0.6+0.5"),
				mk("coop", "pause.coop", "", "coop", "0.6"),
				mk("netplay", "pause.netplay", "", "netplay", "0.6"),
				mk("exit", "pause.exit", "", "exit", "0.6")
			],
			columns: 2,
			orig: "0.6",
			note: "暂停菜单 0.6 更全（含 Co-op / Netplay），直接用 0.6"
		};
	}

	/** 选项根页：0.6 的 5 个分类（GENERAL / VISUALS / SOUND / CONTROLS / BACK） */
	public static function options():Screen {
		return {
			id: "options",
			title: "",
			fallbackTitle: "v05.options.TITLE",
			items: [
				mk("cat_general", "options.1cat", "v05.options.CAT_0", "goto:opt_general", "0.6+0.5"),
				mk("cat_visuals", "options.2cat", "v05.options.CAT_1", "goto:opt_visuals", "0.6+0.5"),
				mk("cat_sound", "options.3cat", "v05.options.CAT_2", "goto:opt_sound", "0.6+0.5"),
				mk("cat_controls", "options.4cat", "v05.options.CAT_3", "goto:opt_controls", "0.6+0.5"),
				mk("cat_back", "options.5cat", "v05.options.BACK", "back", "0.6")
			],
			columns: 5,
			orig: "0.6",
			note: "0.6 的选项是完整的 5 分类 71 键；0.5 分类名只作兜底文案"
		};
	}

	/** 选项子页：0.6 的 71 个选项键打底，0.5 独有的三项补进对应页 */
	public static function optionsPage(cat:String):Screen {
		var items:Array<Item> = [];
		var title = "";
		switch (cat) {
			case "general":
				title = "options.1cat_title";
				items = [
					mk("fullscreen", "options.fullscreen", "v05.options.PREFS_0", "toggle", "0.6+0.5"),
					mk("downscroll", "options.downscroll", "v05.options.PREFS_1", "toggle", "0.6+0.5"),
					mk("showctrl", "options.showctrl", "v05.options.PREFS_2", "toggle", "0.6+0.5"),
					mk("lang", "options.lang", "v05.options.PREFS_3", "select", "0.6+0.5"),
					mk("v_lang", "options.v_lang", "v05.options.PREFS_4", "select", "0.6+0.5"),
					mk("tutor", "options.tutor", "", "toggle", "0.6"),
					mk("sectionsfx", "options.sectionsfx", "", "toggle", "0.6"),
					mk("notespeed", "options.notespeed", "", "slider", "0.6"),
					mk("vibration", "options.vibration", "", "slider", "0.6"),
					mk("discordrpc", "options.discordrpc", "", "toggle", "0.6"),
					mk("cinematic", "options.cinematic", "", "toggle", "0.6"),
					// 0.5 独有：手柄震动（0.6 只有手机振动，没有手柄震动）
					mk("rumble", "", "v05.options.OTHER_0", "toggle", "0.5")
				];
			case "visuals":
				title = "options.2cat_title";
				items = [
					mk("renderer", "options.renderer", "", "select", "0.6"),
					mk("fps", "options.fps", "v05.options.VISUALS_2", "select", "0.6+0.5"),
					mk("quality", "options.quality", "", "select", "0.6"),
					mk("uiQuality", "options.uiQuality", "", "select", "0.6"),
					mk("ratio", "options.ratio", "", "select", "0.6"),
					mk("shaders", "options.shaders", "v05.options.VISUALS_0", "toggle", "0.6+0.5"),
					mk("details", "options.details", "", "toggle", "0.6"),
					mk("flashes", "options.flashes", "", "toggle", "0.6"),
					mk("shake", "options.shake", "v05.options.VISUALS_1", "toggle", "0.6+0.5"),
					mk("zoom", "options.zoom", "", "toggle", "0.6"),
					// 0.5 独有：低血量流血
					mk("lowhp", "", "v05.options.VISUALS_3", "toggle", "0.5")
				];
			case "sound":
				title = "options.3cat_title";
				items = [
					mk("master", "options.master", "v05.options.SOUND_0", "slider", "0.6+0.5"),
					mk("music", "options.music", "v05.options.SOUND_1", "slider", "0.6+0.5"),
					mk("sound", "options.sound", "v05.options.SOUND_2", "slider", "0.6+0.5"),
					mk("uiSound", "options.uiSound", "", "slider", "0.6"),
					mk("dialogs", "options.dialogs", "v05.options.SOUND_3", "slider", "0.6+0.5"),
					mk("notehit", "options.notehit", "", "slider", "0.6"),
					// 0.5 独有：Fighter Grunt
					mk("grunt", "", "v05.options.SOUND_4", "slider", "0.5")
				];
			case "controls":
				title = "options.4cat_title";
				items = [
					mk("left", "options.left", "v05.options.INPUT_0", "keybind", "0.6+0.5"),
					mk("down", "options.down", "v05.options.INPUT_3", "keybind", "0.6+0.5"),
					mk("up", "options.up", "v05.options.INPUT_6", "keybind", "0.6+0.5"),
					mk("right", "options.right", "v05.options.INPUT_9", "keybind", "0.6+0.5"),
					mk("singerSwitch", "options.singerSwitch", "v05.options.INPUT_11", "keybind", "0.6+0.5"),
					mk("basic", "options.basic", "v05.options.INPUT_1", "keybind", "0.6+0.5"),
					mk("sec", "options.sec", "v05.options.INPUT_4", "keybind", "0.6+0.5"),
					mk("special", "options.special", "v05.options.INPUT_7", "keybind", "0.6+0.5"),
					mk("block", "options.block", "v05.options.INPUT_10", "keybind", "0.6+0.5"),
					mk("switch", "options.switch", "v05.options.INPUT_11", "keybind", "0.6+0.5"),
					mk("item1", "options.item1", "v05.options.INPUT_2", "keybind", "0.6+0.5"),
					mk("item2", "options.item2", "v05.options.INPUT_5", "keybind", "0.6+0.5"),
					mk("pet", "options.pet", "v05.options.INPUT_8", "keybind", "0.6+0.5")
				];
			default:
				title = "";
		}
		return {id: "opt_" + cat, title: title, items: items, columns: 1, orig: "0.6+0.5",
			note: "0.6 的 71 个选项键打底，0.5 独有项（手柄震动 / 低血量流血 / Grunt）补进对应页"};
	}

	/** 每日委托（0.6 完整：8 种改版规则 + 描述；0.5 独有三种挑战名补进来） */
	public static function orders():Screen {
		return {
			id: "orders",
			title: "orders.title2",
			items: [
				mk("rewards", "orders.rewards", "", "goto:reward", "0.6"),
				mk("auto", "orders.auto", "", "toggle", "0.6"),
				mk("o_switch", "order.switch", "v05.main.name_switch", "pick:switch", "0.6+0.5", "order.desc_switch", "v05.main.desc_switch"),
				mk("o_noheal", "order.noheal", "", "pick:noheal", "0.6", "order.desc_noheal", ""),
				mk("o_fragile", "order.fragile", "", "pick:fragile", "0.6", "order.desc_fragile", ""),
				mk("o_weak", "order.weak", "v05.main.name_weak", "pick:weak", "0.6+0.5", "order.desc_weak", "v05.main.desc_weak"),
				mk("o_speedup", "order.speedup", "v05.main.name_speedup", "pick:speedup", "0.6+0.5", "order.desc_speedup", "v05.main.desc_speedup"),
				mk("o_entity", "order.entity", "", "pick:entity", "0.6", "order.desc_entity", ""),
				mk("o_blind", "order.blind", "", "pick:blind", "0.6", "order.desc_blind", ""),
				mk("o_fightless", "order.fightless", "", "pick:fightless", "0.6", "order.desc_fightless", ""),
				// 0.5 独有：只唱 / 只打 / 不受伤
				mk("o_sing", "", "v05.main.name_sing", "pick:sing", "0.5", "", "v05.main.desc_sing"),
				mk("o_fight", "", "v05.main.name_fight", "pick:fight", "0.5", "", "v05.main.desc_fight"),
				mk("o_nohit", "", "v05.main.name_nohit", "pick:nohit", "0.5", "", "v05.main.desc_nohit"),
				mk("start", "orders.start", "", "start:order", "0.6")
			],
			columns: 2,
			orig: "0.6+0.5",
			note: "0.6 有 8 种改版规则与描述，0.5 多三种（只唱/只打/不受伤）→ 合并成 11 条挑战"
		};
	}

	/** 抽卡（0.6 完整：5 个库存分类 + 保底计数） */
	public static function wishes():Screen {
		return {
			id: "wishes",
			title: "wishes.title",
			items: [
				mk("inv_characters", "wishes.inv1", "", "goto:inv1", "0.6"),
				mk("inv_companions", "wishes.inv2", "", "goto:inv2", "0.6"),
				mk("inv_singer", "wishes.inv3", "", "goto:inv3", "0.6"),
				mk("inv_note", "wishes.inv4", "", "goto:inv4", "0.6"),
				mk("inv_modules", "wishes.inv5", "", "goto:inv5", "0.6"),
				mk("pulls", "wishes.pullsLeft", "", "info", "0.6")
			],
			columns: 5,
			orig: "0.6",
			note: "0.5 只有一个 GACHA 目录，0.6 拆成 5 个库存页"
		};
	}

	/** 成就 + 成就商店（0.6 完整：17 个成就 + 3 类可换物） */
	public static function awards():Screen {
		var a:Array<Item> = [];
		var pairs = [
			["firstCrush", "firstCrush_desc"], ["firstDeath", "firstDeath_desc"], ["fighterDead", "fighterDead_desc"],
			["noMiss", "noMiss_desc"], ["noHit", "noHit_desc"], ["50Crush", "50Crush_desc"],
			["noDmg", "noDmg_desc"], ["quickHitSB", "quickHitSB_desc"], ["mineBlock", "mineBlock_desc"],
			["perfectBloodmoon", "perfectBloodmoon_desc"], ["meiBombCritic", "meiBombCritic_desc"],
			["netplayWin", "netplayWin_desc"], ["soloFighterWin", "soloFighterWin_desc"],
			["fightlessWin", "fightlessWin_desc"], ["round30", "round30_desc"], ["allWishes", "allWishes_desc"],
			["allAwards", "allAwards_desc"]
		];
		a.push(mk("points", "awards.points", "", "info", "0.6"));
		for (p in pairs) a.push(mk("aw_" + p[0], "award." + p[0], "", "info", "0.6", "award." + p[1], ""));
		a.push(mk("shop", "awardshop.icons", "", "goto:award_shop", "0.6"));
		return {id: "awards", title: "awards.title2", items: a, columns: 3, orig: "0.6",
			note: "0.6 的成就共 17 条，全部有名称+描述；0.5 没有成就系统"};
	}

	public static function awardShop():Screen {
		var items:Array<Item> = [
			mk("tab_icons", "awardshop.icons", "", "tab:icons", "0.6"),
			mk("tab_banners", "awardshop.banners", "", "tab:banners", "0.6"),
			mk("tab_netprofile", "awardshop.netprofile", "", "tab:profile", "0.6")
		];
		for (k in ["default", "seiko", "mei", "gf", "neva", "teto", "miku", "tutor"])
			items.push(mk("prof_" + k, "awardshop." + k, "", "equip:" + k, "0.6"));
		for (k in ["day", "cloudy", "bloodmoon", "sunny", "moony"])
			items.push(mk("bg_" + k, "awardshop." + k, "", "buy:" + k, "0.6"));
		return {id: "award_shop", title: "awards.title1", items: items, columns: 4, orig: "0.6"};
	}

	/** 联机大厅（0.6 独有 20 键） */
	public static function netplay():Screen {
		return {
			id: "netplay",
			title: "netplay.title",
			items: [
				mk("parties", "netplay.parties", "", "goto:parties", "0.6"),
				mk("party", "netplay.party", "", "info", "0.6"),
				mk("makeParty", "netplay.makeParty", "", "net:make", "0.6"),
				mk("host", "netplay.host", "", "net:host", "0.6"),
				mk("nickname", "netplay.nickname", "", "input:nickname", "0.6"),
				mk("server", "netplay.server", "", "input:server", "0.6"),
				mk("partyName", "netplay.partyName", "", "input:partyName", "0.6"),
				mk("gamemode", "netplay.gamemode", "", "select:gamemode", "0.6"),
				mk("role", "netplay.role", "", "select:role", "0.6"),
				mk("players", "netplay.players", "", "info", "0.6"),
				mk("ready", "netplay.ready", "", "net:ready", "0.6"),
				mk("start", "netplay.start", "", "net:start", "0.6"),
				mk("leave", "netplay.leave", "", "net:leave", "0.6")
			],
			columns: 2,
			orig: "0.6",
			note: "0.5 完全没有联机"
		};
	}

	public static function results():Screen {
		return {
			id: "results",
			title: "results.final",
			items: [
				mk("notes", "results.notes", "", "info", "0.6"),
				mk("dmg", "results.dmg", "", "info", "0.6"),
				mk("style", "results.style", "", "info", "0.6"),
				mk("miss", "results.miss", "", "info", "0.6"),
				mk("taken", "results.taken", "", "info", "0.6"),
				mk("items", "results.items", "", "info", "0.6"),
				mk("time", "results.time", "", "info", "0.6"),
				mk("restart", "results.restart", "game.restart", "restart", "0.6"),
				mk("continue", "results.continue", "game.resume", "resume", "0.6")
			],
			columns: 1,
			orig: "0.6"
		};
	}

	/** 商店：0.6 有入口键 main.shop 但没有商品文案 → 整套用 0.5（10 件道具 + 台词 + 4 类型） */
	public static function shop():Screen {
		var items:Array<Item> = [];
		for (i in 0...10) {
			items.push({id: "item" + i, label: "", fallback: "v05.shop.ITEM_" + i, action: "buy:item" + i, orig: "0.5",
				descFallback: "v05.shop.ITEM_DESC_" + i});
		}
		return {id: "shop", title: "", fallbackTitle: "v05.main.SHOP", items: items, columns: 2, orig: "0.5",
			note: "0.6 只有 main.shop 一个入口键，商品名/说明/单价/类型全在 0.5 的 shop.csv（57 键）→ 商店按 0.5"};
	}

	/** 说明书：0.5 独有（manual.csv 16 键，6 章） */
	public static function manual():Screen {
		var items:Array<Item> = [];
		for (i in 0...6) {
			items.push({id: "ch" + i, label: "", fallback: "v05.manual.1_" + i, action: "goto:manual_" + i, orig: "0.5",
				descFallback: "v05.manual.1b" + i});
		}
		return {id: "manual", title: "", fallbackTitle: "v05.manual.INDEX", items: items, columns: 1, orig: "0.5",
			note: "0.6 没有说明书，0.5 有 6 章"};
	}

	/** 模块（0.6 的 modules 目录只有 bd.png + mods/，没有文案键） */
	public static function modules():Screen {
		return {id: "modules", title: "main.mod", items: [], columns: 1, orig: "0.6",
			note: "0.6 的 modules 只有底板 + 模组列表，无文案键；按 0.6 保持空壳"};
	}

	public static function credits():Screen {
		return {id: "credits", title: "", fallbackTitle: "v05.options.OTHER_1", items: [], columns: 1, orig: "0.5",
			note: "0.5 有 game_interface/credits 素材；0.6 无 credits 文案"};
	}

	/** Novel / Workday：只有 0.5 有名字，两版都没有独立素材目录 */
	public static function novel():Screen {
		return {id: "novel", title: "", fallbackTitle: "v05.main.NOVEL", items: [], columns: 1, orig: "0.5",
			note: "0.5 只有入口名，没有对应素材目录 → 按 0.5 行为直接进剧情流程"};
	}

	public static function workday():Screen {
		return {id: "workday", title: "", fallbackTitle: "v05.main.WORKDAY", items: [], columns: 1, orig: "0.5",
			note: "0.5 只有入口名，没有对应素材目录 → 按 0.5 行为直接进打工流程"};
	}

	/** 曲目选择：曲目清单取自 0.6 原包 assets/charts 的真实目录（12 首 + arena + practice） */
	public static function songSelect():Screen {
		var songs = ["bf-erazor", "bf-darken", "bf-overshadow", "bf-relevant", "bf-re-train", "bf-revamped",
			"gf-erazor", "gf-darken", "gf-overshadow", "gf-relevant", "drained", "pyroclastic"];
		var items:Array<Item> = [];
		var names = ["Young Erazor", "Female Erazor", "Male Erazor", "Relevant", "Re-Train", "Revamped",
			"Girlfriend Erazor", "Girlfriend Darken", "Girlfriend Overshadow", "Girlfriend Relevant", "Drained", "Pyroclastic"];
		for (i in 0...songs.length) {
			items.push({id: songs[i], label: "", fallback: "v05.main.song_" + (i < 3 ? ["erazor", "darken", "overshadow"][i] : ""), orig: "0.6",
				action: "", enabled: true});
			if (items[i].fallback == "v05.main.song_") items[i].fallback = "";
		}
		return {id: "songselect", title: "main.pickSong", items: items, columns: 2, orig: "0.6",
			note: "曲目来自 0.6 原包 assets/charts 的 12 个真实目录；前 3 首 0.5 有对应歌名"};
	}

	/** 竞技场（0.6 的无限循环模式，成就里提到 Loop 30） */
	public static function arena():Screen {
		return {id: "arena", title: "main.arena", items: [], columns: 1, orig: "0.6",
			note: "0.6 的 Arena 是循环战斗模式（award.round30「Reach Loop 30」），界面数据来自存档，无静态文案"};
	}

	public static function reward():Screen {
		return {id: "reward", title: "orders.rewards", items: [], columns: 1, orig: "0.6",
			note: "0.6 的奖励页（menu/reward 有 coins/cds/keys/shards 四类图标），内容随存档"};
	}

	/** 抽卡库存子页（0.6：Characters / Companions / Singer Skins / Note Skins / Hope Modules） */
	public static function inventory(n:Int):Screen {
		var keys = ["wishes.inv1", "wishes.inv2", "wishes.inv3", "wishes.inv4", "wishes.inv5"];
		return {id: "inv" + n, title: keys[n - 1], items: [], columns: 4, orig: "0.6",
			note: "库存内容来自存档，界面上是卡片网格（menu/wishes 素材）"};
	}

	public static function parties():Screen {
		return {id: "parties", title: "netplay.parties", items: [], columns: 1, orig: "0.6",
			note: "联机房间列表由服务器返回（menu/netplay 有 list/board 素材）"};
	}

	/** 说明书章节正文（0.5 的 1b0..1b5 六段长文） */
	public static function manualPage(i:Int):Screen {
		return {id: "manual_" + i, title: "", fallbackTitle: "v05.manual.1_" + i,
			items: [{id: "body", label: "", fallback: "v05.manual.1b" + i, action: "back", orig: "0.5"}],
			columns: 1, orig: "0.5", note: "正文取自 0.5 manual.csv"};
	}

	public static function all():Array<Screen> {
		var out:Array<Screen> = [
			main(), acts(), difficulty(), pause(), options(), orders(), wishes(), awards(), awardShop(),
			netplay(), results(), shop(), manual(), modules(), credits(), novel(), workday(),
			songSelect(), arena(), reward(), parties()
		];
		for (c in ["general", "visuals", "sound", "controls"]) out.push(optionsPage(c));
		for (n in 1...6) out.push(inventory(n));
		for (i in 0...6) out.push(manualPage(i));
		return out;
	}
}
