# machin-pomo 🍅

A terminal **Pomodoro timer** written in [machin (MFL)](https://github.com/javimosch/machin). Single native binary, no dependencies — 22 KB.

```
  >>> POMODORO [1/4]
  ============================

              25:00

  [████████████░░░░░░░░░░░░░░]

  >> RUNNING
  Completed: 0 pomodoros

  [p] pause  [r] resume  [s] skip  [q] quit
```

## Install

```bash
curl -fsSL https://github.com/javimosch/machin-pomo/releases/latest/download/pomo -o pomo && chmod +x pomo
sudo mv pomo /usr/local/bin/
```

Or build from source (requires [machin](https://github.com/javimosch/machin) + C compiler):

```bash
git clone https://github.com/javimosch/machin-pomo.git
cd machin-pomo
./build.sh
```

## Usage

```bash
pomo                          # defaults: 25 min work, 5 min short, 15 min long, 4 sessions
pomo 30 5 15 4                # custom durations (minutes)
pomo 45 10 20 6              # 45 min work, 10 min short, 20 min long, long break every 6
```

### Controls

| Key | Action |
|-----|--------|
| `p` | Pause the timer |
| `r` | Resume the timer |
| `s` | Skip to the next phase |
| `q` | Quit |

### Phases

1. **POMODORO** — focused work session (default 25 min)
2. **SHORT BREAK** — a brief rest (default 5 min)
3. **LONG BREAK** — a longer rest after every N sessions (default 15 min after 4)

## Build

```bash
./build.sh
```

Requires [machin](https://github.com/javimosch/machin) and a C compiler (`cc`).

## How it works

Uses machin's **`raw_mode`/`read_key`** builtins for live terminal input (cbreak/no-echo, non-blocking single-key reads), **ANSI escape sequences** for colored terminal rendering, and **`sleep`** for the 1-second tick. The timer state machine tracks work/break phases, session count, and completions — all in pure MFL, no runtime.

## License

MIT
