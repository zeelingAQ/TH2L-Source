package editor.grid;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class WaveformSprite {

    // @ref flixel.SoundFrontEnd.cache  相似度 0.54（语义参考，非原始实现）
    // @ref flixel.SoundFrontEnd.cache  相似度 0.54（语义参考，非原始实现）
    public function _cacheState():Dynamic {
        // @asm 0x140320ad0  (官方  行 302)
        throw new haxe.Exception("TODO editor.grid.WaveformSprite._cacheState");
    }
    // @ref psych.PsychUIBox.draw  相似度 0.51（语义参考，非原始实现）
    // @ref psych.PsychUIBox.draw  相似度 0.51（语义参考，非原始实现）
    public function _drawRegion():Dynamic {
        // @asm 0x140321000  (官方  行 183)
        throw new haxe.Exception("TODO editor.grid.WaveformSprite._drawRegion");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _needsRedraw():Dynamic {
        // @asm 0x140321d80  (官方  行 65)
        throw new haxe.Exception("TODO editor.grid.WaveformSprite._needsRedraw");
    }
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function _redraw():Dynamic {
        // @asm 0x140322180  (官方  行 78)
        throw new haxe.Exception("TODO editor.grid.WaveformSprite._redraw");
    }
    public function new() {
        // @asm 0x140320450  (官方  行 16)
        throw new haxe.Exception("TODO editor.grid.WaveformSprite.new");
    }
    // @ref psych.WeekEditorState.updateBG  相似度 0.96（语义参考，非原始实现）
    // @ref psych.CustomFadeTransition.update  相似度 1.00（语义参考，非原始实现）
    public function update():Dynamic  
		this.update(elapsed);

		final height:Float = FlxG.height * Math.max(camera.zoom, 0.001);
		final targetPos:Float = transGradient.height + 50 * Math.max(camera.zoom, 0.001);
		if(duration > 0)
			transGradient.y += (height + targetPos) * elapsed / duration;
		else
			transGradient.y = (targetPos) * elapsed;

		if(isTransIn)
			transBlack.y = transGradient.y + transGradient.height;
		else
			transBlack.y = transGradient.y - transBlack.height;

		if(transGradient.y >= targetPos)
		{
			close();
		}
	
}
