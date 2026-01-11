class_name ResourceManager

#------------------------------------------------------------------------------
# ----> VARIABLES

static var worker : ResourceWorker = ResourceWorker.new();

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

static func fill_stack(lazy_mode : bool = false) -> void:
	if not worker.filled:
		LogManager.kernel("Initializing resources pointers");
		worker._init_pointers();
		if not lazy_mode:
			LogManager.kernel("Dumping resources to memory");
			worker._dump_to_stack();
	else:
		LogManager.error("Could not fill resource stack, already full");

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS

static func get_enemy_template(t : Data.EnemyType) -> EnemyTemplate:
	var res : EnemyTemplate = worker.get_res(Data.ResourceIndex.ENEMIES, t);
	if not worker.has_res(Data.ResourceIndex.ENEMIES, t):
		LogManager.info("Dumping %s template resource to stack" % Data.str_enemy_type(t));
		worker.dump_res(Data.ResourceIndex.ENEMIES, t, res);
		
	return res;

# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
