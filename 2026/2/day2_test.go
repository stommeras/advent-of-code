package main

import (
	_ "embed"
	"strings"
	"testing"
)

//go:embed ex
var example string

//go:embed ex2
var example2 string

func TestPart1(t *testing.T) {
	if got, want := part1(strings.TrimRight(example, "\n")), 16; got != want {
		t.Errorf("part1 = %d, want %d", got, want)
	}
}

func TestPart2(t *testing.T) {
	if got, want := part2(strings.TrimRight(example2, "\n")), 32; got != want {
		t.Errorf("part2 = %d, want %d", got, want)
	}
}
