class_name Lock extends Area2D
# Responsible for the level-side effects of guesses in the code input UI.

@export var lock_code: Array[int]

signal initiateLockUI(lock: Lock)

var locked: bool = true
var player_in_range: bool = false

func _ready() -> void:
	if len(lock_code) != 4:
		push_error("Codes need four digits!")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("a") and player_in_range:
		initiateLockUI.emit(self)

func try_unlock(attempted_code: Array[int]):
	if attempted_code == lock_code :
		return true
	else: 
		return false

#func failed_unlock():
	#play sad sound
	#pass

func successful_unlock():
	$LockSmallClosed.hide()
	$LockSmallOpen.show()
	#activate something in the world

func _on_area_entered(_area: Area2D) -> void:
	player_in_range = true

func _on_area_exited(_area: Area2D) -> void:
	player_in_range = false
