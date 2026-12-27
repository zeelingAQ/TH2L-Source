package;

using StringTools;

#if LUA_ALLOWED
import llua.*;
import llua.Lua;
import llua.State;
import psychlua.FunkinLua;
import psychlua.LuaUtils;
#end

import flixel.text.FlxText;
import flixel.util.FlxColor;
import backend.CoolUtil;
import backend.Paths;

/**
 * FreakEngine 在 psych 1.0.4 之上额外注册的 lua 函数。
 *
 * 0.5 的 script_15.lua 里有一批 psych 原生没有的调用，最要命的是 onCreate 第 443 行
 * setTextBorderQuality('songpricers', 2.0)：缺了就 "attempt to call a nil value"，
 * 脚本在搭 UI 的途中直接中断，屏幕只剩底图。这里按原语义补上。
 *
 * 对照表（脚本调用点 → 实现）：
 *   setTextBorderQuality(tag, q)            443         FlxText.borderQuality
 *   setTextFormat(tag, {size,font,...},w,x,y) 2591      FlxText.setFormat
 *   strContains(s, sub)                     2648        子串判断
 *   gamepadRumble(a, b)                     1381/1863   安卓无震动接口，空实现
 *   exitGame()                              809/821     lime 退出
 *   openURL(url)                            1704        ko-fi 按钮
 */
class FreakLua {
	#if LUA_ALLOWED
	public static function register(funk:FunkinLua):Void {
		if (funk == null) return;
		var lua:State = funk.lua;
		if (lua == null) return;

		Lua_helper.add_callback(lua, 'setTextBorderQuality', function(tag:String, quality:Float) {
			var obj:FlxText = resolve(tag);
			if (obj != null) {
				obj.borderQuality = quality;
				return true;
			}
			FunkinLua.luaTrace('setTextBorderQuality: Object ' + tag + " doesn't exist!", false, false, FlxColor.RED);
			return false;
		});

		// setTextFormat(tag, {size=, font=, color=, borderSize=, borderColor=, borderQuality=, align=, bold=}, ?w, ?x, ?y)
		Lua_helper.add_callback(lua, 'setTextFormat', function(tag:String, ?data:Dynamic, ?w:Float = 0, ?x:Float = 0, ?y:Float = 0) {
			var obj:FlxText = resolve(tag);
			if (obj == null) {
				FunkinLua.luaTrace('setTextFormat: Object ' + tag + " doesn't exist!", false, false, FlxColor.RED);
				return false;
			}

			var font:String = 'vcr.ttf';
			var size:Int = 16;
			var color:Int = FlxColor.WHITE;
			var align:String = 'left';
			var borderSize:Float = 0;
			var borderColor:Int = FlxColor.BLACK;
			var borderQuality:Float = 1;

			if (data != null) {
				if (Reflect.hasField(data, 'font') && Reflect.field(data, 'font') != null)
					font = Std.string(Reflect.field(data, 'font'));
				if (Reflect.hasField(data, 'size') && Reflect.field(data, 'size') != null)
					size = Std.int(Reflect.field(data, 'size'));
				if (Reflect.hasField(data, 'color') && Reflect.field(data, 'color') != null)
					color = CoolUtil.colorFromString(Std.string(Reflect.field(data, 'color')));
				if (Reflect.hasField(data, 'align') && Reflect.field(data, 'align') != null)
					align = Std.string(Reflect.field(data, 'align'));
				if (Reflect.hasField(data, 'borderSize') && Reflect.field(data, 'borderSize') != null)
					borderSize = Reflect.field(data, 'borderSize');
				if (Reflect.hasField(data, 'borderColor') && Reflect.field(data, 'borderColor') != null)
					borderColor = CoolUtil.colorFromString(Std.string(Reflect.field(data, 'borderColor')));
				if (Reflect.hasField(data, 'borderQuality') && Reflect.field(data, 'borderQuality') != null)
					borderQuality = Reflect.field(data, 'borderQuality');
			}

			var alignment:FlxTextAlign = switch (align.toLowerCase().trim()) {
				case 'center': FlxTextAlign.CENTER;
				case 'right': FlxTextAlign.RIGHT;
				default: FlxTextAlign.LEFT;
			};
			var style:FlxTextBorderStyle = borderSize > 0 ? FlxTextBorderStyle.OUTLINE : FlxTextBorderStyle.NONE;

			obj.setFormat(Paths.font(font), size, color, alignment, style, borderColor);
			obj.borderSize = borderSize;
			obj.borderQuality = borderQuality;
			if (w != null && w > 0) obj.fieldWidth = w;
			obj.x = x;
			obj.y = y;
			return true;
		});

		Lua_helper.add_callback(lua, 'strContains', function(str:String, sub:String) {
			if (str == null || sub == null) return false;
			return str.toLowerCase().indexOf(sub.toLowerCase()) != -1;
		});

		Lua_helper.add_callback(lua, 'gamepadRumble', function(?left:Float = 0, ?right:Float = 0) {
			// 安卓这边没有接手柄震动后端，先按成功返回，避免脚本报 nil 调用
			return true;
		});

		Lua_helper.add_callback(lua, 'exitGame', function() {
			lime.system.System.exit(0);
			return true;
		});

		Lua_helper.add_callback(lua, 'openURL', function(url:String) {
			try {
				untyped lime.system.System.openURL(url);
				return true;
			} catch (e:Dynamic) {
				return false;
			}
		});
	}

	static function resolve(tag:String):FlxText {
		if (tag == null) return null;
		var split:Array<String> = tag.split('.');
		var obj:Dynamic = split.length > 1
			? LuaUtils.getVarInArray(LuaUtils.getPropertyLoop(split), split[split.length - 1])
			: LuaUtils.getObjectDirectly(split[0]);
		if (obj != null && Std.isOfType(obj, FlxText)) return cast obj;
		return null;
	}
	#end
}
