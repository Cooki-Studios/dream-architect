extends ColorRect
# https://godotshaders.com/shader/2d-controlled-shine-highlight-with-angle-adjustment/


@onready var player_cam: Camera2D = get_node("/root/Game/Control/SubViewportContainer/SubViewport/Main/Player/Camera2D")


func update_shine() -> void:
	if player_cam:
		var offset := player_cam.get_screen_center_position()
		offset /= 100.0
		
		(material as ShaderMaterial).set_shader_parameter("x_offset", -offset.x)
		(material as ShaderMaterial).set_shader_parameter("y_offset", offset.y)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_shine()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	update_shine()
