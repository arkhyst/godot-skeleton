class_name SceneManager

#------------------------------------------------------------------------------
# ----> VARIABLES

static var worker : SceneWorker = SceneWorker.new();

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

static func link_references() -> void:
	LogManager.kernel("Linking scene node references");
	worker._link_references();

static func fill_stack() -> void:
	if not worker.filled:
		LogManager.kernel("Initializing preloaded packed scenes");
		worker._fill_stack();
	else:
		LogManager.error("Could not fill packed scenes stack, already full");

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

static func get_reference(t : Data.SceneReference) -> Node2D:
	return worker.references.get(t, null);

static func change_scene(t : Data.SceneIndex) -> void:
	if not worker.filled: LogManager.error("Tried accessing scene stack without filling stack first!");
	if worker.scene_stack.has(t):
		LogManager.info("Changing scene to %s" % Data.str_scene_index(t));
		var twn = Kernel.BASE.create_tween();
		twn.tween_callback(worker.toggle_fade.bind(0.5, true));
		twn.tween_callback(worker.change_scene.bind(t)).set_delay(0.5);
		twn.tween_callback(worker.toggle_fade.bind(0.5, false)).set_delay(0.5);
	else:
		LogManager.error("Could not change scene, index not valid");
		var twn = Kernel.BASE.create_tween();
		twn.tween_callback(worker.toggle_fade.bind(0.5, true));
		twn.tween_callback(worker.change_scene.bind(Data.SceneIndex.NONE)).set_delay(0.5);
		LogManager.info("Removed any active scenes");

static func get_packed_node(t : Data.NodeIndex) -> Node2D:
	if not worker.filled: LogManager.error("Tried accessing scene stack without filling stack first!");
	return worker.get_packed_node(t);

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
