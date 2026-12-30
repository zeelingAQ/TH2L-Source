package states.editors.content;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileReferenceCustom extends FileReference {

    public function browseEx(browseType:FileDialogType = OPEN, ?defaultName:String, ?title:String = null, ?typeFilter:Array<FileFilter> = null):Bool
    	{
    		__data = null;
    		__path = null;

    		#if desktop
    		var filter = null;

    		if (typeFilter != null)
    		{
    			var filters = [];

    			for (type in typeFilter)
    			{
    				filters.push(StringTools.replace(StringTools.replace(type.extension, "*.", ""), ";", ","));
    			}

    			filter = filters.join(";");
    		}

    		var openFileDialog = new FileDialog();
    		openFileDialog.onCancel.add(openFileDialog_onCancel);
    		openFileDialog.onSelect.add(openFileDialog_onSelect);
    		openFileDialog.browse(browseType, filter, defaultName, title);
    		return true;
    		#elseif (js && html5)
    		var filter = null;
    		if (typeFilter != null)
    		{
    			var filters = [];
    			for (type in typeFilter)
    			{
    				filters.push(StringTools.replace(StringTools.replace(type.extension, "*.", "."), ";", ","));
    			}
    			filter = filters.join(",");
    		}
    		if (filter != null)
    		{
    			__inputControl.setAttribute("accept", filter);
    		}
    		__inputControl.onchange = function()
    		{
    			var file = __inputControl.files[0];
    			modificationDate = Date.fromTime(file.lastModified);
    			creationDate = modificationDate;
    			size = file.size;
    			type = "." + Path.extension(file.name);
    			name = Path.withoutDirectory(file.name);
    			__path = file.name;
    			dispatchEvent(new Event(Event.SELECT));
    		}
    		__inputControl.click();
    		return true;
    		#end

    		return false;
    	}
    public function new()
    	{
    		_fileRef = new FileReferenceCustom();
    		_fileRef.addEventListener(Event.CANCEL, onCancelFn);
    		_fileRef.addEventListener(IOErrorEvent.IO_ERROR, onErrorFn);

    		super();
    	}
    function saveFileDialog_onSelect(path:String):Void
    	{
    		_trackSavedPath = path;
    		this.saveFileDialog_onSelect(path);
    	}
}
