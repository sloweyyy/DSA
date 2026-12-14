func countPyramids(grid [][]int) int {
	rows, cols := len(grid), len(grid[0])
	total := 0
	for direction := 0; direction < 2; direction++ {
		previous := make([]int, cols+2)
		for step := 0; step < rows; step++ {
			row := step
			if direction == 1 {
				row = rows - 1 - step
			}
			current := make([]int, cols+2)
			for col := 0; col < cols; col++ {
				if grid[row][col] == 1 {
					height := previous[col]
					if previous[col+1] < height {
						height = previous[col+1]
					}
					if previous[col+2] < height {
						height = previous[col+2]
					}
					height++
					current[col+1] = height
					total += height - 1
				}
			}
			previous = current
		}
	}
	return total
}
