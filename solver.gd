class_name NonoGodotSolver

## Determines the possibility of the state of each cell on a line.
## It blindly decides based on the clues and space received
## whether it is sure that a filled cell exists in each spot.
## Returns its prediction of the line with 1 (filled), 0 (blank) or -1 (unsure)
## TO BE ADDED: way to use the data it already knows to be true to make better judgments.
static func line_solver(clues, size, known = []):
	var total_block_count = 0
	for clue in clues:
		total_block_count += clue
	var line_prediction = []
	if known.is_empty():
		line_prediction.resize(size)
		line_prediction.fill(-1)
	else:
		line_prediction = known.duplicate()
	for i in clues.size():
		var accumulator = 0
		var starter_cell = 0
		for j in clues.size():
			if j != i: 
				accumulator += clues[j] + 1
			if j < i:
				starter_cell += clues[j] + 1
		var empty_cells = size - accumulator
		var top_edge = range(starter_cell, starter_cell + clues[i])
		var bot_edge = range(starter_cell + empty_cells - clues[i], starter_cell + empty_cells)
		for x in top_edge:
			if x in bot_edge:
				line_prediction[x] = 1
	if line_prediction.count(1) == total_block_count:
		line_prediction = line_prediction.map(func(n): return 0 if n == -1 else n)
	
	return line_prediction


static func grid_solver(grid):
	return
