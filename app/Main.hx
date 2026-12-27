package;

import debug.FPSCounter;
import flixel.FlxGame;
import flixel.FlxState;
import openfl.display.Sprite;

import backend.ClientPrefs;
import backend.CoolUtil;
import backend.Highscore;
import backend.Mods;
import backend.Song;
import states.PlayState;

#if android
import android.content.Context;
#end
#if sys
import haxe.io.Path;
#end

/**
 * 安卓入口：直接以 Psych Engine 1.0.4 为底座，把 0.5 的 main-menu 当成一首歌启动。
 *
 * 0.5 的结构已由真包证实：assets/modpack/data/main-menu/main-menu.json 是一张 bpm150 的
 * 空谱面（player1/player2 都是 gf），引擎起 PlayState 之后由 Lua 皮肤脚本把整屏 UI 搭出来。
 *
 * Android 上 psych 官方把 MODS_ALLOWED / LUA_ALLOWED 关掉，且 Sys.setCwd 指向外部存储，
 * 所以这里不走 mods 目录：资源按 psych 的 shared 约定打进 APK（assets/shared/**），
 * 主菜单脚本以字符串形式内嵌（EmbeddedLua），由 MenuPlayState 交给 FunkinLua 执行。
 *
 * fpsVar / game 两个静态字段是 psych backend 的硬引用（ClientPrefs.hx:180），必须保留。
 */
class Main extends Sprite {
	public static var fpsVar:FPSCounter;
	public static var game:FlxGame;

	public function new() {
		super();

		#if android
		Sys.setCwd(Path.addTrailingSlash(Context.getExternalFilesDir()));
		#end

		// psych 的常规启动前初始化
		Mods.loadTopMod();
		FlxG.save.bind('funkin', CoolUtil.getSavePath());
		Highscore.load();
		ClientPrefs.loadPrefs();

		// 0.5 的主菜单 = 名为 main-menu 的歌
		PlayState.SONG = Song.loadFromJson('main-menu', 'main-menu');
		PlayState.isStoryMode = false;
		PlayState.storyDifficulty = 1;

		BootDiag.probe();
		var first:Class<FlxState> = BootDiag.ok ? MenuPlayState : BootDiag;
		game = new FlxGame(1280, 720, first, 60, 60, true, false);
		addChild(game);

		fpsVar = new FPSCounter(10, 3, 0xFFFFFF);
		fpsVar.visible = false;
		addChild(fpsVar);
	}
}
