class_name NonoGodotClues
## Clues are the name for the reference that tells you the composition of each row or column.

## Assuming a filled space is a 1 and a blank space is a 0,
## this function translates row data input into the amount and size of the blocks in the row.
static func get_line_clues(row):
	var blocks = []
	var counter = 0
	for num in row:
		if num == 1:
			counter += 1
		elif num == 0:
			if counter > 0:
				blocks.append(counter)
			counter = 0
	if counter != 0:
		blocks.append(counter)
	if blocks.is_empty():
		blocks = [0]
	return blocks

## Now one that can translate the entire grid in one go.
static func get_grid_clues(grid):
	var row_clues = []
	var col_clues = []
	for list in grid:
		row_clues.append(get_line_clues(list))
	for x in grid[0].size():
		var column = []
		for row in grid:
			column.append(row[x])
		col_clues.append(get_line_clues(column))
	var grid_clues = {"rows": row_clues, "columns": col_clues}
	return grid_clues
