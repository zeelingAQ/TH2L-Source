package;

import openfl.Lib;
import openfl.events.UncaughtErrorEvent;
import openfl.text.TextField;
import openfl.text.TextFormat;

/**
 * 真机诊断层。
 *
 * 为什么不用 psych 自带的 CRASH_HANDLER：它是 desktop release 才开的，而且最后会
 * Sys.exit(1) 直接退掉，安卓上正好表现为「黑一下就闪退」，什么都看不到。
 *
 * 这一层是挂在 stage 最上面的 openfl TextField，不依赖 flixel 状态机：
 * 哪怕 PlayState 里抛异常把 flixel 打废，这层还在，屏幕上能读到最后一步和堆栈。
 * 正常跑起来（60 帧无错）后由 MenuPlayState 自己 detach()，不影响观感。
 */
class Boot {
	public static var lines:Array<String> = [];
	public static var lastError:String = null;
	public static var hardFail:Bool = false;

	static var field:TextField = null;

	public static function attach():Void {
		if (field != null) return;
		try {
			field = new TextField();
			field.width = (Lib.current.stage != null) ? Lib.current.stage.stageWidth : 1280;
			field.height = (Lib.current.stage != null) ? Lib.current.stage.stageHeight : 720;
			field.multiline = true;
			field.wordWrap = true;
			field.background = true;
			field.backgroundColor = 0xE6101018;
			field.textColor = 0xFFFFFFFF;
			field.selectable = false;
			field.mouseEnabled = false;
			field.defaultTextFormat = new TextFormat(null, 12, 0xFFFFFFFF);
			Lib.current.addChild(field);
		} catch (e:Dynamic) {}
	}

	public static function log(s:String):Void {
		lines.push(s);
		while (lines.length > 26) lines.shift();
		render();
	}

	public static function fail(s:String):Void {
		lastError = s;
		hardFail = true;
		log('!! ' + s);
		dump();
	}

	static function render():Void {
		if (field == null) return;
		try {
			field.text = lines.join('\n');
		} catch (e:Dynamic) {}
	}

	/** 落到应用私有目录，方便 adb / 文件管理器取（有 adb 时是 ./boot.log 同级） */
	public static function dump():Void {
		#if sys
		try {
			var dir:String = lime.system.System.applicationStorageDirectory;
			sys.io.File.saveContent(dir + 'boot.log', lines.join('\n') + '\n');
		} catch (e:Dynamic) {}
		#end
	}

	public static function detach():Void {
		if (field == null) return;
		try {
			Lib.current.removeChild(field);
		} catch (e:Dynamic) {}
		field = null;
	}

	public static function installCrashHandler():Void {
		try {
			Lib.current.loaderInfo.uncaughtErrorEvents.addEventListener(UncaughtErrorEvent.UNCAUGHT_ERROR, onCrash);
		} catch (e:Dynamic) {}
	}

	static function onCrash(e:UncaughtErrorEvent):Void {
		var st:String = '';
		try {
			st = haxe.CallStack.toString(haxe.CallStack.exceptionStack(true));
		} catch (x:Dynamic) {}

		// 崩溃上报归 Preloader（官方 Preloader.onCrash → reportCrash，写 ./crash/FreakEngine_*.txt）；
		// 这里保留屏上 fail() 只是真机诊断手段，不代替官方报告。见 refs/对齐台账.md §37.4
		try {
			new Preloader().reportCrash(e.error);
		} catch (x:Dynamic) {}

		fail('未捕获异常: ' + Std.string(e.error) + '\n' + st);
	}
}
