class_name RetailerManager

#------------------------------------------------------------------------------
# ----> VARIABLES

static var worker : RetailerWorker = RetailerWorker.new();

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE



# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

static func initialize_steam(id : String) -> void:
	LogManager.kernel("Initializing Steam API");
	var res = worker._initialize_steam(id);
	
	if res: LogManager.info("Steam API initialized successfully. User owns the game");
	else:
		LogManager.error("Steam API can't initialize, user does not own the game. EXIT GAME...");
		Kernel.exit(Data.ExitCodes.UNAUTHORIZED);
		
# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
