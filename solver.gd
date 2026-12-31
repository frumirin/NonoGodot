class_name NonoGodotSolver

## Determines the possibility of the state of each cell on a line.
## It decides based on the clues and space received whether it is sure that a filled cell exists in each spot.
## Returns its prediction of the line with 1 (filled), 0 (blank) or -1 (unsure).
## With the known parameter it can now be used to take into account verified information
## with the whole grid information in grid_solver.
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
		var valid_starts = []
		for k in range(starter_cell, starter_cell + empty_cells - clues[i] + 1):
			var is_valid_start = true
			for l in range(k, k + clues[i]):
				if line_prediction[l] == 0:
					is_valid_start = false
			if k > 0 and line_prediction[k - 1] == 1:
				is_valid_start = false
			if k + clues[i] < size and line_prediction[k + clues[i]] == 1:
				is_valid_start = false
			if i == 0 and 1 in line_prediction.slice(0, k):
				is_valid_start = false
			if clues.size() - 1 == i and 1 in line_prediction.slice(k + clues[i]):
				is_valid_start = false
			if is_valid_start == true:
				valid_starts.append(k)
		if valid_starts.is_empty():
			continue
		var top_edge = range(valid_starts[0], valid_starts[0] + clues[i])
		var bot_edge = range(valid_starts[-1], valid_starts[-1] + clues[i])
		for x in top_edge:
			if x in bot_edge:
				line_prediction[x] = 1
	if line_prediction.count(1) == total_block_count:
		line_prediction = line_prediction.map(func(n): return 0 if n == -1 else n)
	return line_prediction


## Applies solver logic over the entire grid.
static func grid_solver(row_clues, col_clues):
	var grid = []
	# step 1
	for row in row_clues:
		var row_list = []
		for column in col_clues:
			row_list.append(-1)
		grid.append(row_list)
	var grid_changed = true
	while grid_changed:
		var grid_snapshot = grid.duplicate(true)
		# step 2
		for i in grid.size():
			grid[i] = line_solver(row_clues[i], col_clues.size(), grid[i])
		#step 3
		for x in grid[0].size():
			var column = []
			for row in grid:
				column.append(row[x])
			column = line_solver(col_clues[x], row_clues.size(), column)
			for y in grid.size():
				grid[y][x] = column[y]
		grid_changed = grid != grid_snapshot
	return grid
