package;

#if LUA_ALLOWED
import psychlua.FunkinLua;
import gameplay.PlayState;
#end

/**
 * 把官方 0.5 exe 里内嵌的 58 段歌曲侧 Lua 按歌曲名分派到 psych 的 PlayState。
 *
 * 为什么不能无脑全跑：这 58 段里只有 11 段自带 `songName == 'X'` 守卫，
 * 其余（商店、竞技场、对话、名单页）是官方引擎按场景挑着跑的，
 * 全跑会互相抢 UI。这里只认「脚本自己声明了这首歌」，其余一律不动。
 *
 * 分派进去的脚本由 FunkinLua 构造时自动塞进 PlayState.luaArray，
 * 之后的 onSongStart / onBeatHit / onUpdatePost 等钩子由 psych 自己回调。
 */
class SongLua {
	#if LUA_ALLOWED
	public static var attached(default, null):Array<String> = [];

	public static function attach(ps:PlayState):Void {
		if (ps == null || PlayState.SONG == null) return;
		var song:String = PlayState.SONG.song;
		if (song == null || song == '') return;

		for (name in scriptNames()) {
			var text:String = scriptText(name);
			if (text == null || text.length < 64) continue;
			if (!declaresSong(text, song)) continue;
			try {
				var lua:FunkinLua = new FunkinLua(text);
				FreakLua.register(lua);
				lua.call('onCreate', []);
				lua.call('onCreatePost', []);
				attached.push(name);
				Boot.log('SongLua 挂上 ' + name + '（' + song + '）');
			} catch (e:Dynamic) {
				Boot.log('SongLua ' + name + ' 失败: ' + Std.string(e));
			}
		}
	}

	/**
	 * 脚本正文来源：Android 走内嵌常量（APK 里没有松散文件可读）；
	 * PC 走 exe 旁的 lua/scripts/<name>.lua 松散文件——官方 0.5 PC 的 .rdata 里
	 * 没有任何 Lua 脚本正文（实测 lua 风格串只有 34 条 1.2KB），说明官方不是把脚本
	 * 编成字符串常量。我们原来两个常量类合计 1.31MB 全落在 .rdata，是 .rdata 比官方
	 * 大 854KB 的唯一来源，所以 PC 版必须改成读文件。
	 */
	/** PC 上没有 SONG_NAMES 常量（已收进 #if android），直接扫 lua/scripts 目录。 */
	static function scriptNames():Array<String> {
		#if android
		return EmbeddedLuaAll.SONG_NAMES;
		#else
		var out:Array<String> = [];
		var dir:String = 'lua/scripts';
		if (sys.FileSystem.exists(dir)) {
			var files:Array<String> = sys.FileSystem.readDirectory(dir);
			files.sort(Reflect.compare);
			for (f in files) {
				if (f.length < 5 || f.substr(f.length - 4) != '.lua') continue;
				var base:String = f.substr(0, f.length - 4);
				// script_15 是主菜单脚本、script_01 是 GLSL，不走歌曲分派
				if (base == 'script_15' || base == 'script_01') continue;
				out.push(base);
			}
		}
		return out;
		#end
	}

	static function scriptText(name:String):String {
		#if android
		return EmbeddedLuaAll.SONG_SCRIPTS.get(name);
		#else
		var rel:String = 'lua/scripts/' + name + '.lua';
		if (!sys.FileSystem.exists(rel)) return null;
		try return sys.io.File.getContent(rel) catch (e:Dynamic) return null;
		#end
	}

	static function declaresSong(text:String, song:String):Bool {
		if (text.indexOf("songName == '" + song + "'") >= 0) return true;
		if (text.indexOf('songName == "' + song + '"') >= 0) return true;
		if (text.indexOf("'" + song + "' == songName") >= 0) return true;
		return false;
	}
	#end
}
