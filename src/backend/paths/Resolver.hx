package backend.paths;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Resolver {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x1414ff7c0  (官方  行 43)
        throw new haxe.Exception("TODO backend.paths.Resolver.boot");
    }
    // @ref flixel.FlxMath.mod  相似度 0.49（语义参考，非原始实现）
    // @ref psych.Paths.modFolders  相似度 1.00（语义参考，非原始实现）
    public function modFolders():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref psych.Paths.modsXml  相似度 0.57（语义参考，非原始实现）
    // @ref psych.Paths.mods  相似度 1.00（语义参考，非原始实现）
    public function mods():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref psych.Paths.mods  相似度 0.55（语义参考，非原始实现）
    // @ref psych.Paths.mods  相似度 0.55（语义参考，非原始实现）
    public function modsFont():Dynamic {
        // @asm 0x1414ff3b0  (官方  行 57)
        throw new haxe.Exception("TODO backend.paths.Resolver.modsFont");
    }
    // @ref psych.Paths.modsImagesJson  相似度 0.72（语义参考，非原始实现）
    // @ref psych.Paths.modsImages  相似度 1.00（语义参考，非原始实现）
    public function modsImages():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref psych.Paths.modsImages  相似度 0.72（语义参考，非原始实现）
    // @ref psych.Paths.modsImagesJson  相似度 1.00（语义参考，非原始实现）
    public function modsImagesJson():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref psych.Paths.modsImagesJson  相似度 0.68（语义参考，非原始实现）
    // @ref psych.Paths.modsJson  相似度 1.00（语义参考，非原始实现）
    public function modsJson():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref psych.Paths.mods  相似度 0.52（语义参考，非原始实现）
    // @ref psych.Paths.modsSounds  相似度 1.00（语义参考，非原始实现）
    public function modsSounds():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref psych.Paths.mods  相似度 0.57（语义参考，非原始实现）
    // @ref psych.Paths.modsTxt  相似度 1.00（语义参考，非原始实现）
    public function modsTxt():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref openfl.ChildAccess.__toVideo  相似度 0.55（语义参考，非原始实现）
    // @ref psych.Paths.modsVideo  相似度 1.00（语义参考，非原始实现）
    public function modsVideo():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref psych.Paths.mods  相似度 0.57（语义参考，非原始实现）
    // @ref psych.Paths.modsXml  相似度 1.00（语义参考，非原始实现）
    public function modsXml():Dynamic  
		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
		{
			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}

		for(mod in Mods.getGlobalMods())
		{
			var fileToCheck:String = mods(mod + '/' + key);
			if(FileSystem.exists(fileToCheck))
				return fileToCheck;
		}
		return 'mods/' + key;
	
    // @ref openfl.ChildAccess.__resolve  相似度 0.96（语义参考，非原始实现）
    // @ref psych.HScript.resolve  相似度 1.00（语义参考，非原始实现）
    public function resolve():Dynamic  
		if (locals.exists(id)) {
			var l = locals.get(id);
			return l.r;
		}

		if (variables.exists(id)) {
			var v = variables.get(id);
			return v;
		}

		if (imports.exists(id)) {
			var v = imports.get(id);
			return v;
		}

		if(parentInstance != null && _instanceFields.contains(id)) {
			var v = Reflect.getProperty(parentInstance, id);
			return v;
		}

		error(EUnknownVariable(id));

		return null;
	
}
