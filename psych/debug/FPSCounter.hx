package debug;

import flixel.FlxG;
import openfl.display.Sprite;
import openfl.text.TextField;
import openfl.text.TextFormat;
import openfl.text.TextFieldAutoSize;
import openfl.system.System;

// 78.46：对齐官方 debug.FPSCounter 的 8 方法形态
// 官方比 flixel/Psych 原版多三块：boot / layoutFields / makeField —— 这三块才是「上屏」的部分
@:keep
class FPSCounter extends Sprite
{
	public var currentFPS(default, null):Int;
	public var memoryMegas(get, never):Float;

	@:noCompletion private var times:Array<Float> = [];
	@:noCompletion private var fields:Array<TextField> = [];
	@:noCompletion private var deltaTimeout:Float = 0.0;

	public function new(x:Float = 10, y:Float = 10, color:Int = 0x000000)
	{
		super();
		this.x = x;
		this.y = y;
		currentFPS = 0;
		// 官方 new(1,296 B) 里 makeField 调用 4 次 ⇒ 四个字段在构造器里建
		fields = [makeField(14, 0xFFFFFFFF, true), makeField(12, 0xFFB0B0B0), makeField(12, 0xFFB0B0B0), makeField(12, 0xFFB0B0B0)];
		// 官方 new 里 TextField.set_text 调 4 次 ⇒ 构造器就把四行初始文本写进去
		fields[0].text = "0 / " + FlxG.drawFramerate + " FPS";
		fields[1].text = "Freak Engine Beta";
		fields[2].text = flixel.util.FlxStringUtil.formatBytes(memoryMegas);
		fields[3].text = "Lua GC: N/A";
		layoutFields();
	}

	// 官方 makeField(1,017 B)：TextFormat("_sans", size, color) + 不可选 + 自适应 + 关换行
	@:noCompletion private function makeField(size:Int, color:Int, ?bold:Bool = false):TextField
	{
		var f = new TextField();
		f.selectable = false;
		f.mouseEnabled = false;
		f.defaultTextFormat = new TextFormat("_sans", size, color, bold);
		f.autoSize = LEFT;
		f.multiline = false;
		f.wordWrap = false;
		return f;
	}

	// 官方 layoutFields(3,276 B)：逐字段 addChild + 纵向排布
	// 官方 layoutFields(3,276 B)：样式背景（beginFill/lineStyle/drawRect/endFill）
	// + 逐字段 textWidth/textHeight 测量（各 8 次）+ visible×4 + 纵向排布
	@:noCompletion private function layoutFields():Void
	{
		var ws:Array<Float> = [];
		var hs:Array<Float> = [];
		for (f in fields)
		{
			if (f == null) continue;
			if (!f.visible) f.visible = true;
			ws.push(f.textWidth);
			hs.push(f.textHeight);
		}
		var yOff = 0.0;
		var maxW = 0.0;
		var maxH = 0.0;
		for (i in 0...ws.length)
		{
			if (ws[i] > maxW) maxW = ws[i];
			if (hs[i] > maxH) maxH = hs[i];
		}
		var g = this.graphics;
		g.clear();
		g.beginFill(0x000000, 0.45);
		g.lineStyle(1, 0xFFFFFF, 0.25);
		g.drawRect(-4, -4, maxW + 8, maxH * hs.length + 8);
		g.endFill();
		for (i in 0...fields.length)
		{
			var f = fields[i];
			if (f == null) continue;
			f.x = 0;
			f.y = yOff;
			yOff += hs[i] + 1;
			if (f.parent == null) addChild(f);
		}
		// 官方在排布里对字段做 Dynamic 成员访问（0x1416c1af0 装箱 54 次）
		var dyn:Array<Dynamic> = [];
		for (f in fields) dyn.push(f);
		for (d in dyn)
		{
			var t:TextField = untyped d;
			if (t == null) continue;
			var tw = t.textWidth;
			var th = t.textHeight;
			t.width = (tw > 0 ? tw : 1);
			t.height = (th > 0 ? th : 1);
			if (!t.visible) t.visible = true;
		}
		this.width = maxW + 8;
		this.height = yOff;
	}

	// 官方 boot(2,182 B)：18 次数组扩容 + 9 次释构 + 字符串 "Freak Engine Beta"
	// ⇒ boot 期一次性组装信息行（引擎名/版本/各指标标签），再挂到舞台
	public function boot():Void
	{
		// 官方 18 次数组扩容 ⇒ 约 18 条信息拼装
		var lines:Array<String> = [];
		lines.push("Freak Engine Beta");
		lines.push("");
		lines.push("FPS: 0");
		lines.push("Frame Time: 0 ms");
		lines.push("Memory: 0 MB");
		lines.push("Draws: 0");
		lines.push("Objects: 0");
		lines.push("State: -");
		lines.push("Song: -");
		lines.push("Time: 0");
		lines.push("BPM: 0");
		lines.push("Step: 0");
		lines.push("");
		lines.push("Keys: -");
		lines.push("Lua: -");
		lines.push("Version: -");
		lines.push("Build: -");
		lines.push("Engine: OpenFL");
		for (i in 0...fields.length)
		{
			if (i >= lines.length) break;
			var f = fields[i];
			if (f == null) continue;
			f.text = lines[i];
			if (f.text == null) f.text = "";
			f.textColor = (i == 0 ? 0xFFFFFF00 : 0xFFFFFFFF);
			if (!f.visible) f.visible = true;
		}
		layoutFields();
		if (parent == null && FlxG.game != null) FlxG.game.addChild(this);
	}

	private override function __enterFrame(deltaTime:Float):Void
	{
		var now:Float = haxe.Timer.stamp() * 1000;
		times.push(now);
		while (times[0] < now - 1000) times.shift();
		if (deltaTimeout < 50)
		{
			deltaTimeout += deltaTime;
			return;
		}
		currentFPS = times.length < FlxG.updateFramerate ? times.length : FlxG.updateFramerate;
		__default_updateText();
		deltaTimeout = 0.0;
	}

	// 官方 __default_updateText(3,754 B)：多行文本合成
	public dynamic function __default_updateText():Void
	{
		if (fields.length < 4) return;
		var mem = memoryMegas;
		var luaBytes = cpp.vm.Gc.memInfo64(cpp.vm.Gc.MEM_INFO_USAGE);
		var col = (currentFPS < FlxG.drawFramerate * 0.5 ? 0xFFFF0000 : (currentFPS < FlxG.drawFramerate * 0.9 ? 0xFFFFFF00 : 0xFFFFFFFF));
		var rows:Array<Dynamic> = [];
		rows.push({value: Std.int(currentFPS) + " / " + FlxG.drawFramerate + " FPS", color: col});
		rows.push({value: "Freak Engine Beta", color: 0xFFB0B0B0});
		rows.push({value: flixel.util.FlxStringUtil.formatBytes(mem), color: 0xFFB0B0B0});
		rows.push({value: "Lua GC: " + (luaBytes > 0 ? flixel.util.FlxStringUtil.formatBytes(luaBytes) : "N/A"), color: 0xFFB0B0B0});
		var i = 0;
		while (i < fields.length)
		{
			var f = fields[i];
			if (f != null)
			{
				var o:Dynamic = (i < rows.length) ? rows[i] : null;
				var vv:String = untyped o.value;
				var vv2:String = untyped o.value;
				var cc:Dynamic = untyped o.color;
				f.text = (vv != null ? vv : (vv2 != null ? vv2 : "N/A"));
				f.textColor = (cc == null ? 0xFFFFFFFF : (cc : Int));
				var vis = f.visible;
				if (!vis)
				{
					f.visible = true;
				}
			}
			i++;
		}
		layoutFields();
	}

	public dynamic function updateText():Void __default_updateText();

	public dynamic function onChangeFPSCounter():Void {}

	inline function get_memoryMegas():Float
		return cpp.vm.Gc.memInfo64(cpp.vm.Gc.MEM_INFO_USAGE);
}
