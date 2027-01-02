package states.editors;

import backend.Discord;

// 反编译骨架（自动生成）：类名与 135 个方法名取自官方 FreakEngine.exe 的反射字符串，
// 方法体/参数/返回类型未知。本轮目标仅为「结构接线」：类进产物、方法进 StackFrame，
// 方法体是空桩（return null），不代表行为已对齐；行为对齐属 L3 反编译阶段。
// 对应清单：refs/exe_names_official.txt / work/missing_classes_methods.tsv

@:keep
class EventEditorState extends backend.MusicBeatState {
    @:noCompletion var f8c:Int = 0;            // curBeat（官方 +0x8c）
    @:noCompletion var f118:Int = 0;           // 上一个已处理的 beat
    @:noCompletion var f2e8:Int = 0;           // beat→动作换算系数
    @:noCompletion var f_d0:Dynamic = null;    // 角色 1
    @:noCompletion var f_e0:Dynamic = null;    // 角色 2

    // —— 字段按官方偏移命名（语义未定前不改名，78.53 口径）——
    @:noCompletion var f158:Dynamic = null;   // 主相机
    @:noCompletion var f160:Dynamic = null;   // 相机2（0x123 构造，0x125 入 FlxG.cameras）
    @:noCompletion var f168:Dynamic = null;   // 相机3（0x127 构造，0x129 设 zoom，0x12a 入 FlxG.cameras）
    @:noCompletion var f180:Dynamic = null;   // 0x12c 构造的 sprite（0x12d makeGraphic 50x100 黑）
    @:noCompletion var f128:String = '';      // 0x13d 拼进 "Stage: " / 0x141 传给 getStageFile
    @:noCompletion var f120:Dynamic = null;   // 0x141/0x144 的 StageFile
    @:noCompletion var f410:Dynamic = null;   // 0x137/0x139 的成员（offset 0x410，0x139 置 visible=false）
    @:noCompletion var f418:Dynamic = null;   // 0x138/0x13a 的成员（offset 0x418，0x13a 置 visible=false）
    @:noCompletion var f218:Bool = false;     // 缩放平滑开关
    @:noCompletion var f260:Bool = false;     // sectionHit 相机缩放总闸
    @:noCompletion var f268:Float = 0.0;      // 每 section 缩放步长
    @:noCompletion var f490:Bool = false;
    @:noCompletion var f491:Bool = false;
    @:noCompletion static var f_static:Dynamic = null;
    public function UIEvent():Dynamic {
        return null;
    }

    public function addCameraZoomEvent():Dynamic {
        return null;
    }

    public function addEvent():Dynamic {
        return null;
    }

    public function addEventAtTime():Dynamic {
        return null;
    }

    public function addEventToStack():Dynamic {
        return null;
    }

    public function addPlayAnimationEvent():Dynamic {
        return null;
    }

    public function addValueUIElement():Dynamic {
        return null;
    }

    public function applyCameraZoom():Dynamic {
        return null;
    }

    public function applyConductorBPM():Dynamic {
        return null;
    }

    public function applySnapshot():Dynamic {
        return null;
    }

    public function askZeroEventBehavior():Dynamic {
        return null;
    }

    public function autoLoadEvents():Dynamic {
        return null;
    }

    // 官方 1,085 B：先比 f8c/f118，再对 f_d0 / f_e0 两个角色做同一套判定，最后 super
    override function beatHit():Void {
        if (f8c == f118) return;
        var c1:Dynamic = f_d0;
        if (c1 != null && untyped c1.f_d != 0) {
            if (f8c == untyped c1.f34c * f2e8) {
                if (!StringTools.startsWith(untyped c1.f338, "sing")) {
                    if (untyped c1.f269 == 0 && untyped c1.f250 <= 0) untyped c1.dance();
                }
            }
        }
        var c2:Dynamic = f_e0;
        if (c2 != null) {
            if (f8c == untyped c2.f34c * f2e8) {
                if (!StringTools.startsWith(untyped c2.f338, "sing")) {
                    if (untyped c2.f269 == 0 && untyped c2.f250 <= 0) untyped c2.dance();
                }
            }
        }
        super.beatHit();
    }

    public function boot():Dynamic {
        return null;
    }

    public function buildEventsArray():Dynamic {
        return null;
    }

    public function callOnLuas():Dynamic {
        return null;
    }

    public function captureDefaultCharacterNames():Dynamic {
        return null;
    }

    public function changeEventValue():Dynamic {
        return null;
    }

    public function clearSongAudioCache():Dynamic {
        return null;
    }

    public function clearStage():Dynamic {
        return null;
    }

    // 官方 9,135 B / 72 段 / 源行 0x11d–0x181（285–385）。本版落 4 段（0x11f–0x124），其余见台账 78.56 段表
    override function create():Void {
        // 0x11f / 0x120
        backend.assets.AssetMemory.clearStoredMemory();
        backend.assets.AssetMemory.clearUnusedMemory();
        // 0x122：initPsychCamera() -> this.f158
        f158 = initPsychCamera();
        // 0x123：新相机 -> this.f160，随后 0x125 add(...)
        var cam2 = new flixel.FlxCamera(0, 0, flixel.FlxG.width, flixel.FlxG.height, 1.0);
        f160 = cam2;
        flixel.FlxG.cameras.add(cast cam2);
        // 0x127 / 0x129 / 0x12a：第三台相机（3 个 Bool 置 1 后构造）→ 设 zoom → 入 cameras
        var cam3 = new flixel.FlxCamera(0, 0, flixel.FlxG.width, flixel.FlxG.height, 1.0);
        f168 = cam3;
        flixel.FlxG.cameras.add(cast cam3);
        // 0x12c / 0x12d：new FlxSprite() -> f180，再 makeGraphic(50,100,0xFF000000,true,false)
        var rect = new flixel.FlxSprite();
        rect.makeGraphic(50, 100, 0xFF000000, true, null);
        f180 = rect;
        // 0x131：f180.scrollFactor.set(20.0, 20.0)（常量 0x141800538=20.0，实测两处）
        untyped f180.scrollFactor.set(20.0, 20.0);
        // 0x133：add(f180)
        add(cast f180);
        // 0x139 / 0x13a：两个成员置 visible=false（byte +0x70）
        untyped f410.visible = false;
        untyped f418.visible = false;
        // 0x13d：Discord 状态（官方 0x13d 段 369 B，参数字符串实测："Event Editor" / "Stage: " + 字段）
        DiscordClient.changePresence('Event Editor', 'Stage: ' + f128);
        // 0x141 / 0x144：StageFile 兜底（getStageFile(f128) 为 null 时退回 "stage" 并回写 f128）
        f120 = backend.StageData.getStageFile(f128);
        if (f120 == null) {
            f120 = backend.StageData.getStageFile('stage');
            f128 = 'stage';
        }
        super.create();
    }

    public function createChartGrid():Dynamic {
        return null;
    }

    public function createSnapshot():Dynamic {
        return null;
    }

    override function destroy():Void {
    }

    public function destroyEventValueUI():Dynamic {
        return null;
    }

    public function duplicateSelectedEvent():Dynamic {
        return null;
    }

    public function ensureBadAppleBG():Dynamic {
        return null;
    }

    public function ensureSelectedVisible():Dynamic {
        return null;
    }

    public function ensureStageForegroundSpritesOnTop():Dynamic {
        return null;
    }

    public function evalFadeAt():Dynamic {
        return null;
    }

    public function findEventAtCurrentTime():Dynamic {
        return null;
    }

    public function focusChar():Dynamic {
        return null;
    }

    public function formatTime():Dynamic {
        return null;
    }

    public function formatTimeShort():Dynamic {
        return null;
    }

    public function generateStrumNotes():Dynamic {
        return null;
    }

    public function getBpmAtTime():Dynamic {
        return null;
    }

    public function getCharacterByTarget():Dynamic {
        return null;
    }

    public function getEventLabelText():Dynamic {
        return null;
    }

    public function getEventValue():Dynamic {
        return null;
    }

    public function getEventsAtSameTime():Dynamic {
        return null;
    }

    public function getEventsAtTime():Dynamic {
        return null;
    }

    public function getEventsTabGroup():Dynamic {
        return null;
    }

    public function getFirstEventIndexAtTime():Dynamic {
        return null;
    }

    public function getGroupedEventLabelText():Dynamic {
        return null;
    }

    public function getMaxEventTime():Dynamic {
        return null;
    }

    public function getPreviewTimeMs():Dynamic {
        return null;
    }

    public function getSongPath():Dynamic {
        return null;
    }

    public function getUniqueEventTimes():Dynamic {
        return null;
    }

    public function handleChangeCharacter():Dynamic {
        return null;
    }

    public function insertCharacterAtSameLayer():Dynamic {
        return null;
    }

    public function loadCameraOffsets():Dynamic {
        return null;
    }

    public function loadCharacters():Dynamic {
        return null;
    }

    public function loadCustomEvents():Dynamic {
        return null;
    }

    public function loadEventsDialog():Dynamic {
        return null;
    }

    public function loadFileList():Dynamic {
        return null;
    }

    public function loadSongByName():Dynamic {
        return null;
    }

    public function loadSongNotes():Dynamic {
        return null;
    }

    public function loadStage():Dynamic {
        return null;
    }

    public function loadStageAssetDirectory():Dynamic {
        return null;
    }

    public function loadVocals():Dynamic {
        return null;
    }

    public function makeCharacterSing():Dynamic {
        return null;
    }

    public function makeUI():Dynamic {
        return null;
    }

    public function moveCamera():Dynamic {
        return null;
    }

    public function moveCameraSection():Dynamic {
        return null;
    }

    public function moveCameraToGirlfriend():Dynamic {
        return null;
    }

    public function navigateStackedEvent():Dynamic {
        return null;
    }

    public function new() {
        super();
    }

    public function onLoadCancel():Dynamic {
        return null;
    }

    public function onLoadComplete():Dynamic {
        return null;
    }

    public function onLoadError():Dynamic {
        return null;
    }

    public function onLoadSelect():Dynamic {
        return null;
    }

    public function onSaveCancel():Dynamic {
        return null;
    }

    public function onSaveComplete():Dynamic {
        return null;
    }

    public function onSaveError():Dynamic {
        return null;
    }

    public function parseEventsJson():Dynamic {
        return null;
    }

    public function pauseVocals():Dynamic {
        return null;
    }

    public function preloadCharactersFromEvents():Dynamic {
        return null;
    }

    public function preloadSingleCharacter():Dynamic {
        return null;
    }

    public function rebuildBadAppleStateForTime():Dynamic {
        return null;
    }

    public function rebuildCharacterStateForTime():Dynamic {
        return null;
    }

    public function rebuildChartEventSprites():Dynamic {
        return null;
    }

    public function rebuildFadeStateForTime():Dynamic {
        return null;
    }

    public function rebuildNextEventIndex():Dynamic {
        return null;
    }

    public function rebuildNextNoteIndex():Dynamic {
        return null;
    }

    public function rebuildTransientCameraFxForTime():Dynamic {
        return null;
    }

    public function redo():Dynamic {
        return null;
    }

    public function refreshFadeOverlayVisibility():Dynamic {
        return null;
    }

    public function refreshMaxTime():Dynamic {
        return null;
    }

    public function refreshStageForegroundSprites():Dynamic {
        return null;
    }

    public function regenerateParamUI():Dynamic {
        return null;
    }

    public function reloadCharacters():Dynamic {
        return null;
    }

    public function reloadStage():Dynamic {
        return null;
    }

    public function removeEventFromStack():Dynamic {
        return null;
    }

    public function removeLoadingOverlay():Dynamic {
        return null;
    }

    public function removeSelectedEvent():Dynamic {
        return null;
    }

    public function removeValueUIElement():Dynamic {
        return null;
    }

    public function repositionCharacters():Dynamic {
        return null;
    }

    public function resetBadAppleEffect():Dynamic {
        return null;
    }

    public function resetCharactersToDefaults():Dynamic {
        return null;
    }

    public function resetLuaScripts():Dynamic {
        return null;
    }

    public function restoreCameraState():Dynamic {
        return null;
    }

    public function runDeferredInit():Dynamic {
        return null;
    }

    public function runEventsBetween():Dynamic {
        return null;
    }

    public function runInitialEvents():Dynamic {
        return null;
    }

    public function runNotesBetween():Dynamic {
        return null;
    }

    public function saveCameraState():Dynamic {
        return null;
    }

    public function saveEvents():Dynamic {
        return null;
    }

    public function saveEventsDialog():Dynamic {
        return null;
    }

    public function saveToHistory():Dynamic {
        return null;
    }

    public function scrollToCurrentTimeEvent():Dynamic {
        return null;
    }

    // 官方 674 B：相机缩放两段（f268*0.015 / f268*0.03，门槛 1.35）+ moveCameraSection 三闸 + super
    override function sectionHit():Void {
        if (f260) {
            var cam1:Dynamic = f158;
            if (cam1 != null && untyped cam1.zoom < 1.35) {
                if (f218) {
                    untyped cam1.zoom = f268 * 0.015 + untyped cam1.zoom;
                    var cam2:Dynamic = f160;
                    if (cam2 != null) untyped cam2.zoom = f268 * 0.03 + untyped cam2.zoom;
                }
            }
        }
        if (f490 && !f491 && f_static != null) moveCameraSection();
        super.sectionHit();
    }

    public function setEditorAnimSpeed():Dynamic {
        return null;
    }

    public function setEventUIValues():Dynamic {
        return null;
    }

    public function setPreviewPaused():Dynamic {
        return null;
    }

    public function sortEvents():Dynamic {
        return null;
    }

    public function startLuasForEvent():Dynamic {
        return null;
    }

    public function stopScreenShake():Dynamic {
        return null;
    }

    public function syncConductorTime():Dynamic {
        return null;
    }

    public function syncVocalsToMusic():Dynamic {
        return null;
    }

    public function triggerNoteSing():Dynamic {
        return null;
    }

    public function tryDirectVocalLoad():Dynamic {
        return null;
    }

    public function tryInitMusic():Dynamic {
        return null;
    }

    public function undo():Dynamic {
        return null;
    }

    override function update(elapsed:Float):Void {
    }

    public function updateCharacterAnimations():Dynamic {
        return null;
    }

    public function updateChartEventSprites():Dynamic {
        return null;
    }

    public function updateChartGrid():Dynamic {
        return null;
    }

    public function updateEventList():Dynamic {
        return null;
    }

    public function updateEventTextLabel():Dynamic {
        return null;
    }

    public function updateFadeCamerasFx():Dynamic {
        return null;
    }

    public function updateLoadingMessage():Dynamic {
        return null;
    }

    public function updateScreenShakeFx():Dynamic {
        return null;
    }

    public function updateSelectedEventText():Dynamic {
        return null;
    }

    public function updateSelectedEventUI():Dynamic {
        return null;
    }

    public function updateVortexColor():Dynamic {
        return null;
    }

}