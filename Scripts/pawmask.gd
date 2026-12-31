extends ColorRect

@export var paw_slider: HSlider

func _ready() -> void:
	set_mask_size(int(paw_slider.value))

func _process(_delta: float) -> void:
	set_mask_size(int(paw_slider.value))

func set_mask_size(value: int):
	match value:
		0:
			size.x = 0
		1:
			size.x = 3
		2:
			size.x = 6
		3:
			size.x = 9
		4:
			size.x = 12
		5:
			size.x = 15
