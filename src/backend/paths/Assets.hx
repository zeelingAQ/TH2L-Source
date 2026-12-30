package backend.paths;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Assets {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x140b55610  (官方  行 22)
        throw new haxe.Exception("TODO backend.paths.Assets.boot");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function cachedSysExists():Dynamic {
        // @asm 0x140b55e00  (官方  行 356)
        throw new haxe.Exception("TODO backend.paths.Assets.cachedSysExists");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function candidatePaths():Dynamic {
        // @asm 0x140b56080  (官方  行 280)
        throw new haxe.Exception("TODO backend.paths.Assets.candidatePaths");
    }
    // @ref flixel.FlxLinkedList.clearCache  相似度 0.55（语义参考，非原始实现）
    // @ref flixel.FlxLinkedList.clearCache  相似度 0.55（语义参考，非原始实现）
    public function clearFileExistsCache():Dynamic {
        // @asm 0x140b564a0  (官方  行 32)
        throw new haxe.Exception("TODO backend.paths.Assets.clearFileExistsCache");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function debugMissingLookup():Dynamic {
        // @asm 0x140b56600  (官方  行 366)
        throw new haxe.Exception("TODO backend.paths.Assets.debugMissingLookup");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function ensureAssetCaseMap():Dynamic {
        // @asm 0x140b568f0  (官方  行 323)
        throw new haxe.Exception("TODO backend.paths.Assets.ensureAssetCaseMap");
    }
    public static function exists(id:String, type:AssetType = null):Bool
    	{
    		#if (tools && !display)
    		if (type == null)
    		{
    			type = BINARY;
    		}

    		var symbol = new LibrarySymbol(id);

    		if (symbol.library != null)
    		{
    			return symbol.exists(type);
    		}
    		#end

    		return false;
    	}
    // @ref psych.Achievements.exists  相似度 0.57（语义参考，非原始实现）
    // @ref psych.Paths.fileExists  相似度 1.00（语义参考，非原始实现）
    public function fileExists():Dynamic  
		#if MODS_ALLOWED
		if(!ignoreMods)
		{
			var modKey:String = key;
			if(parentFolder == 'songs') modKey = 'songs/$key';

			for(mod in Mods.getGlobalMods())
				if (FileSystem.exists(mods('$mod/$modKey')))
					return true;

			if (FileSystem.exists(mods(Mods.currentModDirectory + '/' + modKey)) || FileSystem.exists(mods(modKey)))
				return true;
		}
		#end
		return (OpenFlAssets.exists(getPath(key, type, parentFolder, false)));
	
    // @ref flixel.FlxBitmapFont.findFont  相似度 0.55（语义参考，非原始实现）
    // @ref psych.Paths.font  相似度 1.00（语义参考，非原始实现）
    public function font():Dynamic  
		var folderKey:String = Language.getFileTranslation('fonts/$key');
		#if MODS_ALLOWED
		var file:String = modFolders(folderKey);
		if(FileSystem.exists(file)) return file;
		#end
		return 'assets/$folderKey';
	
    // @ref openfl.File.getFileText  相似度 0.69（语义参考，非原始实现）
    // @ref psych.Paths.getTextFromFile  相似度 1.00（语义参考，非原始实现）
    public function getTextFromFile():Dynamic  
		var path:String = getPath(key, TEXT, !ignoreMods);
		#if sys
		return (FileSystem.exists(path)) ? File.getContent(path) : null;
		#else
		return (OpenFlAssets.exists(path, TEXT)) ? Assets.getText(path) : null;
		#end
	
    // @ref flixel.AssetFrontEnd.list  相似度 0.50（语义参考，非原始实现）
    // @ref flixel.AssetFrontEnd.list  相似度 0.50（语义参考，非原始实现）
    public function listByPrefix():Dynamic {
        // @asm 0x140b580c0  (官方  行 186)
        throw new haxe.Exception("TODO backend.paths.Assets.listByPrefix");
    }
    // @ref flixel.FlxBasePreloader.loadBitmapData  相似度 0.72（语义参考，非原始实现）
    // @ref flixel.FlxBasePreloader.loadBitmapData  相似度 0.72（语义参考，非原始实现）
    public function loadBitmap():Dynamic {
        // @asm 0x140b586f0  (官方  行 134)
        throw new haxe.Exception("TODO backend.paths.Assets.loadBitmap");
    }
    public static function loadSound(id:String, useCache:Null<Bool> = true):Future<Sound>
    	{
    		if (useCache == null) useCache = true;

    		#if lime
    		var promise = new Promise<Sound>();

    		LimeAssets.loadAudioBuffer(id, useCache)
    			.onComplete(function(buffer)
    			{
    				if (buffer != null)
    				{
    					#if flash
    					var sound = buffer.src;
    					#else
    					var sound = Sound.fromAudioBuffer(buffer);
    					#end

    					if (useCache && cache.enabled)
    					{
    						cache.setSound(id, sound);
    					}

    					promise.complete(sound);
    				}
    				else
    				{
    					promise.error("[Assets] Could not load Sound \"" + id + "\"");
    				}
    			})
    			.onError(promise.error)
    			.onProgress(promise.progress);
    		return promise.future;
    		#else
    		return Future.withValue(getSound(id, useCache));
    		#end
    	}
    // @ref flixel.FlxPoint.normalize  相似度 0.60（语义参考，非原始实现）
    // @ref flixel.FlxPoint.normalize  相似度 0.60（语义参考，非原始实现）
    public function normalizePath():Dynamic {
        // @asm 0x140b58f10  (官方  行 306)
        throw new haxe.Exception("TODO backend.paths.Assets.normalizePath");
    }
    // @ref lime.MpegAudioReader.readBytesTo  相似度 0.97（语义参考，非原始实现）
    // @ref lime.FileStream.readBytes  相似度 1.00（语义参考，非原始实现）
    public function readBytes():Dynamic {
        // @asm 0x140b591e0  (官方  行 108)
        throw new haxe.Exception("TODO backend.paths.Assets.readBytes");
    }
    // @ref openfl.FileStreamTest.test_readText  相似度 0.70（语义参考，非原始实现）
    // @ref openfl.FileStreamTest.test_readText  相似度 0.70（语义参考，非原始实现）
    public function readText():Dynamic {
        // @asm 0x140b59930  (官方  行 69)
        throw new haxe.Exception("TODO backend.paths.Assets.readText");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function registerCasePath():Dynamic {
        // @asm 0x140b59f00  (官方  行 316)
        throw new haxe.Exception("TODO backend.paths.Assets.registerCasePath");
    }
    // @ref lime.File.resolvePath  相似度 0.72（语义参考，非原始实现）
    // @ref lime.File.resolvePath  相似度 0.72（语义参考，非原始实现）
    public function resolveCasePath():Dynamic {
        // @asm 0x140b5a150  (官方  行 349)
        throw new haxe.Exception("TODO backend.paths.Assets.resolveCasePath");
    }
    // @ref openfl.ChildAccess.__toVideo  相似度 0.87（语义参考，非原始实现）
    // @ref psych.Paths.video  相似度 1.00（语义参考，非原始实现）
    public function video():Dynamic  
		#if MODS_ALLOWED
		var file:String = modsVideo(key);
		if(FileSystem.exists(file)) return file;
		#end
		return 'assets/videos/$key.$VIDEO_EXT';
	
}
