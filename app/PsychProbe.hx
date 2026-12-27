package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;

/**
 * 底座探针：只做一件事——证明 Psych Engine 1.0.4 的源码 + Lua(LuaJIT/C) 能在
 * CI 的 NDK 下编进安卓包、并在真机上真的跑起 Lua VM。
 *
 * 判定标准：屏幕上出现 "lua: 42" 即底座打通；出现 "lua: FAIL" 后面跟原因则说明链不上。
 */
class PsychProbe extends FlxState {
	override public function create():Void {
		super.create();

		var lines:Array<String> = [];
		lines.push("Psych Engine 1.0.4 base");
		lines.push('flixel ' + FlxG.VERSION);
		lines.push('screen ' + FlxG.width + "x" + FlxG.height);

		#if LUA_ALLOWED
		lines.push("LUA_ALLOWED = on");
		try {
			var L = llua.LuaL.newstate();
			llua.LuaL.openlibs(L);
			var r = llua.LuaL.dostring(L, "return 6*7");
			var v = llua.Lua.tointeger(L, -1);
			llua.Lua.pop(L, 1);
			lines.push("lua: " + (r == 0 ? Std.string(v) : "dostring err " + r));
		} catch (e:Dynamic) {
			lines.push("lua: FAIL " + Std.string(e));
		}
		#else
		lines.push("LUA_ALLOWED = OFF");
		#end

		// 顺带把 psych 的核心类拉进编译图，证明 backend 那一层也能过编译
		lines.push("conductor bpm = " + backend.Conductor.bpm);
		lines.push("paths class = " + (backend.Paths != null));

		var t = new FlxText(24, 24, FlxG.width - 48, lines.join("\n"), 20);
		t.color = FlxColor.WHITE;
		t.setBorderStyle(OUTLINE, 0xFF000000, 2, 1);
		add(t);

		trace(lines.join(" | "));
	}
}
