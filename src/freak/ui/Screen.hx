package freak.ui;

import freak.ui.Item;

typedef Screen = {
	var id:String;
	var title:String;
	@:optional var fallbackTitle:String;
	var items:Array<Item>;
	@:optional var columns:Int;
	@:optional var orig:String;
	@:optional var note:String;
	/** 主菜单用 "main"：分区渲染（顶栏 / ACT 行 / 曲目卡 / 右侧竖排 / 底部导航），其余为普通列表 */
	@:optional var layout:String;
	/** 主菜单的 ACT 行（0.6 的 ACT 胶囊） */
	@:optional var act:Item;
	/** 主菜单顶栏的 5 个功能键 */
	@:optional var top:Array<Item>;
	/** 主菜单右侧竖排主题 */
	@:optional var rail:Array<Item>;
	/** 主菜单曲目卡 */
	@:optional var cards:Array<Item>;
}
