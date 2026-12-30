package backend.assets;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AssetMemory {

    // @ref psych.Paths.clearUnusedMemory  相似度 0.58（语义参考，非原始实现）
    // @ref psych.Paths.clearStoredMemory  相似度 1.00（语义参考，非原始实现）
    public function clearStoredMemory():Dynamic  
		// clear anything not in the tracked assets list
		for (key in FlxG.bitmap._cache.keys())
		{
			if (!currentTrackedAssets.exists(key))
				destroyGraphic(FlxG.bitmap.get(key));
		}

		// clear all sounds that are cached
		for (key => asset in currentTrackedSounds)
		{
			if (!localTrackedAssets.contains(key) && !dumpExclusions.contains(key) && asset != null)
			{
				Assets.cache.clear(key);
				currentTrackedSounds.remove(key);
			}
		}
		// flags everything to be cleared out next unused memory clear
		localTrackedAssets = [];
		#if !html5 openfl.Assets.cache.clear("songs"); #end
	
    // @ref flixel.BitmapFrontEnd.clearUnused  相似度 0.70（语义参考，非原始实现）
    // @ref psych.Paths.clearUnusedMemory  相似度 1.00（语义参考，非原始实现）
    public function clearUnusedMemory():Dynamic  
		// clear non local assets in the tracked assets list
		for (key in currentTrackedAssets.keys())
		{
			// if it is not currently contained within the used local assets
			if (!localTrackedAssets.contains(key) && !dumpExclusions.contains(key))
			{
				destroyGraphic(currentTrackedAssets.get(key)); // get rid of the graphic
				currentTrackedAssets.remove(key); // and remove the key from local cache map
			}
		}

		// run the garbage collector for good measure lmfao
		System.gc();
	
    // @ref psych.PsychUIBox.destroy  相似度 0.55（语义参考，非原始实现）
    // @ref psych.Paths.destroyGraphic  相似度 1.00（语义参考，非原始实现）
    public function destroyGraphic():Dynamic  
		// free some gpu memory
		if (graphic != null && graphic.bitmap != null && graphic.bitmap.__texture != null)
			graphic.bitmap.__texture.dispose();
		FlxG.bitmap.remove(graphic);
	
    // @ref flixel.FlxDefines.run  相似度 0.92（语义参考，非原始实现）
    // @ref flixel.FlxDefines.run  相似度 0.92（语义参考，非原始实现）
    public function runGC():Dynamic {
        // @asm 0x141236fd0  (官方  行 72)
        throw new haxe.Exception("TODO backend.assets.AssetMemory.runGC");
    }
}
