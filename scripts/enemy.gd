extends CharacterBody2D

@export var speed := 150 
@export var health := 3
var path_follow: PathFollow2D # ссылка на узел пути 
var is_ready := false # статус готовности к отправке моба

# создали переменную follow_node в условии, которая принимает тип PathFollow2D.
# follow_node будет присваиваться path_follow для того, чтобы энеми нашел куда идти
func init(follow_node: PathFollow2D): 
	path_follow = follow_node
	is_ready = true
	global_position = path_follow.global_position # телепортируем в начало пути
	
# Добавляем врага в группу enemies чтобы башни отслеживали всех врагов через эту группу	
func _ready() -> void:
	add_to_group("enemies")
	# добавляем коллизию между врагами
	set_collision_layer_value(1, true)  # враги на слое 1
	set_collision_mask_value(1, true)   # видят других врагов на слое 1
	
func _physics_process(delta: float) -> void:
	if not path_follow or not is_ready: # проверяем есть ли путь и готов ли моб. Если нет - выходим из функции
		return
	
	# Двигаем PathFollow2D
	path_follow.progress += speed * delta
	
	# Получаем новую целевую позицию
	var target_pos = path_follow.global_position
	
	# Двигаем врага физикой к цели
	var direction = (target_pos - global_position).normalized()
	velocity = direction * speed
	move_and_slide()
	
	if path_follow.progress_ratio >= 0.99: 
		if path_follow:
			path_follow.queue_free()
		queue_free() # Если дошел до конца, то удаляется
		
func _exit_tree() -> void:
	if path_follow:
		path_follow.queue_free()
		
func hit(damage: int):
	health -= damage
	if health <= 0:
		if path_follow:
			path_follow.queue_free()
		queue_free()
