package;

import lime.system.System as LimeSystem;
import openfl.system.System as OpenFLSystem;

// 反编译骨架（L3 未完成）：方法集取自官方 FreakEngine.exe 的 StackFrame 表
//   Preloader.hx: boot@29 / start@32 / prepareFiles@59 / preloadLanguage@69 / onCrash@153 / reportCrash@157
// onCrash/reportCrash 已按官方证据实现（见 refs/对齐台账.md §37.3、refs/l3/Preloader.md）：
//   onCrash(352B)  = 取异常对象 → 直接转 reportCrash
//   reportCrash(7,248B) = 拼 "CRASH REPORT / ORIGIN / STACK TRACE / ERROR / SYSTEM INFO" 五段，
//                         写 ./crash/FreakEngine_<...>.txt，并弹 "Critical Error" 提示
// 其余 4 个方法（boot/start/prepareFiles/preloadLanguage）官方字节与调用链尚未解码，仍是空桩。
// 方法一律 static：官方帧表里没有 new 帧，写实例方法就得有构造函数，会引入官方没有的 new 帧。
// Memory 段的取值来源（openfl System.totalMemory）与官方未核对，见 refs/l3/待解字段.md。
// 本类职责与 app/Boot.installCrashHandler 重叠：按台账 §37.4，崩溃上报归 Preloader，Boot 那边改为委托。

@:keep
class Preloader
{
	public static function boot():Void {}

	public static function start():Void {}

	public static function prepareFiles():Void {}

	public static function preloadLanguage():Void {}

	/** 官方：入参取 +0x58 字段后直接交给 reportCrash（352 B，无其它逻辑） */
	public static function onCrash(err:Dynamic):Void
	{
		reportCrash(err);
	}

	/** 官方落盘路径 ./crash/FreakEngine_<...>.txt，五段固定标题 */
	public static function reportCrash(err:Dynamic):Void
	{
		#if sys
		var sb:StringBuf = new StringBuf();
		sb.add('CRASH REPORT - ' + Std.string(Date.now()) + '\n');
		sb.add('ORIGIN: ' + Std.string(err) + '\n');
		sb.add('\nSTACK TRACE:\n');
		var st:String = '';
		try
		{
			st = haxe.CallStack.toString(haxe.CallStack.exceptionStack(true));
		}
		catch (e:Dynamic) {}
		sb.add(st);
		sb.add('\nERROR:\n');
		sb.add(Std.string(err));
		sb.add('\n\nSYSTEM INFO:\n');
		sb.add('Version: ' + Std.string(LimeSystem.VERSION) + '\n');
		sb.add('Platform: ' + Sys.systemName() + '\n');
		sb.add('Memory: ' + Std.string(Std.int(OpenFLSystem.totalMemory / (1024 * 1024))) + ' MB\n');
		try
		{
			if (!sys.FileSystem.exists('./crash/'))
				sys.FileSystem.createDirectory('./crash/');
			var f:String = './crash/FreakEngine_' + Std.string(Date.now().getTime()) + '.txt';
			sys.io.File.saveContent(f, sb.toString());
		}
		catch (e:Dynamic) {}
		#end
	}
}
