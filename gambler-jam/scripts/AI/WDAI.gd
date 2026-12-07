extends Node
class_name WDAI

#stores weights
var dir_vects: Dictionary = {}
@onready var AI: CharacterBody2D = owner

@export var vector_amount: int = 16
@export var render_length: float = 60.0
@export var detection_area: Area2D
@export var defualt_value: float
@export var render_lines: bool
@export var opposite_effect: float = 0.5

#weights
@export var group_configs: Dictionary = {
	"PLAYER": {
		"weight": 1.0,
		"max_consideration_distance": 300.0,
	},
	"ENEMY": {
		"weight": -1.0,
		"max_consideration_distance": 500.0,
	},
}

var _dirs: Array[Vector2] = []
var _lines: Array[Line2D] = []


func _ready() -> void:
	var steps: float = 360.0/vector_amount
	for i in range(vector_amount):
		var angle_in_rad = deg_to_rad(i * steps)
		var dir_vec: Vector2 = Vector2.from_angle(angle_in_rad)
		dir_vects[dir_vec] = defualt_value
		_dirs.append(dir_vec)
		
		var line = Line2D.new()
		line.name = "line" + str(i)
		line.width = 2.0
		line.add_point(Vector2.ZERO)
		line.add_point(Vector2.ZERO)
		add_child(line)
		_lines.append(line)

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if !AI:
		return
		
	for dir: Vector2 in _dirs:
		dir_vects[dir] = defualt_value
	
	var canidates: Array[Node2D] = get_canidates()
	for obj: Node2D in canidates:
		if !obj or obj == AI or !is_instance_valid(obj):
			continue
		
		var vec_to_obj: Vector2 = get_vec_to_obj(obj)
		var distance: float = vec_to_obj.length()
		if vec_to_obj.is_zero_approx():
			continue
		
		var weight: float = get_obj_weight(obj, distance)
		if is_zero_approx(weight):
			continue
	
		
		var dir_to_obj: Vector2 = vec_to_obj.normalized()
		apply_weight(dir_to_obj, weight)
	
	clamp_all()
	if render_lines:
		render()

func apply_weight(dir_to_obj: Vector2, weight: float) -> void:
	for dir: Vector2 in _dirs:
		var dot_product: float = dir.dot(dir_to_obj)
		var t: float = clampf((dot_product + 1.0) * 0.5, 0.0, 1.0)
		var factor: float = lerpf(-opposite_effect, 1.0, t)

		if weight >= 0.0:
			dir_vects[dir] = float(dir_vects[dir]) + factor * weight
		else:
			if dot_product > 0.0:
				dir_vects[dir] = float(dir_vects[dir]) - dot_product * absf(weight)

func clamp_all() -> void:
	for dir: Vector2 in _dirs:
		dir_vects[dir] = clampf(dir_vects[dir], -1.0, 1.0)

func get_obj_weight(obj: Node2D, distance: float) -> float:
	var total_weight: float = 0.0
	print("Candidate: ", obj.name, " groups: ", obj.get_groups(), " dist: ", distance, " max_dist: ", group_configs.get("ENEMY", {}).get("max_consideration_distance"))
	for group_name: StringName in obj.get_groups():
		var key: String = String(group_name)
		
		if !group_configs.has(key):
			continue
		
		var config: Dictionary = group_configs[key]
		var max_dist: float = float(config.get("max_consideration_distance", INF))
		
		if distance > max_dist:
			continue
		
		var weight: float = float(config.get("weight",0.0))
		total_weight += weight
		
	return total_weight

func get_vec_to_obj(obj: Node2D) -> Vector2:
	return obj.global_position - AI.global_position

func get_canidates() -> Array[Node2D]:
	var results: Array[Node2D]
	if !detection_area:
		return results
	
	for body: Node2D in detection_area.get_overlapping_bodies():
		results.append(body)
	
	for area: Area2D in detection_area.get_overlapping_areas():
		results.append(area)
	
	return results

func render():
	
	if !AI or !is_instance_valid(AI):
		return
	
	var origin = AI.global_position
	for i in range(_lines.size()):
		var dir: Vector2 = _dirs[i]
		var line: Line2D = _lines[i]
		var val: float = float(dir_vects.get(dir,0.0))
		
		var length_f: float = clampf(absf(val), 0.0, 1.0)
		
		line.set_point_position(0, origin)
		line.set_point_position(1, origin + dir * render_length * length_f)
		if val >= 0.0:
			line.default_color = Color.GREEN
		else:
			line.default_color = Color.RED
			
func get_desired_vector() -> Vector2:
	if _dirs.is_empty():
		return Vector2.ZERO
	
	var best_dir: Vector2 = _dirs[0]
	var best_score: float = float(dir_vects.get(best_dir, -INF))
	
	for dir: Vector2 in _dirs:
		var score: float = float(dir_vects.get(dir, -INF))
		if score > best_score:
			best_score = score
			best_dir = dir
	
	return best_dir
