extends Node2D

@export var enemy_scene: PackedScene

func _on_spawn_timer_timeout():
	var enemy = enemy_scene.instantiate() # Создаем врага из сцены
	var new_follow = PathFollow2D.new()
	new_follow.progress = 0
	$Path2D.add_child(new_follow)
	enemy.init(new_follow) # Передаем ему путь PathFollow2D (?)
	add_child(enemy) # Добавляем на сцену
	
func _ready() -> void:
	$SpawnTimer.timeout.connect(_on_spawn_timer_timeout) # Подключаем сигнал таймера

func _process(_delta: float) -> void:
	pass
