# Terminal Aquarium With Office Drama

A deeply unnecessary terminal aquarium where little ASCII fish swim around and generate workplace drama.

```text
+-------------------- TERMINAL AQUARIUM: Q3 REEF REVIEW --------------------+
|                                                                            |
|      o             ><>                         O                           |
|                                                                            |
|                  Glubbert, Senior Bubble Strategist                        |
|                                                                            |
|~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
+----------------------------------------------------------------------------+
 Glubbert scheduled a sync about having fewer syncs.
 Ctrl-C to exit | productivity impact: unmeasurable
```

## Run

```bash
./aquarium
```

Or:

```bash
python3 aquarium
```

## Options

```bash
./aquarium --fish 12
./aquarium --speed 1.5
```

The roster has 50 possible fish coworkers, but only a readable handful swim at once. This keeps the tank more "haunted office screensaver" and less "spreadsheet incident."

## Install

With `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/ChrisJohnson89/terminal-aquarium-office-drama/main/install.sh | sh
```

Then:

```bash
aquarium-office
```

The installer puts the command at `~/.local/bin/aquarium-office` by default. To choose another location or command name:

```bash
curl -fsSL https://raw.githubusercontent.com/ChrisJohnson89/terminal-aquarium-office-drama/main/install.sh | BIN_DIR=/usr/local/bin BIN_NAME=aquarium sh
```

## Quit

Press `Ctrl-C`.
