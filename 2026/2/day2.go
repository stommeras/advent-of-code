package main

import (
	_ "embed"
	"fmt"
	"slices"
	"strings"
)

//go:embed in
var input string

const order = "roygbv"

func part1(input string) int {
	program := input;

	current := order[0]
	distance := 0

	for _, c := range program {
		currentIndex := strings.IndexByte(order, current)
		nextIndex := strings.IndexByte(order, byte(c))
		if (byte(c) == current) {
			distance += len(order)
			continue
		}
		distance += (nextIndex - currentIndex + len(order)) % len(order)
		current = byte(c)
	}

	return distance
}

func part2(input string) int {
	program := input;

	optimal_order := "rvbgyo"
	optimal_program := []byte(program)
	slices.SortFunc(optimal_program, func(a, b byte) int {
		return strings.IndexByte(optimal_order, a) - strings.IndexByte(optimal_order, b)
	})

	current := order[0]
	distance := 0

	for _, c := range optimal_program {
		currentIndex := strings.IndexByte(order, current)
		nextIndex := strings.IndexByte(order, byte(c))
		if (byte(c) == current) {
			distance += len(order)
			continue
		}
		distance += (nextIndex - currentIndex + len(order)) % len(order)
		current = byte(c)
	}

	return distance
}

func main() {
	in := strings.TrimRight(input, "\n")
	fmt.Println("part 1:", part1(in))
	fmt.Println("part 2:", part2(in))
}
