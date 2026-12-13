extends Area2D

## Скорость пули (px/сек)
@export var speed: float = 1200.0
## Сколько секунд пуля живёт, потом удаляется
@export var lifetime: float = 1.5


func _ready() -> void:
	get_tree().create_timer(lifetime).timeout.connect(queue_free)


func _physics_process(delta: float) -> void:
	position += Vector2.RIGHT.rotated(rotation) * speed * delta
