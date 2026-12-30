package states.editors.content;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EventMetaNote {

    function destroy()
    	{
    		sustainSprite = FlxDestroyUtil.destroy(sustainSprite);
    		this.destroy();
    	}
    function draw()
    	{
    		if(sustainSprite != null && sustainSprite.exists && sustainSprite.visible && sustainLength > 0)
    		{
    			sustainSprite.x = this.x + this.width/2 - sustainSprite.width/2;
    			sustainSprite.y = this.y + this.height/2;
    			sustainSprite.alpha = this.alpha;
    			sustainSprite.draw();
    		}
    		this.draw();

    		if(_noteTypeText != null && _noteTypeText.exists && _noteTypeText.visible)
    		{
    			_noteTypeText.x = this.x + this.width/2 - _noteTypeText.width/2;
    			_noteTypeText.y = this.y + this.height/2 - _noteTypeText.height/2;
    			_noteTypeText.alpha = this.alpha;
    			_noteTypeText.draw();
    		}
    	}
    public function new(time:Float, data:Int, songData:Array<Dynamic>)
    	{
    		super(time, data, null, false, true);
    		this.songData = songData;
    		this.strumTime = time;
    		this.chartNoteData = data;
    	}
    public function setSustainLength(v:Float, stepCrochet:Float, zoom:Float = 1)
    	{
    		_lastZoom = zoom;
    		v = Math.round(v / (stepCrochet / 2)) * (stepCrochet / 2);
    		songData[2] = sustainLength = Math.max(Math.min(v, stepCrochet * 128), 0);

    		if(sustainLength > 0)
    		{
    			if(sustainSprite == null)
    			{
    				sustainSprite = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
    				sustainSprite.scrollFactor.x = 0;
    			}
    			sustainSprite.setGraphicSize(8, Math.max(ChartingState.GRID_SIZE/4, (Math.round((v * ChartingState.GRID_SIZE + ChartingState.GRID_SIZE) / stepCrochet) * zoom) - ChartingState.GRID_SIZE/2));
    			sustainSprite.updateHitbox();
    		}
    	}
    public function updateEventText()
    	{
    		var myTime:Float = Math.floor(this.strumTime);
    		if(events.length == 1)
    		{
    			var event = events[0];
    			eventText.text = 'Event: ${event[0]} ($myTime ms)\nValue 1: ${event[1]}\nValue 2: ${event[2]}';
    		}
    		else if(events.length > 1)
    		{
    			var eventNames:Array<String> = [for (event in events) event[0]];
    			eventText.text = '${events.length} Events ($myTime ms):\n${eventNames.join(', ')}';
    		}
    		else eventText.text = 'ERROR FAILSAFE';
    	}
}
