class_name CanvasManager

#------------------------------------------------------------------------------
# ----> VARIABLES

static var worker : CanvasWorker = CanvasWorker.new();

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

static func link_references() -> void:
	LogManager.kernel("Linking canvas node references");
	worker._link_references();
	
static func fill_stack() -> void:
	if not worker.filled:
		LogManager.kernel("Initializing preloaded canvas nodes");
		worker._fill_stack();
	else:
		LogManager.error("Could not fill canvas nodes stack, already full");

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

static func get_reference(t : Data.CanvasReference) -> Control:
	return worker.references.get(t, null);
	
static func get_packed_node(t : Data.CanvasIndex) -> Control:
	if not worker.filled: LogManager.error("Tried accessing canvas stack without filling stack first!");
	return worker.get_packed_node(t);

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
