package freak.camera;

/**
 * 摄像机逻辑（对应引擎里的 backend/camera/FreakCamera.hx）。
 * 这里只保留与画引擎无关的纯状态机，便于单测；真实渲染由 flixel 的 FlxCamera 承接。
 *
 * 行为面来自 0.6 wasm 常量区里引擎自带的 Lua API 名（symbols/lua_api.txt）：
 *   camera:follow / camera:unfollow / camera:scroll / camera:freeze / camera:thaw
 *   camera:zoom（带 ease/time 参数）/ camera:filter / camera:drawn / camera:radius
 * 以及谱面事件 camBop / coolBop / cameraZoom / cameraFocus / cameraMode。
 */
class CameraRig {
	public var x:Float = 0;
	public var y:Float = 0;
	public var zoom:Float = 1;

	/** 跟随点（世界坐标），null = 不跟随 */
	public var followX:Null<Float> = null;
	public var followY:Null<Float> = null;
	public var followLerp:Float = 0.08;

	/** 冻结到某时刻（毫秒）；0 表示未冻结 */
	public var frozenUntil:Float = 0;

	/** 屏内偏移（镜头相对跟随点的补偿） */
	public var scrollX:Float = 0;
	public var scrollY:Float = 0;

	var baseZoom:Float = 1;
	var zoomStart:Float = 1;
	var zoomTarget:Float = 1;
	var zoomT0:Float = 0;
	var zoomDur:Float = 0;
	var zoomEase:String = "linear";
	var zooming:Bool = false;

	public function new() {}

	/** camera:follow(target) */
	public function follow(tx:Float, ty:Float):Void {
		followX = tx;
		followY = ty;
	}

	/** camera:unfollow() */
	public function unfollow():Void {
		followX = null;
		followY = null;
	}

	/** camera:scroll(x, y) —— 相对跟随点的补偿 */
	public function scroll(sx:Float, sy:Float):Void {
		scrollX = sx;
		scrollY = sy;
	}

	/** camera:freeze(seconds) —— 不给参数表示一直冻结到 camera:thaw */
	public function freeze(seconds:Float, now:Float):Void {
		frozenUntil = seconds <= 0 ? Math.POSITIVE_INFINITY : now + seconds * 1000;
	}

	/** camera:thaw() */
	public function thaw():Void {
		frozenUntil = 0;
	}

	public inline function isFrozen(now:Float):Bool return frozenUntil > now;

	/** camera:zoom(z, ease, time) —— 平滑缩放 */
	public function zoomTo(z:Float, now:Float, dur:Float = 0, ease:String = "linear"):Void {
		zoomTarget = z;
		zoomStart = zoom;
		zoomT0 = now;
		zoomDur = Math.max(0, dur);
		zoomEase = ease;
		zooming = true;
		if (zoomDur == 0) {
			zoom = z;
			zooming = false;
		}
	}

	public function setBaseZoom(z:Float):Void {
		baseZoom = z;
		if (!zooming) zoom = z;
	}

	/** 每帧推进；返回此刻镜头中心 */
	public function update(now:Float, dt:Float):{x:Float, y:Float} {
		if (zooming) {
			var k = zoomDur <= 0 ? 1 : Math.min(1, (now - zoomT0) / zoomDur);
			zoom = zoomStart + (zoomTarget - zoomStart) * Easing.apply(zoomEase, k);
			if (k >= 1) zooming = false;
		}
		if (followX != null && !isFrozen(now)) {
			var tx = followX - scrollX;
			var ty = followY - scrollY;
			x += (tx - x) * followLerp;
			y += (ty - y) * followLerp;
		}
		return {x: x, y: y};
	}

	/** 谱面事件 cameraBop：镜头呼吸（不影响状态，只给渲染层用） */
	public function bop(strength:Float = 1.0):Float {
		return zoom + 0.015 * strength;
	}
}

/** 引擎内 Lua 的 ease 名（circOut / backOut / sineInOut …）最小实现 */
class Easing {
	public static function apply(name:String, t:Float):Float {
		t = Math.max(0, Math.min(1, t));
		return switch (name) {
			case "linear": t;
			case "sineIn": 1 - Math.cos(t * Math.PI / 2);
			case "sineOut": Math.sin(t * Math.PI / 2);
			case "sineInOut": -(Math.cos(Math.PI * t) - 1) / 2;
			case "quadIn": t * t;
			case "quadOut": 1 - (1 - t) * (1 - t);
			case "circOut": Math.sqrt(1 - (t - 1) * (t - 1));
			case "expoOut": t == 1 ? 1 : 1 - Math.pow(2, -10 * t);
			case "backOut":
				var c1 = 1.70158;
				var c3 = c1 + 1;
				1 + c3 * Math.pow(t - 1, 3) + c1 * Math.pow(t - 1, 2);
			default: t;
		}
	}
}
