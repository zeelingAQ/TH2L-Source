package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DiscordClient {
    // ---- 字段（成员表实证，1 个）----
    public var clientID:Dynamic;

    // @ref psych.Discord.shutdown  相似度 0.53（语义参考，非原始实现）
    // @ref psych.Discord.shutdown  相似度 0.53（语义参考，非原始实现）
    public function __default_shutdown():Dynamic {
        // @asm 0x1410b13e0  (官方  行 56)
        throw new haxe.Exception("TODO backend.DiscordClient.__default_shutdown");
    }
    public static function addLuaCallbacks(lua:State)
    	{
    		Lua_helper.add_callback(lua, "changeDiscordPresence", changePresence);
    		Lua_helper.add_callback(lua, "changeDiscordClientID", function(?newID:String) {
    			if(newID == null) newID = _defaultID;
    			clientID = newID;
    		});
    	}
    // @ref 无相近实现，需按调用点重建
    // @ref 无相近实现，需按调用点重建
    public function boot():Dynamic {
        // @asm 0x1410b09c0  (官方  行 30)
        throw new haxe.Exception("TODO backend.DiscordClient.boot");
    }
    public static function changePresence(details:String = 'In the Menus', ?state:String, ?smallImageKey:String, ?hasStartTimestamp:Bool, ?endTimestamp:Float, largeImageKey:String = 'icon')
    	{
    		var startTimestamp:Float = 0;
    		if (hasStartTimestamp) startTimestamp = Date.now().getTime();
    		if (endTimestamp > 0) endTimestamp = startTimestamp + endTimestamp;

    		presence.state = state;
    		presence.details = details;
    		presence.smallImageKey = smallImageKey;
    		presence.largeImageKey = largeImageKey;
    		presence.largeImageText = "Engine Version: " + states.MainMenuState.psychEngineVersion;
    		// Obtained times are in milliseconds so they are divided so Discord can use it
    		presence.startTimestamp = Std.int(startTimestamp / 1000);
    		presence.endTimestamp = Std.int(endTimestamp / 1000);
    		updatePresence();

    		//trace('Discord RPC Updated. Arguments: $details, $state, $smallImageKey, $hasStartTimestamp, $endTimestamp, $largeImageKey');
    	}
    public static function check()
    	{
    		if(ClientPrefs.data.discordRPC) initialize();
    		else if(isInitialized) shutdown();
    	}
    public static function initialize()
    	{
    		var discordHandlers:DiscordEventHandlers = DiscordEventHandlers.create();
    		discordHandlers.ready = cpp.Function.fromStaticFunction(onReady);
    		discordHandlers.disconnected = cpp.Function.fromStaticFunction(onDisconnected);
    		discordHandlers.errored = cpp.Function.fromStaticFunction(onError);
    		Discord.Initialize(clientID, cpp.RawPointer.addressOf(discordHandlers), 1, null);

    		if(!isInitialized) trace("Discord Client initialized");

    		if (__thread == null)
    		{
    			__thread = Thread.create(() ->
    			{
    				while (true)
    				{
    					if (isInitialized)
    					{
    						#if DISCORD_DISABLE_IO_THREAD
    						Discord.UpdateConnection();
    						#end
    						Discord.RunCallbacks();
    					}

    					// Wait 1 second until the next loop...
    					Sys.sleep(1.0);
    				}
    			});
    		}
    		isInitialized = true;
    	}
    public static function loadModRPC()
    	{
    		var pack:Dynamic = Mods.getPack();
    		if(pack != null && pack.discordRPC != null && pack.discordRPC != clientID)
    		{
    			clientID = pack.discordRPC;
    			//trace('Changing clientID! $clientID, $_defaultID');
    		}
    	}
    private static function onDisconnected(errorCode:Int, message:cpp.ConstCharStar):Void
    	{
    		trace('Discord: Disconnected ($errorCode: ${cast(message, String)})');
    	}
    private static function onError(errorCode:Int, message:cpp.ConstCharStar):Void
    	{
    		trace('Discord: Error ($errorCode: ${cast(message, String)})');
    	}
    private static function onReady(request:cpp.RawConstPointer<DiscordUser>):Void
    	{
    		final user = cast (request[0].username, String);
    		final discriminator = cast (request[0].discriminator, String);

    		var message = '(Discord) Connected to User ';
    		if (discriminator != '0') //Old discriminators
    			message += '($user#$discriminator)';
    		else //New Discord IDs/Discriminator system
    			message += '($user)';

    		trace(message);
    		changePresence();
    	}
    public static function prepare()
    	{
    		if (!isInitialized && ClientPrefs.data.discordRPC)
    			initialize();

    		Application.current.window.onClose.add(function() {
    			if(isInitialized) shutdown();
    		});
    	}
    inline public static function resetClientID()
    	{
    		clientID = _defaultID;
    	}
    private static function set_clientID(newID:String)
    	{
    		var change:Bool = (clientID != newID);
    		clientID = newID;

    		if(change && isInitialized)
    		{
    			shutdown();
    			initialize();
    			updatePresence();
    		}
    		return newID;
    	}
    public static function updatePresence()
    	{
    		Discord.UpdatePresence(cpp.RawConstPointer.addressOf(presence.__presence));
    	}
}
