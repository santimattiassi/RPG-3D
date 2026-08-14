extends CharacterBody3D

var health := 3

@onready var mesh: MeshInstance3D = $MeshInstance3D


func _ready() -> void:
	print("SLIME CARGADO")


func take_damage(amount: int) -> void:
	health -= amount
	print("Slime HP:", health)

	await _show_damage_feedback()

	if health <= 0:
		print("Slime muerto")
		queue_free()


func _show_damage_feedback() -> void:
	var previous_material: Material = mesh.material_override
	var damage_material := StandardMaterial3D.new()
	damage_material.albedo_color = Color(1.0, 0.15, 0.15)

	mesh.material_override = damage_material
	await get_tree().create_timer(0.12).timeout

	if is_instance_valid(mesh):
		mesh.material_override = previous_material
