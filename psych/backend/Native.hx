package backend;

import lime.app.Application;
import lime.system.Display;
import lime.system.System;

import flixel.util.FlxColor;

#if (cpp && windows)
@:buildXml('
<target id="haxe">
	<lib name="dwmapi.lib" if="windows"/>
</target>
')
@:cppFileCode('
#include <windows.h>
#include <dwmapi.h>

#define attributeDarkMode 20
#define attributeDarkModeFallback 19
')
#end
class Native
{
	public static function __init__():Void
	{
	}

	// 官方 exe 导入了 dwmapi.dll 的 DwmSetWindowAttribute（字符串里还有 Window.setDarkMode），
	// 我们虽然 buildXml 挂了 dwmapi.lib，但 Native 这个类从没被引用过，整块被 DCE 掉，
	// 所以导入表里一直没有 dwmapi。这里把 setDarkMode 真正实现出来并在 Main 里调用。
	// 官方 exe 只导入 USER32 的 GetActiveWindow + MessageBoxA 与 dwmapi 的 DwmSetWindowAttribute，
	// 没有 EnumWindows/GetDC/FillRect/GetStockObject —— 说明官方用的是 GetActiveWindow() 这个简化写法。
	public static function setDarkMode(enabled:Bool = true):Void
	{
		#if (cpp && windows)
		untyped __cpp__('
			HWND hwnd = GetActiveWindow();
			if (hwnd != (HWND)0) {
				BOOL v = {0} ? TRUE : FALSE;
				if (FAILED(DwmSetWindowAttribute(hwnd, attributeDarkMode, &v, sizeof(v))))
					DwmSetWindowAttribute(hwnd, attributeDarkModeFallback, &v, sizeof(v));
			}
		', enabled);
		#end
	}

	private static var fixedScaling:Bool = false;
	public static function fixScaling():Void
	{
		if (fixedScaling) return;
		fixedScaling = true;

		#if (cpp && windows)
		final display:Null<Display> = System.getDisplay(0);
		if (display != null)
		{
			final dpiScale:Float = display.dpi / 96;
			@:privateAccess Application.current.window.width = Std.int(Main.game.width * dpiScale);
			@:privateAccess Application.current.window.height = Std.int(Main.game.height * dpiScale);

			Application.current.window.x = Std.int((Application.current.window.display.bounds.width - Application.current.window.width) / 2);
			Application.current.window.y = Std.int((Application.current.window.display.bounds.height - Application.current.window.height) / 2);
		}

		// 官方没有 GetDC/FillRect/GetStockObject，这里不再涂黑客户区
		#end
	}
}