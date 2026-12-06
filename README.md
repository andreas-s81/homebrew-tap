# andreas-s81/tap

Homebrew tap for my own tools.

| Cask | Description |
|---|---|
| `chrono` | [Chrono](https://github.com/andreas-s81/Chrono), a time tracker for macOS (Apple silicon, macOS 27) |

## Install

```sh
brew install --cask andreas-s81/tap/chrono
```

Installing by fully qualified name trusts only that cask. Homebrew requires explicit trust for non-official taps
([Tap Trust](https://docs.brew.sh/Tap-Trust)). To install by short name instead, run `brew tap andreas-s81/tap`
and `brew trust --cask andreas-s81/tap/chrono`.

Chrono is ad-hoc signed and not notarized. Homebrew keeps the quarantine flag, so macOS blocks the first launch.
Choose **Open Anyway** in System Settings → Privacy & Security, or run the `xattr` command the install prints.

In a `Brewfile`:

```ruby
tap "andreas-s81/tap"
cask "chrono"
```

## Maintaining

- A new Chrono release (`v*` tag, published by Chrono's release workflow) is picked up by the daily
  `brew bump` workflow, which opens a PR that updates `version` and `sha256`. It can also be run by hand from the
  Actions tab.
- `brew test-bot` checks every PR. Casks need no bottles, so a passing cask PR can be merged directly.
- Local checks: `brew style Casks/chrono.rb` and `brew audit --cask --strict --online andreas-s81/tap/chrono`.
