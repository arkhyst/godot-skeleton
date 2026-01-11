class_name Kernel extends Node2D

#------------------------------------------------------------------------------
# ----> VARIABLES

static var BASE : Node2D;

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

func _ready() -> void:
	LogManager.kernel("Starting up...");
	BASE = get_node(".");
	
	CanvasManager.link_references();
	SceneManager.link_references();
	
	ResourceManager.fill_stack();
	CanvasManager.fill_stack();
	SceneManager.fill_stack();
	
	# Use this manager to setup Steam API, itch.io...
	#RetailerManager.initialize_steam("A");
	
	initialize_game();
	
func _process(_d: float) -> void:
	pass

static func exit(c : Data.ExitCodes) -> void:
	BASE.get_tree().quit(c);

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

func initialize_game() -> void:
	LogManager.kernel("Initializing game...");
	Data.game_runtime = RecordManager.load_game();
	
	# Initial scene, main menu, etc...

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
