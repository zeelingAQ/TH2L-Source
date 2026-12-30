package;

import flixel.FlxState;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import openfl.utils.Assets;
import gameplay.PlayState;

/**
 * 启动自检：决定进 0.5 主菜单，还是进这个诊断页把缺什么直接写在屏幕上。
 * 真机上没法看 logcat 时，这一屏就是唯一的证据。
 */
class BootDiag extends FlxState {
	public static var ok:Bool = false;
	public static var report:Array<String> = [];

	static function line(name:String, passed:Bool, extra:String = ''):Void {
		report.push((passed ? '[OK]   ' : '[FAIL] ') + name + (extra.length > 0 ? '  ' + extra : ''));
	}

	public static function probe():Void {
		report = [];
		var allOk:Bool = true;

		var chart:Bool = PlayState.SONG != null;
		line('谱面 assets/shared/data/main-menu/main-menu.json', chart,
			chart ? ('bpm=' + PlayState.SONG.bpm + ' sections=' + PlayState.SONG.notes.length) : 'Song.loadFromJson 返回 null');
		if (!chart) allOk = false;

		var checks:Array<Array<String>> = [
			['界面底图 game_interface/main/bg', 'assets/shared/images/game_interface/main/bg.png'],
			['按钮 butl', 'assets/shared/images/game_interface/main/butl.png'],
			['按钮 sshop', 'assets/shared/images/game_interface/main/sshop.png'],
			['月 moon', 'assets/shared/images/game_interface/main/moon.png'],
			['主菜单曲 ost/main', 'assets/shared/music/ost/main.ogg'],
			['字体 vcr', 'assets/shared/fonts/vcr.ttf']
		];
		for (c in checks) {
			var e:Bool = Assets.exists(c[1]);
			line(c[0], e);
			if (!e) allOk = false;
		}

		#if android
		var scriptLen:Int = EmbeddedLua.MENU_SCRIPT.length;
		#else
		var scriptLen:Int = 0;
		if (sys.FileSystem.exists('lua/scripts/script_15.lua'))
			scriptLen = sys.io.File.getContent('lua/scripts/script_15.lua').length;
		#end
		line('内嵌主菜单脚本', scriptLen > 10000, scriptLen + ' 字符');
		if (scriptLen <= 10000) allOk = false;

		ok = allOk;
		report.push('');
		report.push('屏幕 ' + FlxG.width + 'x' + FlxG.height + ' / psych 1.0.4 底座');
	}

	override public function create():Void {
		super.create();
		FlxG.cameras.bgColor = 0xFF101018;
		var t:FlxText = new FlxText(24, 24, FlxG.width - 48, report.join('\n'), 14);
		t.setFormat(null, 14, FlxColor.WHITE);
		add(t);
	}
}
