package;

/**
 * 结构接线聚合入口。
 *
 * 为什么需要这个文件：Haxe 只编译「从入口可达」的模块，单纯把骨架 .hx 放进 source path
 * 是不会被编译的（连 @:keep 也救不了，因为模块根本没被 parse）。实测：wire57 第一版只落文件
 * + @:keep，产物各节大小与接线前逐字节相同，说明 55 个类一个都没进去。
 * 这里用一个真实的类值数组把 55 个类变成「可达」，再由 Main 调 Wire57.touch() 保证它不被 DCE。
 *
 * 注意：这是**结构接线**，不是反编译。方法体仍是 return null 的空桩，行为对齐属 L3。
 */
@:keep
class Wire57 {
	public static var classes:Array<Class<Dynamic>> = [
		backend.assets.AssetCache,
		backend.assets.AssetMemory,
		backend.assets.AtlasLoader,
		backend.assets.ImageLoader,
		backend.assets.SoundLoader,
		backend.Camera,
		backend.fades.ZenlessFadeTransition,
		backend.mobile.FlxButton,
		backend.mobile.HitBox,
		backend.mobile._LaneID.LaneID_Impl_,
		backend.mobile.ProxyButton,
		backend.mobile.TouchInput,
		backend.mobile.TouchUtil,
		backend.paths.Assets,
		backend.paths.Resolver,
		chart.EventHandler,
		chart.NoteHandler,
		debug.FreakSoundTray,
		editor.ChartEditorAPI,
		editor.ChartEditorState,
		editor.ChartIO,
		editor.ChartSession,
		editor.controllers.AudioController,
		editor.controllers.ClipboardController,
		editor.controllers.HistoryController,
		editor.controllers.InputController,
		editor.controllers.SelectionController,
		editor.grid.ConductorGridTiming,
		editor.grid.EditorGrid,
		editor.grid.GridNoteObject,
		editor.grid.WaveformSprite,
		editor.timing.TimingMap,
		events.EventScriptRegistry,
		gameplay.PlayState,
		gameplay.PlayStateBase,
		gameplay.tools.Actions,
		gameplay.tools.Countdown,
		gameplay.tools.CutsceneManager,
		gameplay.tools.ScriptLoader,
		gameplay.tools.Utils,
		logs.CommandPost,
		macro.Macro,
		psychlua.MobileLuaFunctions,
		states.editors.EditorHistory,
		states.editors.EventEditorEventHandler,
		states.editors.EventEditorState,
		states.loading.LoadingState,
		states.loading.LoadingUtils,
		states.loading.MultiCallback,
		states.MenuButton,
		states.ModItem,
		states.OutdatedState,
		states.PreloadCache,
		states.ZLoaderState,
		th2l.lua.Th2lFunctions,
	];

	public static function touch():Int {
		return classes.length;
	}
}
