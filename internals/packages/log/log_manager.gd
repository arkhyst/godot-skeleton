class_name LogManager

#------------------------------------------------------------------------------
# ----> VARIABLES

static var worker : LogWorker = LogWorker.new();

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE



# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

static func kernel(s : String) -> void:
	worker.log_text(s, "KERNEL", Color.VIOLET, Color.BLUE_VIOLET);

static func info(s : String) -> void:
	worker.log_text(s, "INFO", Color.CORNFLOWER_BLUE, Color.ROYAL_BLUE);

static func game(s : String) -> void:
	worker.log_text(s, "GAME", Color.GOLD, Color.DARK_GOLDENROD);

static func error(s : String) -> void:
	worker.log_error(s);

static func debug(s : String) -> void:
	if Data.DEBUG: worker.log_text(s, "DEBUG", Color.GREEN, Color.LIGHT_GREEN);

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
