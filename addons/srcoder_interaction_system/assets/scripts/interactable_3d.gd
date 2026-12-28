extends Area3D
class_name Interactable3D

signal focused
signal unfocused
signal interacted

# the Mesh to display when focussed
@export var focus_mesh : MeshInstance3D = null
#the color of the outline mesh
@export var outline_color : Color = Color(1, 1, 1, 1)


func _ready() -> void:
	if focus_mesh:
		focus_mesh.visible = false
		#make sure the material_override exists
		if not focus_mesh.material_override:
			focus_mesh.material_override = StandardMaterial3D.new()
			#make it unshaded
			focus_mesh.material_override.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		#set the outline color
		focus_mesh.material_override.albedo_color = outline_color
		#set the collision layer to 5
		collision_layer = 1 << 4

func focus() -> void:
	print("Focused on: ", self)
	if focus_mesh:
		focus_mesh.visible = true
	emit_signal("focused")


func unfocus() -> void:
	print("Unfocused from: ", self)
	if focus_mesh:
		focus_mesh.visible = false
	emit_signal("unfocused")


func interact() -> void:
	print("Interacted with: ", self)
	emit_signal("interacted")
