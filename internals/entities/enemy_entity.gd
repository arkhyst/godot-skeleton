class_name EnemyEntity extends Record

#------------------------------------------------------------------------------
# ----> VARIABLES

var template : EnemyTemplate;
var health : int = 0;

# VARIABLES <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> CORE

func _init(t : Data.EnemyType) -> void:
	template = ResourceManager.get_enemy_template(t);
	health = template.base_health;

func _parse_data() -> Dictionary:
	return {
		"type": template.type,
		"health": health
	}

static func _parse_object(d : Dictionary) -> EnemyEntity:
	var obj : EnemyEntity = EnemyEntity.new(d.get("type", Data.EnemyType.NONE));
	obj.health = d.get("health", 0);
	
	return obj;

# CORE <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> METHODS



# METHODS <----
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# ----> SIGNALS



# SIGNALS <----
#------------------------------------------------------------------------------
