package main

import (
	_ "embed"
	"fmt"
	"strings"
)

//go:embed in
var input string

func part1(input string) int {
	return len(strings.Fields(input))
}

func part2(input string) int {
	return len(strings.Fields(input))
}

func main() {
	in := strings.TrimRight(input, "\n")
	fmt.Println("part 1:", part1(in))
	fmt.Println("part 2:", part2(in))
}
