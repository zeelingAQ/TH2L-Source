package;

import states.PlayState;

#if LUA_ALLOWED
import psychlua.FunkinLua;
#end

import flixel.FlxG;
import flixel.text.FlxText;
import flixel.util.FlxColor;

/**
 * PlayState + 内嵌的 0.5 主菜单脚本（script_15.lua）。
 *
 * 为什么不用「把 .lua 放进 data/main-menu/ 让 psych 自己扫」：
 * psych 那段扫描在 #if (LUA_ALLOWED || HSCRIPT_ALLOWED) 里，且依赖 Mods.directoriesWithFile 读真实文件；
 * Android 上 cwd 被挪到外部存储、现代 psych 也关掉了 MODS_ALLOWED，包内 lua 扫不到。
 * 所以脚本走 EmbeddedLua 字符串，FunkinLua 检测到不是文件路径就会 LuaL.dostring 直接执行。
 *
 * 顺序照 psych 自己的节奏手动触发：onCreate → onCreatePost → onSongStart（0.5 的脚本只在
 * onSongStart 里 playMusic('ost/main')，UI 全在 onCreate / onCreatePost 里搭）。
 *
 * 每一步都往 Boot 诊断层写一行，真机闪退时屏幕上能停在具体哪一步。
 */
class MenuPlayState extends PlayState {
	public static var menuLua:FunkinLua = null;
	public static var lastError:String = null;

	var ticks:Int = 0;

	/** 主菜单脚本正文：Android 内嵌常量，PC 读 lua/scripts/script_15.lua 松散文件。 */
	static function menuScript():String {
		#if android
		return EmbeddedLua.MENU_SCRIPT;
		#else
		if (sys.FileSystem.exists('lua/scripts/script_15.lua'))
			return sys.io.File.getContent('lua/scripts/script_15.lua');
		return '';
		#end
	}

	override public function create():Void {
		Boot.log('MenuPlayState.create 开始');
		super.create();
		Boot.log('PlayState.create 完成（角色/舞台/血条已就绪）');

		#if LUA_ALLOWED
		if (lastError == null) {
			try {
				var menuText:String = menuScript();
				Boot.log('执行主菜单 lua（' + Std.string(menuText.length) + ' 字符）');
				menuLua = new FunkinLua(menuText);
				FreakLua.register(menuLua);
				Boot.log('FreakEngine 扩展函数已注册');
				Boot.log('lua onCreate');
				menuLua.call('onCreate', []);
				Boot.log('lua onCreatePost');
				menuLua.call('onCreatePost', []);
				Boot.log('lua onSongStart');
				menuLua.call('onSongStart', []);
				Boot.log('lua 三段调用完成');
			} catch (e:Dynamic) {
				lastError = 'Lua 执行异常: ' + Std.string(e);
				Boot.fail(lastError);
			}
		}
		#end

		if (lastError != null && Boot.lastError == null) showError(lastError);
	}

	override public function update(elapsed:Float):Void {
		if (ticks == 0) Boot.log('第 1 帧');
		else if (ticks == 30) Boot.log('第 30 帧（0.5s）');
		else if (ticks == 60 && Boot.lastError == null) {
			Boot.log('启动正常，撤掉诊断层');
			Boot.dump();
			Boot.detach();
		}
		ticks++;
		super.update(elapsed);
	}

	function showError(msg:String):Void {
		var t:FlxText = new FlxText(16, 16, FlxG.width - 32, msg, 13);
		t.setFormat(null, 13, FlxColor.RED);
		t.cameras = [camOther];
		add(t);
	}
}
