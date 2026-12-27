class_name NonoGodotClues
## Clues are the name for the reference that tells you the composition of each row or column.

## Assuming a filled space is a 1 and a blank space is a 0,
## this function translates row data input into the amount and size of the blocks in the row.
## Although it is referred to as a row, it serves for both row and columns.
static func compute_row_data (row):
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
