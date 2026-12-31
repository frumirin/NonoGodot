class_name NonoGodotCreator

## Combinaator function to create the full puzzle board.
## Time limit is added as to not freeze the program, it begins to struggle with 30x30 grids.
## Time limit can be modified by changing the "time_limit" variable.
## A better solver algorithm would need to be implemented to quickly generate big boards.
static func puzzle_creator(width, height):
	var puzzle = {}
	var start_time = Time.get_ticks_msec()
	var time_limit = 30000
	var elapsed_time = 0
	while puzzle.is_empty():
		var gen_nono = NonoGodotGenerator.generate_nonogram(width, height)
		var clues_nono = NonoGodotClues.get_grid_clues(gen_nono["grid"])
		var solve_nono = NonoGodotSolver.grid_solver(clues_nono["rows"], clues_nono["columns"])
		var vali_nono = NonoGodotValidator.validate_solution(solve_nono, gen_nono["grid"])
		elapsed_time = Time.get_ticks_msec() - start_time
		if vali_nono:
			puzzle = {"rows": clues_nono["rows"], "columns": clues_nono["columns"], "grid": gen_nono["grid"], "seed": gen_nono["seed"]}
		if elapsed_time > time_limit:
			break
	if puzzle.is_empty():
		push_warning("NonoGodot: Timeout Error with %d x %d. It stopped after %d secs" %[width, height, elapsed_time / 1000.0])
	return puzzle
