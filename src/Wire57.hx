package;

/**
 * 结构接线聚合入口（55 个官方独有类的骨架）。
 *
 * 为什么需要这个文件：Haxe 只编译「从入口可达」的模块，单纯把骨架 .hx 放进 source path
 * 不会被编译（模块根本没被 parse，@:keep 无从生效）。实测第一版各节大小与接线前逐字节相同。
 * 这里用类值数组 + Main 里调 touch() 让 55 个类真正可达。
 *
 * 注意：这是**结构接线**，不是反编译；方法体是空桩，行为对齐属 L3。
 */
@:keep
class Wire57 {
import backend.assets.AssetCache;
import backend.assets.AssetMemory;
import backend.assets.AtlasLoader;
import backend.assets.ImageLoader;
import backend.assets.SoundLoader;
import backend.Camera;
import backend.fades.ZenlessFadeTransition;
import backend.mobile.FlxButton;
import backend.mobile.HitBox;
import backend.mobile._LaneID.LaneID_Impl_;
import backend.mobile.ProxyButton;
import backend.mobile.TouchInput;
import backend.mobile.TouchUtil;
import backend.paths.Assets;
import backend.paths.Resolver;
import chart.EventHandler;
import chart.NoteHandler;
import debug.FreakSoundTray;
import editor.ChartEditorAPI;
import editor.ChartEditorState;
import editor.ChartIO;
import editor.ChartSession;
import editor.controllers.AudioController;
import editor.controllers.ClipboardController;
import editor.controllers.HistoryController;
import editor.controllers.InputController;
import editor.controllers.SelectionController;
import editor.grid.ConductorGridTiming;
import editor.grid.EditorGrid;
import editor.grid.GridNoteObject;
import editor.grid.WaveformSprite;
import editor.timing.TimingMap;
import events.EventScriptRegistry;
import gameplay.PlayState;
import gameplay.PlayStateBase;
import gameplay.tools.Actions;
import gameplay.tools.Countdown;
import gameplay.tools.CutsceneManager;
import gameplay.tools.ScriptLoader;
import gameplay.tools.Utils;
import logs.CommandPost;
import macro.Macro;
import psychlua.MobileLuaFunctions;
import states.editors.EditorHistory;
import states.editors.EventEditorEventHandler;
import states.editors.EventEditorState;
import states.loading.LoadingState;
import states.loading.LoadingUtils;
import states.loading.MultiCallback;
import states.MenuButton;
import states.ModItem;
import states.OutdatedState;
import states.PreloadCache;
import states.ZLoaderState;
import th2l.lua.Th2lFunctions;

	public static var classes:Array<Class<Dynamic>> = [
		AssetCache,
		AssetMemory,
		AtlasLoader,
		ImageLoader,
		SoundLoader,
		Camera,
		ZenlessFadeTransition,
		FlxButton,
		HitBox,
		LaneID_Impl_,
		ProxyButton,
		TouchInput,
		TouchUtil,
		Assets,
		Resolver,
		EventHandler,
		NoteHandler,
		FreakSoundTray,
		ChartEditorAPI,
		ChartEditorState,
		ChartIO,
		ChartSession,
		AudioController,
		ClipboardController,
		HistoryController,
		InputController,
		SelectionController,
		ConductorGridTiming,
		EditorGrid,
		GridNoteObject,
		WaveformSprite,
		TimingMap,
		EventScriptRegistry,
		PlayState,
		PlayStateBase,
		Actions,
		Countdown,
		CutsceneManager,
		ScriptLoader,
		Utils,
		CommandPost,
		Macro,
		MobileLuaFunctions,
		EditorHistory,
		EventEditorEventHandler,
		EventEditorState,
		LoadingState,
		LoadingUtils,
		MultiCallback,
		MenuButton,
		ModItem,
		OutdatedState,
		PreloadCache,
		ZLoaderState,
		Th2lFunctions,
	];

	public static function touch():Int {
		return classes.length;
	}
}
