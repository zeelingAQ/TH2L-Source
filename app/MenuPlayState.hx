package;

import states.PlayState;

#if LUA_ALLOWED
import psychlua.FunkinLua;
#end

import flixel.FlxG;
import flixel.text.FlxText;
import flixel.util.FlxColor;

/**
 * PlayState + 内嵌的 0.5 主菜单脚本。
 *
 * 为什么不用「把 .lua 放进 data/main-menu/ 让 psych 自己扫」：
 * psych 那段扫描在 #if (LUA_ALLOWED || HSCRIPT_ALLOWED) 里，且依赖 Mods.directoriesWithFile 读真实文件；
 * Android 上 cwd 被挪到外部存储、现代 psych 也关掉了 MODS_ALLOWED，包内 lua 扫不到。
 * 所以脚本走 EmbeddedLua 字符串，FunkinLua 检测到不是文件路径就会 LuaL.dostring 直接执行。
 *
 * 顺序照 psych 自己的节奏手动触发：onCreate → onCreatePost → onSongStart（0.5 的脚本只在
 * onSongStart 里 playMusic('ost/main')，UI 全在 onCreate / onCreatePost 里搭）。
 */
class MenuPlayState extends PlayState {
	public static var menuLua:FunkinLua = null;
	public static var lastError:String = null;

	override public function create():Void {
		super.create();

		#if LUA_ALLOWED
		if (lastError == null) {
			try {
				menuLua = new FunkinLua(EmbeddedLua.MENU_SCRIPT);
				menuLua.call('onCreate', []);
				menuLua.call('onCreatePost', []);
				menuLua.call('onSongStart', []);
			} catch (e:Dynamic) {
				lastError = 'Lua 执行异常: ' + Std.string(e);
			}
		}
		#end

		if (lastError != null) showError(lastError);
	}

	function showError(msg:String):Void {
		var t:FlxText = new FlxText(16, 16, FlxG.width - 32, msg, 13);
		t.setFormat(null, 13, FlxColor.RED, LEFT);
		t.cameras = [camOther];
		add(t);
	}
}
