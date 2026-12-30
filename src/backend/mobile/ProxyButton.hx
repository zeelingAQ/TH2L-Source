package backend.mobile;

// L3 反编译产物（第 1 类，样板）：方法集与官方一致（new + get_UP/get_DOWN/get_LEFT/get_RIGHT 共 5 个），
// 方法体按 decomp/out/asm2/backend/mobile/ProxyButton/*.asm 还原。
// 对照表见 refs/l3/backend.mobile.ProxyButton.md。
// 官方 2,352 B / 5 帧；其中绝大部分是 HX_STACK_FRAME 栈帧登记，真逻辑每个 getter 只有一条取字段。

@:keep
class ProxyButton
{
	// 字段偏移取证：LEFT=+0x8、DOWN=+0x10、UP=+0x18、RIGHT=+0x20
	// （get_LEFT: mov rax,[rsi+8]；get_DOWN: +0x10；get_UP: +0x18；get_RIGHT: +0x20）
	// new 里依次把 +0x20/+0x18/+0x10/+0x8 清零 = 四个字段置 null
	var left:Dynamic;
	var down:Dynamic;
	var up:Dynamic;
	var right:Dynamic;

	public var LEFT(get, null):Dynamic;
	public var DOWN(get, null):Dynamic;
	public var UP(get, null):Dynamic;
	public var RIGHT(get, null):Dynamic;

	public function new():Void
	{
		left = null;
		down = null;
		up = null;
		right = null;
	}

	function get_LEFT():Dynamic
		return left;

	function get_DOWN():Dynamic
		return down;

	function get_UP():Dynamic
		return up;

	function get_RIGHT():Dynamic
		return right;
}
