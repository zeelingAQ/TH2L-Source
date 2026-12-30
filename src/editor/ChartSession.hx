package editor;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ChartSession {

    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _applyImportResult():Dynamic {
        // @asm 0x14135f730  (官方  行 90)
        throw new haxe.Exception("TODO editor.ChartSession._applyImportResult");
    }
    // @ref lime.HXProject.fromPath  相似度 0.64（语义参考，非原始实现）
    // @ref lime.HXProject.fromPath  相似度 0.64（语义参考，非原始实现）
    public function _difficultyFromPath():Dynamic {
        // @asm 0x141360270  (官方  行 137)
        throw new haxe.Exception("TODO editor.ChartSession._difficultyFromPath");
    }
    // @ref psych.Song.loadFromJson  相似度 0.77（语义参考，非原始实现）
    // @ref psych.Song.loadFromJson  相似度 0.77（语义参考，非原始实现）
    public function loadFromPsychJson():Dynamic {
        // @asm 0x1413605a0  (官方  行 71)
        throw new haxe.Exception("TODO editor.ChartSession.loadFromPsychJson");
    }
    // @ref psych.ChartingState.loadChart  相似度 0.71（语义参考，非原始实现）
    // @ref psych.ChartingState.loadChart  相似度 0.71（语义参考，非原始实现）
    public function loadSongChart():Dynamic {
        // @asm 0x141360740  (官方  行 80)
        throw new haxe.Exception("TODO editor.ChartSession.loadSongChart");
    }
    // @ref lime.PlatformTarget.clean  相似度 0.52（语义参考，非原始实现）
    // @ref lime.PlatformTarget.clean  相似度 0.52（语义参考，非原始实现）
    public function markClean():Dynamic {
        // @asm 0x14135db90  (官方  行 62)
        throw new haxe.Exception("TODO editor.ChartSession.markClean");
    }
    // @ref openfl.Program3D.__markDirty  相似度 0.97（语义参考，非原始实现）
    // @ref openfl.Program3D.markDirty  相似度 1.00（语义参考，非原始实现）
    public function markDirty():Dynamic  
		if (__allDirty)
		{
			return;
		}

		var end = start + count;

		if (end > __registerLookup.length)
		{
			end = __registerLookup.length;
		}

		var index = start;

		while (index < end)
		{
			var uniform = __registerLookup[index];

			if (uniform != null)
			{
				uniform.isDirty = true;
				__anyDirty = true;

				index = uniform.regIndex + uniform.regCount;
			}
			else
			{
				index++;
			}
		}
	
    public function new() {
        // @asm 0x14135ea00  (官方  行 24)
        throw new haxe.Exception("TODO editor.ChartSession.new");
    }
    // @ref psych.StageEditorState.saveObjectsToJson  相似度 0.54（语义参考，非原始实现）
    // @ref psych.StageEditorState.saveObjectsToJson  相似度 0.54（语义参考，非原始实现）
    public function saveToPsychJson():Dynamic {
        // @asm 0x141360970  (官方  行 117)
        throw new haxe.Exception("TODO editor.ChartSession.saveToPsychJson");
    }
    // @ref flixel.FlxFrame.set_ty  相似度 0.51（语义参考，非原始实现）
    // @ref flixel.FlxFrame.set_ty  相似度 0.51（语义参考，非原始实现）
    public function setDifficulty():Dynamic {
        // @asm 0x141361280  (官方  行 65)
        throw new haxe.Exception("TODO editor.ChartSession.setDifficulty");
    }
}
