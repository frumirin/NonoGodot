extends GridContainer


func _ready() -> void:
	get_window().size = Vector2i(1000, 850)
	# Access to the example grid
	var logo_godot_text = FileAccess.get_file_as_string("res://addons/NonoGodot/examples/godot_logo.txt")
	var logo_godot_grid = JSON.parse_string(logo_godot_text)
	# Gets the example grid's clues
	var logo_godot_clues = NonoGodotClues.get_grid_clues(logo_godot_grid)
	columns = logo_godot_grid[0].size() + 1
	# Adds corner to implement clue lines
	var corner_label = Label.new()
	add_child(corner_label)
	# Assigns the columns' clues to the label
	for list in logo_godot_clues["columns"]:
		var c_label = Label.new()
		var clues = list.map(func(n): return str(n))
		c_label.text = "\n".join(clues)
		c_label.size_flags_vertical = Control.SIZE_FILL
		c_label.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
		add_child(c_label)
	for line in logo_godot_grid:
		var r_label = Label.new()
		var clues = NonoGodotClues.get_line_clues(line).map(func(n):return str(n))
		r_label.text = " ".join(clues)
		r_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		add_child(r_label)
		for cell in line:
			var square = ColorRect.new()
			square.custom_minimum_size = Vector2(24, 24)
			if cell == 1:
				square.color = Color.WHITE
			elif cell == 0:
				square.color = Color.BLACK
			add_child(square)

func _process(delta: float) -> void:
	pass
