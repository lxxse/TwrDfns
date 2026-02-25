extends Area2D

@export var speed := 300
@export var damage := 1
var target: Node2D

func init(target_enemy: Node2D, damage_value: int):
	target = target_enemy
	damage = damage_value
	
	
	
func _ready() -> void:
	$LifeTimer.timeout.connect(queue_free) # таймер самоуничтожения, если никого не нашла (??)
	$LifeTimer.start()


func _physics_process(_delta):
	if not target or not is_instance_valid(target):
		queue_free() # Цель пропала - удаляем пулю
		return
		
	var direction = (target.global_position - global_position).normalized()
	global_position += direction * speed * _delta
	if global_position.distance_to(target.global_position) < 10:
		hit_target()
		
func hit_target():
	if target and is_instance_valid(target):
		target.hit(damage) # метод в enemy
	queue_free()
