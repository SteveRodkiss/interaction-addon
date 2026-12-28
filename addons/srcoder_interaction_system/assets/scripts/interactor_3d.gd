extends RayCast3D
class_name Interactor3D


# the currnet collider so we can trigger only when the current collider changes
var current_collider : Interactable3D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#make sure it is only using layer 5 as a mask
	collision_mask = 1 << 4


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var collider = get_collider() as Interactable3D
	if collider != current_collider:
		if current_collider:
			current_collider.unfocus()
		if collider:
			print("Colliding with: ", collider)
			collider.focus()
	current_collider = collider


#check input for the "interact" button being pressed and if there is a current collider, run interact on it
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and current_collider:
		current_collider.interact()
