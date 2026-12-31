# bleed

A read-only system monitor for the terminal. It shows CPU, memory, disk, network and processes with live graphs, and comes with 262 terminal themes.

## Install

With [Homebrew](https://brew.sh), on a Mac or on Linux:

```sh
brew install chpecson/blood/bleed
```

Then run `bleed`. To update it later, run `brew upgrade bleed`.

Without Homebrew, get an installer from the [latest release](https://github.com/chpecson/homebrew-blood/releases/latest).

| System | Needs |
|---|---|
| Mac | Apple silicon, macOS 15 or newer |
| Linux | 64-bit Intel or AMD, glibc 2.34 or newer (Debian 12, Ubuntu 22.04) |

## Keys

| Key | Does |
|---|---|
| `↑` `↓` | Move through the apps |
| `enter` `esc` | Go to the selected app's processes, and back |
| `/` | Search the apps and processes |
| `-` `+` | Update more or less often |
| `d` | Show the next disk |
| `o` | Change the sort order |
| `s` | Open the settings: themes, their credits, and which graphs and boxes to show |
| `q` | Quit |

bleed remembers your settings in `~/.config/bleed/settings.json`. Delete that file to go back to the defaults.

This repository has the downloads and the Homebrew package. `LICENSES.txt` in each release has the licenses of the themes and the software that bleed uses.
