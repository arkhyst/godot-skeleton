class_name ButtonV2 extends Button

#------------------------------------------------------------------------------
# ----> VARIABLES

@export_group("Callback")
@export_enum("OrphanCallbacks") var manager = 0;
@export var func_name : String;
@export var btn_as_arg : bool;
@export var func_args : Array;

@export_group("Feedback")
@export var helper_text : String;

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

func _ready() -> void:
	pass

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

func enable() -> void:
	modulate = Color.WHITE;
	disabled = false;

func disable() -> void:
	modulate = Color.DIM_GRAY;
	disabled = true;

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS

func _on_button_up() -> void:
	if not func_name.is_empty():
		var callable : Callable;
		match manager:
			0: callable = Callable(OrphanCallbacks, func_name);
		
		var args : Array = [];
		if btn_as_arg: args.push_back(self);
		args.append_array(func_args);

		if callable.is_valid(): callable.callv(args);

# SIGNALS <----
#------------------------------------------------------------------------------
