extends Node2D
## "Варп": объекты из группы "wrappable", вылетевшие за край видимой
## области камеры, появляются с противоположной стороны.

## Камера, чья видимая область задаёт границы арены
@export var camera: Camera2D
## Насколько объект уходит за край, прежде чем перенестись (в пикселях мира)
@export var margin: float = 25.0
## Имя группы объектов, которые переносятся
@export var group_name: StringName = &"wrappable"


func _ready() -> void:
	# Выполняться после всех обычных узлов (у них приоритет 0),
	# чтобы переносить объекты, когда они уже сдвинулись в этом кадре.
	process_physics_priority = 100


func _physics_process(_delta: float) -> void:
	var r := _get_camera_rect().grow(margin)

	for node in get_tree().get_nodes_in_group(group_name):
		var body := node as Node2D
		if body == null:
			continue

		var p := body.global_position
		var wrapped := Vector2(
			wrapf(p.x, r.position.x, r.end.x),
			wrapf(p.y, r.position.y, r.end.y)
		)
		if wrapped != p:
			body.global_position = wrapped
			# Без этого при включённой интерполяции физики объект
			# "проезжал" бы через весь экран за один кадр.
			body.reset_physics_interpolation()


## Прямоугольник мира, который сейчас видит камера.
func _get_camera_rect() -> Rect2:
	var size := get_viewport_rect().size / camera.zoom
	var center := camera.get_screen_center_position()
	return Rect2(center - size / 2.0, size)
