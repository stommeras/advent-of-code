# advent-of-code

My solutions for [Advent of Code](https://adventofcode.com/) by Eric Wastl.

## Running

```sh
python 2023/day1/day1.py   # Python years
node 2025/1/1.js           # 2025
cd 2026/1 && zig run day1.zig # 2026, reads ./in at compile time
cd 2026/1 && zig test day1.zig -fno-error-tracing # checks the answers for ./ex
```

## New 2026 day

```sh
./new.sh      # today's day
./new.sh 7    # a given day
```

The script copies `2026/template.zig` to `2026/<day>/day<day>.zig`, creates an empty `ex` and downloads your input to `in`. Paste the example into `ex` yourself.

It needs your session cookie. Log in to adventofcode.com, open the browser dev tools, copy the `session` cookie value, and save it to `.aoc-session` in the repo root (git ignores that file) or export it as `AOC_SESSION`. The cookie lasts about a month.
