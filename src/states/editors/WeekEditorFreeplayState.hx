package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class WeekEditorFreeplayState extends MusicBeatState {

    function addEditorBox() {
    		UI_box = new PsychUIBox(FlxG.width, FlxG.height, 250, 375, ['Other', 'Week']);
    		UI_box.x -= UI_box.width;
    		UI_box.y -= UI_box.height;
    		UI_box.scrollFactor.set();
    		add(UI_box);
    		addOtherUI();
    		addWeekUI();

    		UI_box.selectedName = 'Week';
    		add(UI_box);

    		var loadWeekButton:PsychUIButton = new PsychUIButton(0, 650, "Load Week", function() loadWeek());
    		loadWeekButton.screenCenter(X);
    		loadWeekButton.x -= 120;
    		add(loadWeekButton);

    		var freeplayButton:PsychUIButton = new PsychUIButton(0, 650, "Freeplay", function() MusicBeatState.switchState(new WeekEditorFreeplayState(weekFile)));
    		freeplayButton.screenCenter(X);
    		add(freeplayButton);

    		var saveWeekButton:PsychUIButton = new PsychUIButton(0, 650, "Save Week", function() saveWeek(weekFile));
    		saveWeekButton.screenCenter(X);
    		saveWeekButton.x += 120;
    		add(saveWeekButton);
    	}
    function addFreeplayUI() {
    		var tab_group = UI_box.getTab('Freeplay').menu;

    		bgColorStepperR = new PsychUINumericStepper(10, 40, 20, 255, 0, 255, 0);
    		bgColorStepperG = new PsychUINumericStepper(80, 40, 20, 255, 0, 255, 0);
    		bgColorStepperB = new PsychUINumericStepper(150, 40, 20, 255, 0, 255, 0);

    		var copyColor:PsychUIButton = new PsychUIButton(10, bgColorStepperR.y + 25, "Copy Color", function() Clipboard.text = bg.color.red + ',' + bg.color.green + ',' + bg.color.blue);

    		var pasteColor:PsychUIButton = new PsychUIButton(140, copyColor.y, "Paste Color", function()
    		{
    			if(Clipboard.text != null)
    			{
    				var leColor:Array<Int> = [];
    				var splitted:Array<String> = Clipboard.text.trim().split(',');
    				for (i in 0...splitted.length)
    				{
    					var toPush:Int = Std.parseInt(splitted[i]);
    					if(!Math.isNaN(toPush))
    					{
    						if(toPush > 255) toPush = 255;
    						else if(toPush < 0) toPush *= -1;
    						leColor.push(toPush);
    					}
    				}

    				if(leColor.length > 2)
    				{
    					bgColorStepperR.value = leColor[0];
    					bgColorStepperG.value = leColor[1];
    					bgColorStepperB.value = leColor[2];
    					updateBG();
    				}
    			}
    		});

    		iconInputText = new PsychUIInputText(10, bgColorStepperR.y + 70, 100, '', 8);

    		var hideFreeplayCheckbox:PsychUICheckBox = new PsychUICheckBox(10, iconInputText.y + 30, "Hide Week from Freeplay?", 100);
    		hideFreeplayCheckbox.checked = weekFile.hideFreeplay;
    		hideFreeplayCheckbox.onClick = function()
    		{
    			weekFile.hideFreeplay = hideFreeplayCheckbox.checked;
    			WeekEditorState.unsavedProgress = true;
    		};

    		tab_group.add(new FlxText(10, bgColorStepperR.y - 18, 0, 'Selected background Color R/G/B:'));
    		tab_group.add(new FlxText(10, iconInputText.y - 18, 0, 'Selected icon:'));
    		tab_group.add(bgColorStepperR);
    		tab_group.add(bgColorStepperG);
    		tab_group.add(bgColorStepperB);
    		tab_group.add(copyColor);
    		tab_group.add(pasteColor);
    		tab_group.add(iconInputText);
    		tab_group.add(hideFreeplayCheckbox);
    	}
    function changeSelection(change:Int = 0) {
    		FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);

    		curSelected = FlxMath.wrap(curSelected + change, 0, weekFile.songs.length - 1);
    		for (num => item in grpSongs.members)
    		{
    			var icon:HealthIcon = iconArray[num];
    			item.targetY = num - curSelected;
    			item.alpha = 0.6;
    			icon.alpha = 0.6;
    			if (item.targetY == 0)
    			{
    				item.alpha = 1;
    				icon.alpha = 1;
    			}
    		}
    		//trace(weekFile.songs[curSelected]);
    		iconInputText.text = weekFile.songs[curSelected][1];

    		var colors = weekFile.songs[curSelected][2];
    		bgColorStepperR.value = Math.round(colors[0]);
    		bgColorStepperG.value = Math.round(colors[1]);
    		bgColorStepperB.value = Math.round(colors[2]);
    		updateBG();
    	}
    function create() {
    		txtWeekTitle = new FlxText(FlxG.width * 0.7, 10, 0, "", 32);
    		txtWeekTitle.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, RIGHT);
    		txtWeekTitle.alpha = 0.7;

    		var ui_tex = Paths.getSparrowAtlas('campaign_menu_UI_assets');
    		var bgYellow:FlxSprite = new FlxSprite(0, 56).makeGraphic(FlxG.width, 386, 0xFFF9CF51);
    		bgSprite = new FlxSprite(0, 56);
    		bgSprite.antialiasing = ClientPrefs.data.antialiasing;

    		weekThing = new MenuItem(0, bgSprite.y + 396, weekFileName);
    		weekThing.y += weekThing.height + 20;
    		weekThing.antialiasing = ClientPrefs.data.antialiasing;
    		add(weekThing);

    		var blackBarThingie:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, 56, FlxColor.BLACK);
    		add(blackBarThingie);

    		grpWeekCharacters = new FlxTypedGroup<MenuCharacter>();

    		lock = new FlxSprite();
    		lock.frames = ui_tex;
    		lock.animation.addByPrefix('lock', 'lock');
    		lock.animation.play('lock');
    		lock.antialiasing = ClientPrefs.data.antialiasing;
    		add(lock);

    		missingFileText = new FlxText(0, 0, FlxG.width, "");
    		missingFileText.setFormat(Paths.font("vcr.ttf"), 24, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		missingFileText.borderSize = 2;
    		missingFileText.visible = false;
    		add(missingFileText); 

    		var charArray:Array<String> = weekFile.weekCharacters;
    		for (char in 0...3)
    		{
    			var weekCharacterThing:MenuCharacter = new MenuCharacter((FlxG.width * 0.25) * (1 + char) - 150, charArray[char]);
    			weekCharacterThing.y += 70;
    			grpWeekCharacters.add(weekCharacterThing);
    		}

    		add(bgYellow);
    		add(bgSprite);
    		add(grpWeekCharacters);

    		var tracksSprite:FlxSprite = new FlxSprite(FlxG.width * 0.07, bgSprite.y + 435).loadGraphic(Paths.image('Menu_Tracks'));
    		tracksSprite.antialiasing = ClientPrefs.data.antialiasing;
    		add(tracksSprite);

    		txtTracklist = new FlxText(FlxG.width * 0.05, tracksSprite.y + 60, 0, "", 32);
    		txtTracklist.alignment = CENTER;
    		txtTracklist.font = Paths.font("vcr.ttf");
    		txtTracklist.color = 0xFFe55777;
    		add(txtTracklist);
    		add(txtWeekTitle);

    		addEditorBox();
    		reloadAllShit();

    		FlxG.mouse.visible = true;

    		this.create();
    	}
    public function new(weekFile:WeekFile = null)
    	{
    		super();
    		this.weekFile = WeekData.createWeekFile();
    		if(weekFile != null) this.weekFile = weekFile;
    		else weekFileName = 'week1';
    	}
    function update(elapsed:Float)
    	{
    		if(loadedWeek != null) {
    			weekFile = loadedWeek;
    			loadedWeek = null;

    			reloadAllShit();
    		}

    		if(PsychUIInputText.focusOn == null)
    		{
    			ClientPrefs.toggleVolumeKeys(true);
    			if(FlxG.keys.justPressed.ESCAPE)
    			{
    				if(!unsavedProgress)
    				{
    					MusicBeatState.switchState(new MasterEditorMenu());
    					FlxG.sound.playMusic(Paths.music('freakyMenu'));
    				}
    				else openSubState(new ExitConfirmationPrompt(function() unsavedProgress = false));
    			}
    		}
    		else ClientPrefs.toggleVolumeKeys(false);

    		this.update(elapsed);

    		lock.y = weekThing.y;
    		missingFileText.y = weekThing.y + 36;
    	}
    function updateBG() {
    		weekFile.songs[curSelected][2][0] = Math.round(bgColorStepperR.value);
    		weekFile.songs[curSelected][2][1] = Math.round(bgColorStepperG.value);
    		weekFile.songs[curSelected][2][2] = Math.round(bgColorStepperB.value);
    		bg.color = FlxColor.fromRGB(weekFile.songs[curSelected][2][0], weekFile.songs[curSelected][2][1], weekFile.songs[curSelected][2][2]);
    	}
}
