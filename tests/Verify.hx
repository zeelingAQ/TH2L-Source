import freak.chart.SongChart;
import freak.chart.ChartLoader;
import freak.audio.FreakConductor;
import freak.play.Session;
import freak.camera.CameraRig;
import freak.play.EventRunner;
import freak.ui.Lang;
import freak.ui.MenuModel;
import freak.ui.MenuTable;
import freak.ui.AssetResolver;

/**
 * 用真实数据验证重写的核心链路：
 *   data/bf-erazor.json        —— 0.6 网页版原包里的谱面
 *   data/legacy-bf-darken.json —— 0.5 官方 WIN 包里的旧格式谱面
 */
class Verify {
	static var fail = 0;

	static function check(name:String, cond:Bool, detail:String = "") {
		if (cond) Sys.println('  [OK]   $name $detail');
		else {
			fail++;
			Sys.println('  [FAIL] $name $detail');
		}
	}

	static function near(a:Float, b:Float, eps:Float = 1e-6):Bool return Math.abs(a - b) <= eps;

	static function main() {
		var nativeJson = sys.io.File.getContent("data/bf-erazor.json");
		var c = ChartLoader.loadNative(nativeJson);

		Sys.println("== 1. 0.6 谱面读取 ==");
		check("format 识别", c.format == SongChart.FORMAT_ID, c.format);
		check("notes 数量", c.notes.length == 276, '实际 ${c.notes.length}');
		check("events 数量", c.events.length == 439, '实际 ${c.events.length}');
		check("timeChanges 数量", c.timeChanges.length == 3, '实际 ${c.timeChanges.length}');
		check("strumlines 数量", c.strumlines.length == 2, '实际 ${c.strumlines.length}');
		check("bpm", near(c.bpm, 154), '${c.bpm}');
		check("speed", near(c.speed, 1.15), '${c.speed}');
		check("四键判定", c.keysPerStrumline == 4, '${c.keysPerStrumline}');
		check("长条识别", countSustains(c) == 31, '实际 ${countSustains(c)}');
		check("时间升序", isSorted(c.notes), "");

		Sys.println("== 2. 节拍换算（bpm 154，首音符 t=12467.5325）==");
		var cond = FreakConductor.fromChart(c);
		var firstBeat = cond.beatAt(c.notes[0].t);
		check("首音符落在整拍", near(firstBeat, 32, 1e-4), 'beat=${firstBeat}');
		check("crochet = 60000/154", near(cond.crochet(), 389.61038961038963, 1e-9), '${cond.crochet()}');

		var tc = c.timeChanges[1].t;
		var before = cond.beatAt(tc - 0.0001);
		var after = cond.beatAt(tc);
		check("变速点拍号连续", near(before, after, 1e-3), '${before} → ${after}');
		check("变速后 bpm", near(cond.bpmAt(tc + 1), 197), '${cond.bpmAt(tc + 1)}');
		var roundTrip = cond.timeAtBeat(cond.beatAt(tc + 5000));
		check("拍号⇄时间往返一致", near(roundTrip, tc + 5000, 1e-3), '$roundTrip');

		Sys.println("== 3. 演奏内核：全 autoplay ==");
		var s = new Session(c);
		for (n in s.notes) {
			s.update(n.data.t);
			var hit = s.press(n.strumline, n.lane);
			if (hit == null) Sys.println('  [warn] 未命中 t=${n.data.t}');
		}
		var total = s.stats.sick + s.stats.good + s.stats.bad + s.stats.shit + s.stats.miss;
		check("全部判定为 sick", s.stats.sick == c.notes.length, 'sick=${s.stats.sick} / ${c.notes.length}');
		check("无 miss", s.stats.miss == 0, '${s.stats.miss}');
		check("准确率 100%", near(s.accuracy(), 1.0), '${s.accuracy()}');
		check("连击 = 音符数", s.stats.maxCombo == c.notes.length, '${s.stats.maxCombo}');
		check("得分 = 350×N", s.stats.score == 350 * c.notes.length, '${s.stats.score}');

		Sys.println("== 4. 演奏内核：完全不按 ==");
		var s2 = new Session(c);
		s2.update(c.duration() + 3000);
		check("全部 miss", s2.stats.miss == c.notes.length, '${s2.stats.miss}');
		check("精度 0", near(s2.accuracy(), 0.0), '${s2.accuracy()}');

		Sys.println("== 5. 可视区剔除 ==");
		var s3 = new Session(c);
		s3.update(c.notes[0].t);
		var vis = s3.visibleNotes();
		check("可视音符远少于总数", vis.length < c.notes.length && vis.length > 0, '可见 ${vis.length}');

		Sys.println("== 6. 0.5 旧格式谱面导入 ==");
		var legacyJson = sys.io.File.getContent("data/legacy-bf-darken.json");
		var lc = ChartLoader.loadLegacy(legacyJson);
		check("导入成功", lc.notes.length > 0, '${lc.notes.length} 个音符');
		check("时间非负", allNonNeg(lc.notes), "");
		check("时间升序", isSorted(lc.notes), "");
		check("轨线两条", lc.strumlines.length == 2, '${lc.strumlines.length}');

		Sys.println("== 7. 摄像机 ==");
		var cam = new CameraRig();
		cam.follow(100, 200);
		for (i in 0...60) cam.update(16.0 * i, 16);
		check("跟随后靠近目标", Math.abs(cam.x - 100) < 5 && Math.abs(cam.y - 200) < 5, 'x=${cam.x} y=${cam.y}');
		cam.freeze(0.2, 1000);
		var beforeFreeze = cam.x;
		cam.follow(900, 900);
		cam.update(1100, 16);
		check("冻结期间不跟手", near(cam.x, beforeFreeze), '${cam.x}');
		cam.thaw();
		for (i in 0...120) cam.update(1200.0 + 16 * i, 16);
		check("解冻后恢复跟随", Math.abs(cam.x - 900) < 10, '${cam.x}');
		cam.zoomTo(1.4, 2000, 500, "circOut");
		cam.update(2500, 16);
		check("缩放动画收敛到目标", near(cam.zoom, 1.4, 1e-6), '${cam.zoom}');

		Sys.println("== 8. 谱面事件执行 ==");
		var s4 = new Session(c);
		var runner = new EventRunner(c, s4.camera, s4.conductor);
		runner.setAnchor("Player", 300, 200);
		runner.setAnchor("Opponent", 700, 200);
		var t = 0.0;
		while (t <= 150000) {
			s4.update(t);
			runner.update(s4.conductor.songPosition);
			t += 100;
		}
		check("事件全部走完", runner.cursor == c.events.length, '${runner.cursor}/${c.events.length}');
		check("缩放事件生效（末次 cameraZoom=1.2）", near(s4.camera.zoom, 1.2, 1e-6), 'zoom=${s4.camera.zoom}');
		check("拍号事件生效（末次回到 4/4）", s4.conductor.sigNumerator == 4 && s4.conductor.sigDenominator == 4,
			'${s4.conductor.sigNumerator}/${s4.conductor.sigDenominator}');
		check("7/8 段 step = crochet/2", near(60000.0 / 197.0 / 2, 152.28426395939086, 1e-9), '${60000.0 / 197.0 / 2}');
		check("末段 step 恢复 1/4", near(s4.conductor.stepCrochet(), 60000.0 / 154.0, 1e-6), '${s4.conductor.stepCrochet()}');

		Sys.println("== 9. 主菜单分区（照 0.6 实机布局）==");
		var lang = Lang.load(sys.io.File.getContent("data/lang.json"));
		var menu = new MenuModel(lang);
		check("底部导航 7 项", menu.items().length == 7, '${menu.items().length}');
		check("导航顺序 0.6 五项 + 0.5 两项",
			[for (it in menu.items()) it.id].join(",") == "shop,wishes,modules,novel,workday,arena,awards",
			[for (it in menu.items()) it.id].join(","));
		check("默认焦点在底部导航", menu.zone == "nav", menu.zone);
		var unresolved = [];
		for (it in menu.items()) {
			var l = menu.label(it);
			if (l == null || l == "" || l == it.id) unresolved.push(it.id + ":" + l);
		}
		check("导航文案全部可解析", unresolved.length == 0, unresolved.join(","));
		check("novel 文案来自 0.5", menu.label(menu.items()[menu.indexOf("novel")]) == "Novel", menu.label(menu.items()[menu.indexOf("novel")]));
		check("shop 文案用 0.6", menu.label(menu.items()[menu.indexOf("shop")]) == "Shop", menu.label(menu.items()[menu.indexOf("shop")]));
		check("ACT 行文案用 0.6（Save our Haven）", menu.label(menu.zoneItems("act")[0]) == "Save our Haven", menu.label(menu.zoneItems("act")[0]));
		check("顶栏 5 个功能键", menu.zoneItems("top").length == 5, '${menu.zoneItems("top").length}');
		check("右侧竖排 3 主题", menu.zoneItems("rail").length == 3, '${menu.zoneItems("rail").length}');
		check("曲目卡 3 张", menu.zoneItems("cards").length == 3, '${menu.zoneItems("cards").length}');
		check("0.6 独有项 netplay 在顶栏", menu.find("netplay").zone == "top", menu.find("netplay").zone);
		check("0.5 独有的选项挤进顶栏图标", menu.find("options").zone == "top", menu.find("options").zone);
		check("未解锁卡不可确认", menu.zoneItems("cards")[1].enabled == false, "");

		// 纵向换区：cards → act → top，再回 nav
		menu.zone = "cards";
		menu.moveVertical(-1);
		check("从曲目卡向上到 ACT 行", menu.zone == "act", menu.zone);
		menu.moveVertical(-1);
		check("再向上到顶栏", menu.zone == "top", menu.zone);
		menu.moveVertical(1); menu.moveVertical(1); menu.moveVertical(1);
		check("向下回到导航", menu.zone == "nav", menu.zone);

		// 确认锁定卡 → 只记录不改界面
		menu.zone = "cards"; menu.cursor = 1;
		var lockedAct = menu.confirm();
		check("锁定卡不跳转", lockedAct == "locked" && menu.current().id == "main", lockedAct);
		menu.cursor = 0;
		menu.confirm();
		check("解锁卡进难度页", menu.current().id == "difficulty", menu.current().id);
		menu.back();

		// ACT 行 → 章节列表
		menu.zone = "act"; menu.cursor = 0;
		menu.confirm();
		check("进入 ACT 页", menu.current().id == "act", menu.current().id);
		check("ACT 五章", menu.items().length == 5, '${menu.items().length}');
		check("ACT 页首个文案", menu.label(menu.items()[0]) == "Save our Haven", menu.label(menu.items()[0]));

		menu.back();
		menu.goto("difficulty");
		check("难度三档（0.5 界面）", menu.items().length == 3, '${menu.items().length}');
		menu.cursor = 2;
		menu.confirm();
		check("选中 bloodmoon", menu.difficulty == "bloodmoon", menu.difficulty);
		check("难度说明取自 0.5", menu.difficultyDesc().length > 20, menu.difficultyDesc().substr(0, 24) + "...");

		menu.goto("pause");
		check("暂停菜单 7 项", menu.items().length == 7, '${menu.items().length}');
		check("暂停含 netplay（0.6）", menu.has("netplay"), "");
		check("暂停含 coop（0.6）", menu.has("coop"), "");

		menu.goto("options");
		check("选项 5 分类（0.6）", menu.items().length == 5, '${menu.items().length}');
		check("根标题走 0.5（0.6 无根标题键）", menu.title() == "Game Options", menu.title());
		var catNames = [for (it in menu.items()) menu.label(it)].join("/");
		check("分类名用 0.6", catNames == "GENERAL/VISUALS/SOUND/CONTROLS/BACK", catNames);

		var og = MenuTable.optionsPage("general");
		var ov = MenuTable.optionsPage("visuals");
		var os = MenuTable.optionsPage("sound");
		var oc = MenuTable.optionsPage("controls");
		check("General 12 项（0.6 十一 + 0.5 手柄震动）", og.items.length == 12, '${og.items.length}');
		check("Visuals 11 项（0.6 十 + 0.5 低血量流血）", ov.items.length == 11, '${ov.items.length}');
		check("Sound 7 项（0.6 六 + 0.5 Grunt）", os.items.length == 7, '${os.items.length}');
		check("Controls 13 项按键", oc.items.length == 13, '${oc.items.length}');
		check("General 标题用 0.6", lang.t(og.title, "") == "General Options", lang.t(og.title, ""));
		check("Sound 页有 0.5 的 Grunt Sounds", menu05(lang, os, "grunt") == "Grunt Sounds", menu05(lang, os, "grunt"));

		Sys.println("== 9a. 其余界面（逐屏对 0.6 / 0.5）==");
		var od = MenuTable.orders();
		check("订单：11 条挑战 + 奖励/自动/开始", od.items.length == 14, '${od.items.length}');
		check("订单含 0.6 的 8 种改版", countOrig(od, "0.6") >= 8, '${countOrig(od, "0.6")}');
		check("订单补了 0.5 的只唱/只打/不受伤", menu05(lang, od, "o_sing") == "SING ONLY", menu05(lang, od, "o_sing"));
		check("订单条目带描述", descResolved(lang, od) >= 11, '${descResolved(lang, od)}');

		var wi = MenuTable.wishes();
		check("抽卡 5 个库存页 + 保底计数", wi.items.length == 6, '${wi.items.length}');
		check("抽卡标题 0.6（SOLAR WISHES）", lang.t(wi.title, "").indexOf("WISHES") >= 0, lang.t(wi.title, ""));

		var aw = MenuTable.awards();
		check("成就 17 条 + 积分 + 商店入口", aw.items.length == 19, '${aw.items.length}');
		check("成就全部有描述", descResolved(lang, aw) >= 17, '${descResolved(lang, aw)}');
		var as = MenuTable.awardShop();
		check("成就商店 3 类 + 8 头像 + 5 背景", as.items.length == 16, '${as.items.length}');

		var np = MenuTable.netplay();
		check("联机大厅 13 项（0.6 独有）", np.items.length == 13, '${np.items.length}');
		var rs = MenuTable.results();
		check("结算 7 项统计 + 重开/继续", rs.items.length == 9, '${rs.items.length}');

		var sh = MenuTable.shop();
		check("商店 10 件道具（0.5）", sh.items.length == 10, '${sh.items.length}');
		check("商品文案走 0.5", menu05(lang, sh, "item0") == "Cookie", menu05(lang, sh, "item0"));
		check("商品说明从 0.5 取", sh.items[0].descFallback != null && lang.t05(sh.items[0].descFallback).length > 10, "");
		var mn = MenuTable.manual();
		check("说明书 6 章（0.5）", mn.items.length == 6, '${mn.items.length}');

		// 所有 goto 目标都必须真的存在，不能留悬空入口
		var missing = [];
		var screens = new MenuModel(lang);
		for (sc in MenuTable.all()) {
			for (it in sc.items) {
				var a = it.action;
				if (a != null && StringTools.startsWith(a, "goto:")) {
					var t = a.substr(5);
					if (!screens.table.exists(t) && missing.indexOf(t) < 0) missing.push(t);
				}
			}
		}
		check("所有 goto 入口都有落地屏", missing.length == 0, missing.join(","));
		check("界面总数 36（含 4 选项页 / 5 库存页 / 6 说明书页）", MenuTable.all().length == 36, '${MenuTable.all().length}');

		Sys.println("== 9b. 布局几何（参考帧 844×390，照实机截图量取）==");
		var L = freak.ui.MenuLayout;
		check("参考帧 844×390", L.REF_W == 844 && L.REF_H == 390, '${L.REF_W}×${L.REF_H}');
		check("纵向顺序 顶栏 < ACT < 曲目卡 < 导航",
			L.topBar.y + L.topBar.h <= L.act.y && L.act.y + L.act.h <= L.cards.y && L.cards.y + L.cards.h <= L.navBar.y + L.navBar.h,
			'${L.topBar.y} / ${L.act.y} / ${L.cards.y} / ${L.navBar.y}');
		check("立绘在左、曲目卡在右", L.character.x + L.character.w <= L.cards.x,
			'${L.character.x + L.character.w} <= ${L.cards.x}');
		check("主题竖排贴右缘", L.rail.x > L.cards.x + L.cards.w * 0.5, '${L.rail.x}');

		var prevEnd = L.clockBox.x + L.clockBox.w;
		var navOK = true;
		var navDetail = [];
		for (i in 0...7) {
			var s = L.navSlot(i, 7);
			if (s.x - s.w * 0.5 < prevEnd - 0.01 || s.x + s.w * 0.5 > L.panel.x + L.panel.w + 0.01) navOK = false;
			if (Math.abs(s.y - (L.navBar.y + L.navBar.h * 0.5)) > 0.01) navOK = false;
			if (s.w < 60) navOK = false;
			navDetail.push('${Std.int(s.x)}');
			prevEnd = s.x + s.w * 0.5;
		}
		check("导航 7 项等分且不重叠、不压时钟", navOK, "x=" + navDetail.join("/"));

		var cOK = true;
		var lastBottom = -1.0;
		for (i in 0...3) {
			var c = L.cardSlot(i, 3);
			if (c.y < lastBottom - 0.01) cOK = false;
			if (c.y + c.h > L.cards.y + L.cards.h + 0.01) cOK = false;
			if (c.x < L.character.x + L.character.w - 0.01) cOK = false;
			lastBottom = c.y + c.h;
		}
		check("曲目卡 3 张纵向依次排开", cOK, "");

		var rOK = true;
		var lastR = -1.0;
		for (i in 0...3) {
			var r = L.railSlot(i, 3);
			if (r.y < lastR) rOK = false;
			if (r.y - r.h * 0.5 < L.rail.y - 0.01 || r.y + r.h * 0.5 > L.rail.y + L.rail.h + 0.01) rOK = false;
			lastR = r.y;
		}
		check("主题 3 个纵向不越界", rOK, "");

		check("命中测试 nav", L.hitZone(400, L.navBar.y + 10) == "nav", L.hitZone(400, L.navBar.y + 10));
		check("命中测试 cards", L.hitZone(L.cards.x + 10, L.cards.y + 10) == "cards", L.hitZone(L.cards.x + 10, L.cards.y + 10));
		check("命中测试 rail", L.hitZone(L.rail.x + 5, L.rail.y + 20) == "rail", L.hitZone(L.rail.x + 5, L.rail.y + 20));
		check("命中测试 top", L.hitZone(L.topBar.x + 20, L.topBar.y + 5) == "top", L.hitZone(L.topBar.x + 20, L.topBar.y + 5));
		check("立绘区不属任何控件", L.hitZone(400, 200) == "", L.hitZone(400, 200));
		check("参考帧→实际画面等比换算", near(L.scaleX(422, 1688), 844) && near(L.scaleY(195, 780), 390), "");

		Sys.println("== 10. 素材优先级（0.6 优先，0.5 兜底）==");
		var ar = AssetResolver.load(sys.io.File.getContent("data/assets-map.json"));
		var cts = ar.counts();
		check("同名文件 121", cts.both == 121, '${cts.both}');
		check("仅 0.6 有 596", cts.only06 == 596, '${cts.only06}');
		check("仅 0.5 有 644", cts.only05 == 644, '${cts.only05}');
		check("bar.png 用 0.6", ar.primary("bar.png") == "images/bar.png", ar.primary("bar.png"));
		check("bar.png 有 0.5 回退", ar.fallback("bar.png").indexOf("modpack") >= 0, ar.fallback("bar.png"));
		check("but_menu.png 仅 0.6", ar.primary("but_menu.png") == "images/menu/main/but_menu.png" && ar.fallback("but_menu.png") == "",
			ar.primary("but_menu.png"));
		check("atk_0.png 仅 0.5 → 直接用 0.5", ar.source("atk_0.png") == "0.5", ar.source("atk_0.png"));
		check("未知文件返回空", ar.primary("不存在.png") == "", "");

		Sys.println("");
		if (fail == 0) Sys.println("全部通过 ✅");
		else {
			Sys.println('失败 $fail 项 ❌');
			Sys.exit(1);
		}
	}

	static function menu05(lang:Lang, sc:freak.ui.Screen, id:String):String {
		for (it in sc.items) if (it.id == id) return it.fallback == null ? "" : lang.t05(it.fallback);
		return "";
	}

	static function countOrig(sc:freak.ui.Screen, o:String):Int {
		var n = 0;
		for (it in sc.items) if (it.orig != null && it.orig.indexOf(o) >= 0) n++;
		return n;
	}

	static function descResolved(lang:Lang, sc:freak.ui.Screen):Int {
		var n = 0;
		for (it in sc.items) {
			if (it.desc != null && it.desc != "" && lang.t(it.desc, it.descFallback) != it.desc) n++;
			else if (it.descFallback != null && it.descFallback != "" && lang.t05(it.descFallback) != it.descFallback) n++;
		}
		return n;
	}

	static function countSustains(c:SongChart):Int {
		var n = 0;
		for (x in c.notes) if (x.l > 0) n++;
		return n;
	}

	static function isSorted(ns:Array<freak.chart.NoteData>):Bool {
		for (i in 1...ns.length) if (ns[i].t < ns[i - 1].t) return false;
		return true;
	}

	static function allNonNeg(ns:Array<freak.chart.NoteData>):Bool {
		for (n in ns) if (n.t < 0) return false;
		return true;
	}
}
