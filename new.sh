#!/bin/sh
# Usage: ./new.sh [day]   Creates 2026/<day>/ from the template and fetches the input.
# Day defaults to today's date. Needs your session cookie in AOC_SESSION or .aoc-session.
# Set DEBUG=1 to print each step.
set -eu
debug() { [ -z "${DEBUG:-}" ] || echo "[debug] $*" >&2; }

root=$(cd "$(dirname "$0")" && pwd)
year=2026
day=${1:-$(date +%-d)}
dir="$root/$year/$day"
debug "root=$root year=$year day=$day dir=$dir"

mkdir -p "$dir"
if [ -f "$dir/day$day.go" ]; then
  debug "day$day.go exists, keeping it"
else
  debug "copying the templates to day$day.go and day${day}_test.go"
  cp "$root/$year/_template.go" "$dir/day$day.go"
  cp "$root/$year/_template_test.go" "$dir/day${day}_test.go"
fi
touch "$dir/ex"

if [ -s "$dir/in" ]; then
  echo "$dir/in already exists, not fetching"
else
  if [ -n "${AOC_SESSION:-}" ]; then
    debug "session from AOC_SESSION"
  else
    debug "session from $root/.aoc-session"
  fi
  session=${AOC_SESSION:-$(cat "$root/.aoc-session")}
  # Prints only the length so the cookie never lands in terminal history or logs.
  debug "session length=${#session}"
  url="https://adventofcode.com/$year/day/$day/input"
  debug "GET $url"
  # The AoC site asks scripts to identify themselves in the User-Agent.
  status=$(curl -sS -A "github.com/stommeras/advent-of-code via curl" \
    -b "session=$session" -w '%{http_code}' -o "$dir/in" "$url")
  debug "HTTP $status, $(wc -c < "$dir/in") bytes"
  if [ "$status" != 200 ]; then
    echo "Fetch failed with HTTP $status: $(head -c 200 "$dir/in")" >&2
    rm -f "$dir/in"
    exit 1
  fi
  echo "Fetched $dir/in ($(wc -l < "$dir/in") lines)"
fi
echo "Paste the example into $dir/ex, then: cd $year/$day && go test"
