package main

import (
	_ "embed"
	"fmt"
	"slices"
	"strconv"
	"strings"
)

//go:embed in
var input string

type Entry struct {
	Value int
	Count int
}

func part1(input string) int {
	var lines = strings.Split(input, "\n")
	var entries []Entry

	for _, line := range lines {
		value, err := strconv.Atoi(line)
		if err != nil {
			continue
		}

		found := false
		for i := range entries {
			if entries[i].Value == value {
				entries[i].Count++
				found = true
				break
			}
		}
		if !found {
			entries = append(entries, Entry{Value: value, Count: 1})
		}
	}

	slices.SortFunc(entries, func(i, j Entry) int {
		return j.Count - i.Count
	})

	return entries[0].Value * entries[1].Value * entries[2].Value
}

func part2(input string) int {
	var lines = strings.Split(input, "\n")
	var entries []Entry

	for _, line := range lines {
		value, err := strconv.Atoi(line)
		if err != nil {
			continue
		}

		found := false
		for i := range entries {
			if entries[i].Value == value {
				entries[i].Count++
				found = true
				break
			}
		}
		if !found {
			entries = append(entries, Entry{Value: value, Count: 1})
		}
	}

	slices.SortFunc(entries, func(i, j Entry) int {
		return i.Count - j.Count
	})

	return entries[0].Value * entries[1].Value * entries[2].Value
}

func main() {
	in := strings.TrimRight(input, "\n")
	fmt.Println("part 1:", part1(in))
	fmt.Println("part 2:", part2(in))
}
