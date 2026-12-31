class_name NonoGodotGenerator

## This generates a nonogram given its proportions, and generates a random seed if not provided with one.
## It returns a dict with the grid data and the seed that was used.
## Same seed will produce the same nonogram.
## Difficulty should be added by adjusting the density of filled cells.
static func generate_nonogram(width, height, puzzle_seed = -1):
	if puzzle_seed == -1:
		puzzle_seed = randi()
	var rng = RandomNumberGenerator.new()
	rng.seed = puzzle_seed
	var grid = []
	for row in height:
		var row_list = []
		for column in width:
			var cell = rng.randf()
			if cell < 0.6:
				cell = 1
			else:
				cell = 0
			row_list.append(cell)
		grid.append(row_list)
	var final_nonogram = {"grid": grid, "seed": puzzle_seed}
	return final_nonogram
