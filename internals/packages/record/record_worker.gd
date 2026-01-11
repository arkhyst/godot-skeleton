class_name RecordWorker

#------------------------------------------------------------------------------
# ----> VARIABLES



# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

func _init() -> void:
	pass


# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

func has_file(n : String) -> bool:
	return FileAccess.file_exists("user://%s" % n);

func load_file(n : String) -> Dictionary:
	var file = FileAccess.open("user://%s" % n, FileAccess.READ);
	if is_instance_valid(file):
		return file.get_var(true);
	else:
		return {};

func save_file(n : String, o : Record) -> bool:
	var file = FileAccess.open("user://%s" % n, FileAccess.WRITE);
	if is_instance_valid(file):
		file.store_var(o._parse_data());
		return true;
	else:
		return false;

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
