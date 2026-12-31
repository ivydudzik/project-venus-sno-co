extends CanvasLayer

@export var locks: Array[Lock] 
@export var sliders: Array[HSlider]

var current_lock: Lock = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for eachlock in locks:
		eachlock.initiateLockUI.connect(initiate)

func initiate(lock: Lock):
	current_lock = lock
	show()

func close():
	current_lock = null
	hide()

func _on_validate_button_pressed() -> void:
	if current_lock.try_unlock([sliders[0].value, sliders[1].value,sliders[2].value,sliders[3].value,]):
		current_lock.successful_unlock()
		#success indicator animation
		close()
	else:
		#fail indicator animation
		clear_sliders()
		#pass

func _on_clear_button_pressed() -> void:
	clear_sliders()

func clear_sliders():
	for slider: HSlider in sliders:
		slider.value = 0


func _on_escape_button_pressed() -> void:
	close()
