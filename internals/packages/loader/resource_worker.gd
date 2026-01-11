class_name ResourceWorker

#------------------------------------------------------------------------------
# ----> VARIABLES

var filled : bool = false;
var stack : Dictionary[Data.ResourceIndex, Dictionary];
var pointers : Dictionary[Data.ResourceIndex, Dictionary];

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

func _init() -> void:
	pass

func _init_pointers() -> void:
	pointers[Data.ResourceIndex.ENEMIES] = {
		Data.EnemyType.MINION: "res://resources/enemies/minion.tres"
	}

func _dump_to_stack() -> void:
	for section in pointers:
		stack[section] = {};
		for key in pointers[section]:
			stack[section][key] = load(pointers[section][key]);
	
	filled = true;

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

func has_res(s : Data.ResourceIndex, i : int) -> bool:
	return stack.has(s) and stack[s].has(i);

func get_res(s : Data.ResourceIndex, i : int) -> Resource:
	if has_res(s, i):
		return stack[s][i];
	elif pointers.has(s) and pointers[s].has(i):
		var res : Resource = load(pointers[s][i]);
		return res;
	
	return null;

func dump_res(s : Data.ResourceIndex, i : int, r : Resource) -> void:
	if not has_res(s, i):
		if not stack.has(s): stack[s] = {};
		stack[s][i] = r;
		
# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
