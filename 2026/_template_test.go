package main

import (
	_ "embed"
	"strings"
	"testing"
)

//go:embed ex
var example string

func TestPart1(t *testing.T) {
	if got, want := part1(strings.TrimRight(example, "\n")), -1; got != want {
		t.Errorf("part1 = %d, want %d", got, want)
	}
}

func TestPart2(t *testing.T) {
	if got, want := part2(strings.TrimRight(example, "\n")), -1; got != want {
		t.Errorf("part2 = %d, want %d", got, want)
	}
}
