extends Control

# @onready variables connect the code to your nodes
@onready var file_menu: PopupMenu = $VBoxContainer/MenuBar/File
@onready var transform_menu: PopupMenu = $VBoxContainer/MenuBar/Transform
@onready var file_dialog: FileDialog = $FileDialog
@onready var texture_rect: TextureRect = $VBoxContainer/TextureRect

func _ready():
	pass
#	file_dialog.current_dir = OS.get_system_dir(OS.SYSTEM_DIR_PICTURES)

# Handles menu clicks
func _on_menu_item_pressed(id: int):
	match id:
		1: file_dialog.popup_centered()
		2: get_tree().quit()

# Handles the file being chosen
func _on_file_selected(path: String):
	var img = Image.load_from_file(path)
	if img:
		var tex = ImageTexture.create_from_image(img)
		texture_rect.texture = tex
	else:
		push_error("Could not load image at: " + path)
		

func _on_transform_id_pressed(id: int):
		var is_currently_checked = transform_menu.is_item_checked(id)
		var new_state = !is_currently_checked
		transform_menu.set_item_checked(id, new_state)	
		is_currently_checked = transform_menu.is_item_checked(id)
		grayscale(new_state)

func grayscale(gray: bool):
	var target = 1.0 if gray else 0.0
	var mat = texture_rect.material as ShaderMaterial
	if mat:
		var tween = create_tween()
		tween.tween_property(mat, "shader_parameter/intensity", target, 0.4)
		
	
