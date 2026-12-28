package;

#if LUA_ALLOWED
import psychlua.FunkinLua;
import states.PlayState;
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

		for (name in EmbeddedLuaAll.SONG_NAMES) {
			var text:String = EmbeddedLuaAll.SONG_SCRIPTS.get(name);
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

	static function declaresSong(text:String, song:String):Bool {
		if (text.indexOf("songName == '" + song + "'") >= 0) return true;
		if (text.indexOf('songName == "' + song + '"') >= 0) return true;
		if (text.indexOf("'" + song + "' == songName") >= 0) return true;
		return false;
	}
	#end
}
