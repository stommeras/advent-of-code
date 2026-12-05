package main

import (
	_ "embed"
	"fmt"
	"strings"
)

//go:embed in
var input string

func part1(input string) int {
	grid := strings.Split(input, "\n")

	perfect_squares := 0

	for y, row := range grid {
		if strings.Count(row, "#") > 1 {
			tree_indexes := []int{}
			for i, c := range row {
				if c == '#' {
					tree_indexes = append(tree_indexes, i)
				}
			}

			for i := 0; i < len(tree_indexes)-1; i++ {
				for j := i + 1; j < len(tree_indexes); j++ {
					distance := tree_indexes[j] - tree_indexes[i]
					bottomY := y + distance
					if bottomY >= len(grid) {
						continue
					}

					if grid[bottomY][tree_indexes[i]] == '#' && grid[bottomY][tree_indexes[j]] == '#' {
						perfect_squares++
					}
				}
			}
		}
	}

	return perfect_squares
}

func part2(input string) int {
	return len(strings.Fields(input))
}

func main() {
	in := strings.TrimRight(input, "\n")
	fmt.Println("part 1:", part1(in))
	fmt.Println("part 2:", part2(in))
}
