package states;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SongMetadata {

    public function new(song:String, week:Int, songCharacter:String, color:Int)
    	{
    		this.songName = song;
    		this.week = week;
    		this.songCharacter = songCharacter;
    		this.color = color;
    		this.folder = Mods.currentModDirectory;
    		if(this.folder == null) this.folder = '';
    	}
}
