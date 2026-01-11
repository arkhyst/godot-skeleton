class_name Data 

#------------------------------------------------------------------------------
# ----> ENUMERATORS

enum Stage {
	PROTOTYPE,
	DEV,
	BETA,
	RELEASE
}

enum ExitCodes {
	QUIT = 0,
	GENERIC_ERROR = 1,
	UNAUTHORIZED = 2
}

enum CanvasReference {
	CANVAS,
	OVER,
}

enum SceneReference {
	SCENE,
}

enum ConstantIndex {
	NOT_ASSIGNED = -99
}

enum ResourceIndex {
	NONE,
	ENEMIES
}

enum CanvasIndex {
	NONE,
	TEST_BUTTON
}

enum SceneIndex {
	NONE,
	LEVEL
}

enum NodeIndex {
	NONE,
	ENEMY
}

# ENUMERATORS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> TYPES

enum EnemyType {
	NONE,
	MINION
}

# TYPES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CONSTANTS

const DEBUG = true; # FALSE IN PROD!!!
const STAGE = Stage.PROTOTYPE;

# CONSTANTS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> RUNTIMES

static var game_runtime : GameRuntime;

# RUNTIMES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> TRANSLATE

static func str_scene_index(t : SceneIndex) -> String:
	match(t):
		SceneIndex.LEVEL: return "Level";
		_: return "None";

static func str_node_index(t : NodeIndex) -> String:
	match(t):
		NodeIndex.ENEMY: return "Enemy";
		_: return "None";

static func str_enemy_type(t : EnemyType) -> String:
	match(t):
		EnemyType.MINION: return "Minion";
		_: return "None";

# TRANSLATE <----
#------------------------------------------------------------------------------
