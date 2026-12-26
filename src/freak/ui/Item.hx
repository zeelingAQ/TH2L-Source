package freak.ui;

/** label 走 0.6 键，fallback 是 0.5 键；orig 记录来源版本 */
typedef Item = {
	var id:String;
	var label:String;
	@:optional var fallback:String;
	@:optional var action:String;
	@:optional var orig:String;
	@:optional var enabled:Bool;
	/** 纯图标按钮（真实界面里没有文字，如顶栏功能键、右侧主题、LOCKED 卡） */
	@:optional var iconOnly:Bool;
	/** 副标题/说明（成就描述、订单描述、商品说明）：0.6 优先，0.5 兜底 */
	@:optional var desc:String;
	@:optional var descFallback:String;
}
