package;

import debug.FPSCounter;
import flixel.FlxG;
import flixel.FlxGame;
import flixel.FlxState;
import openfl.display.Sprite;

import backend.ClientPrefs;
import backend.Controls;
import backend.CoolUtil;
import backend.Highscore;
import backend.Mods;
import backend.Song;
import states.PlayState;

#if LUA_ALLOWED
import llua.Lua;
#end

/**
 * 安卓入口：Psych Engine 1.0.4 底座 + 0.5 的 main-menu（一首 bpm150 的空谱）+ 内嵌 skin lua。
 *
 * 这一版把官方 Main 的初始化序列**逐条对齐**。之前漏掉的两条是会直接崩的：
 *   - Controls.instance = new Controls()   → PlayState.update 第一帧 controls.PAUSE 就空引用
 *   - Lua.set_callbacks_function(...)      → lua 回调没有出口，脚本一报错就挂
 * 另外每一步都 try/catch 并写到 Boot 层，真机闪退时屏幕上能看到卡在哪一步。
 */
class Main extends Sprite {
	public static var fpsVar:FPSCounter;
	public static var game:FlxGame;

	public function new() {
		super();

		Boot.attach();
		Boot.installCrashHandler();
		Boot.log('TH2L 0.5 / psych 1.0.4 底座');
		// 官方窗口是深色标题栏（exe 里导入了 DwmSetWindowAttribute），这里对齐
		step('backend.Native.setDarkMode', function() backend.Native.setDarkMode(true));

		var ok:Bool = true;
		#if VIDEOS_ALLOWED
		step('hxvlc.Handle.init', function() hxvlc.util.Handle.init());
		#end
		ok = step('Mods.loadTopMod', function() Mods.loadTopMod()) && ok;
		ok = step('FlxG.save.bind', function() FlxG.save.bind('funkin', CoolUtil.getSavePath())) && ok;
		ok = step('Highscore.load', function() Highscore.load()) && ok;

		#if LUA_ALLOWED
		ok = step('Lua.set_callbacks_function', function() {
			Lua.set_callbacks_function(cpp.Callable.fromStaticFunction(psychlua.CallbackHandler.call));
		}) && ok;
		#end

		ok = step('Controls.instance', function() Controls.instance = new Controls()) && ok;
		ok = step('ClientPrefs.loadDefaultKeys', function() ClientPrefs.loadDefaultKeys()) && ok;
		ok = step('ClientPrefs.loadPrefs', function() ClientPrefs.loadPrefs()) && ok;
		ok = step('Song.loadFromJson(main-menu)', function() {
			PlayState.SONG = Song.loadFromJson('main-menu', 'main-menu');
			PlayState.isStoryMode = false;
			PlayState.storyDifficulty = 1;
		}) && ok;
		ok = step('BootDiag.probe', function() BootDiag.probe()) && ok;

		if (!ok) {
			Boot.log('初始化已中断，游戏循环未启动');
			Boot.dump();
			return;
		}

		// 探测用：只在编译期引用 tea.SScript，运行期不执行（if(false)）
		if (false) { final _probe = new tea.SScript(""); _probe.destroy(); }

		var first:Class<FlxState> = BootDiag.ok ? MenuPlayState : BootDiag;
		ok = step('new FlxGame(' + (BootDiag.ok ? 'MenuPlayState' : 'BootDiag') + ')', function() {
			game = new FlxGame(1280, 720, first, 60, 60, true, false);
			addChild(game);
		}) && ok;

		ok = step('fpsVar', function() {
			fpsVar = new FPSCounter(10, 3, 0xFFFFFF);
			fpsVar.visible = false;
			addChild(fpsVar);
		}) && ok;

		if (!ok) {
			Boot.log('游戏循环启动失败');
			Boot.dump();
		}
	}

	static function step(name:String, fn:Void->Void):Bool {
		try {
			fn();
			Boot.log('[OK] ' + name);
			return true;
		} catch (e:Dynamic) {
			Boot.fail(name + ' 失败: ' + Std.string(e));
			return false;
		}
	}
}
