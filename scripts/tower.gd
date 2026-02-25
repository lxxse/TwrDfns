extends Node2D

@export var damage := 1
@export var attack_range := 150
@export var bullet_scene: PackedScene

var enemies_in_range: Array[Node2D] = []

func _ready() -> void:
	$RangeArea.body_entered.connect(_on_enemy_entered)
	$RangeArea.body_exited.connect(_on_enemy_exited)
	
	$ShootTimer.timeout.connect(_on_shoot_timer_timeout)
	
	($RangeArea/CollisionShape2D.shape as CircleShape2D).radius = attack_range

func _process(_delta: float) -> void:
	pass

func _on_enemy_entered(body: Node2D): 
	if body.is_in_group("enemies"): # Проверяем входящее тело на наличие в группе ЭНЕМИС
		enemies_in_range.append(body) # Добавляем в массив ВРАГИ В РАДИУСЕ
		
func _on_enemy_exited(body: Node2D):
	enemies_in_range.erase(body) # Вышел за ренж - удалили из массива
	
func _on_shoot_timer_timeout():
	if enemies_in_range.size() == 0:
		return
	var closest_enemy = null
	var closest_distance = INF
	
	for enemy in enemies_in_range:
		if not is_instance_valid(enemy): # Враг мог умереть
			continue
		var dist = global_position.distance_to(enemy.global_position)
		if dist < closest_distance:
			closest_distance = dist
			closest_enemy = enemy
	if closest_enemy:
		shoot(closest_enemy)
		
func shoot(target: Node2D):
	if not bullet_scene:
		print("Ватафаа...")
		return
		
	var bullet = bullet_scene.instantiate()
	bullet.init(target, damage)
	bullet.global_position = global_position # старт с башни (?)
	get_tree().current_scene.add_child(bullet)
