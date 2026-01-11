class_name RecordManager

#------------------------------------------------------------------------------
# ----> VARIABLES

static var worker : RecordWorker = RecordWorker.new();

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE



# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

static func load_game() -> GameRuntime:
	LogManager.info("Reading GameRuntime from file game.save");
	return GameRuntime._parse_object(worker.load_file("game.save"));

static func save_game(r : GameRuntime) -> bool:
	LogManager.info("Writing GameRuntime into game.save");
	return worker.save_file("game.save", r);

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
