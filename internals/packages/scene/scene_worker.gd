class_name SceneWorker

#------------------------------------------------------------------------------
# ----> VARIABLES

var filled : bool = false;
var active_scene : Data.SceneIndex = Data.SceneIndex.NONE;

var references : Dictionary[Data.SceneReference, Node2D];
var scene_stack : Dictionary[Data.SceneIndex, PackedScene];
var node_stack : Dictionary[Data.NodeIndex, PackedScene];

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

func _init() -> void:
	pass
	
func _link_references() -> void:
	var base = Kernel.BASE.get_node("Scene");
	references[Data.SceneReference.SCENE] = base;

func _fill_stack() -> void:
	scene_stack[Data.SceneIndex.LEVEL] = load("res://nodes/scenes/level_scene.tscn");
	
	node_stack[Data.NodeIndex.ENEMY] = load("res://nodes/packages/level/enemy_node.tscn");
	
	filled = true;

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

func get_packed_scene(t : Data.SceneIndex) -> Node2D:
	if scene_stack.has(t): return scene_stack.get(t).instantiate();
	else: return null;

func get_packed_node(t : Data.NodeIndex) -> Node2D:
	if node_stack.has(t): return node_stack.get(t).instantiate();
	else: return null;

func toggle_fade(t : float, h : bool) -> void:
	var node = CanvasManager.get_reference(Data.CanvasReference.OVER);
	var twn = node.create_tween().set_trans(Tween.TRANS_SINE);
	twn.tween_property(node, "modulate:a", 1 if h else 0, t);

func change_scene(t : Data.SceneIndex) -> void:
	var node = references.get(Data.SceneReference.SCENE, null);
	for n in node.get_children(): n.queue_free();
	if scene_stack.has(t): node.add_child(get_packed_scene(t));
	active_scene = t;
		
# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
