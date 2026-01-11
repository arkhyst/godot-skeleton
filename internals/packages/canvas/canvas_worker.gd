class_name CanvasWorker

#------------------------------------------------------------------------------
# ----> VARIABLES

var filled : bool = false;

var references : Dictionary[Data.CanvasReference, Control];
var canvas_stack : Dictionary[Data.CanvasIndex, PackedScene];

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

func _init() -> void:
	pass

func _link_references() -> void:
	var base = Kernel.BASE.get_node("CanvasLayer/Canvas");
	references[Data.CanvasReference.CANVAS] = base;
	
	references[Data.CanvasReference.OVER] = Kernel.BASE.get_node("CanvasLayer/Over");

func _fill_stack() -> void:
	canvas_stack[Data.CanvasIndex.TEST_BUTTON] = load("res://nodes/canvas/test_button.tscn");
	
	filled = true;

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

func get_packed_node(t : Data.CanvasIndex) -> Control:
	if canvas_stack.has(t): return canvas_stack.get(t).instantiate();
	else: return null;
	
# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
