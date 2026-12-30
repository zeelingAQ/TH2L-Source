package states;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ModItem extends FlxTypedSpriteGroup {

    public function new(startMod:String = null)
    	{
    		this.startMod = startMod;
    		super();
    	}
}
