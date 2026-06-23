[На русском 🇷🇺](README_RUS.md)

# Pong Game

A two-player terminal Pong written in C with two user interfaces.

**Built:** January 27–28, 2024.

The project separates game rules from terminal rendering. The same match can run as a portable ANSI version or as a responsive ncurses version.

![Interactive ncurses version](docs/pong-interactive.webp)

## Implementation highlights

- `pong_common` contains ball movement, collisions, scoring and player controls.
- The ANSI renderer uses blocking input and escape sequences.
- The ncurses renderer uses timed, non-blocking input for continuous movement.
- The ball is represented by its position and a two-dimensional direction vector.
- Wall and paddle collisions update the vector independently.
- Hitting a paddle edge changes the vertical direction.
- The match ends when either player reaches 21 points.

## Build and run

```bash
make

./bin/pong
./bin/pong_interactive
```

Controls:

- Player 1: `A` up, `Z` down;
- Player 2: `K` up, `M` down;
- `Q` — quit.

The interactive version requires ncurses.

## License

Apache License 2.0. See [LICENSE](LICENSE).
