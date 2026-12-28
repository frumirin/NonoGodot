class_name NonoGodotValidator

## This checks the solution comparing it directly to the clues it has given the user.
## This means any solution that matches the clues would be an acceptable solution.
## Nonograms that offer multiple solutions would mark any of those possible solutions as correct.
static func validate_clues(board, clues):
	return clues == NonoGodotClues.compute_grid_data(board)

## This checks that the solution matches the expected solution the program created.
## It is more strict, as multiple solution nonograms would only be solved with one of the especific arrangements.
static func validate_solution(board, solution):
	return solution == board
