# NonoGodot - The Godot library for everything Nonograms.
![NonoGodot Banner Image](images/nonogodot_banner.png)
### Features
This library is meant to facilitate the incorporation of nonogram puzzles in your games. It can create random nonogram boards of custom size, validate them against a solver algorithm so they can be solved without guessing, get clues for any grid, and validate by checking answers against the clues (any valid solution) or against one specific solution.
### Installation
Copy the contents of this repo into addons/NonoGodot/. Made and tested with Godot 4.7.2 stable.
### Quick start
To create your first puzzle you must call the puzzle_creator function:

```gdscript 
NonoGodotCreator.puzzle_creator(width, height)
```

It will generate a randomized puzzle, returning a dictionary with the following information:

 - rows
 - columns
 - grid
 - seed
### Example
An example folder is added to show how the scripts could be utilized, with a rendition of the Godot logo made by me.
![NonoGodot Example Image](images/example_image.png)
### Limitations
Big boards may take a long time or fail. This is due to the time limit being set at 30s by default. This should be fixed once a better solver algorithm is designed.
### Roadmap
Better solver algorithm, difficulty settings
### Credits
Credit to [Simon Tatham's Portable Puzzle Collection](https://www.chiark.greenend.org.uk/ucgi/~ian/git?p=sgt-puzzles.git;a=blob;f=pattern.c;h=45b1b0c1582d6faa0a270fe9a15befafeaf7840f;hb=refs/heads/master), used pattern.c code for structure and algorithmic direction. Godot Engine logo by Andrea Calabró, licensed under CC BY 4.0, modified by me to fit pixel art/nonogram format.
### AI usage disclosure
<img src="images/2_REAL.png" alt="AI usage disclosure by REAL AI scale." width="200">
For more info check out: [Real Good AI REAL rating](https://www.realgoodai.org/real-rating)

### License
MIT, read LICENSE for further information.
