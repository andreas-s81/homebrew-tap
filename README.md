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

- **First release:** the cask ships with a placeholder `sha256`. After `v0.1.0` is published, paste the hash from
  its `Chrono-0.1.0.dmg.sha256` asset into `Casks/chrono.rb`, then check it:
  `brew livecheck --cask andreas-s81/tap/chrono` and `brew audit --cask --strict --online andreas-s81/tap/chrono`.
- **Later releases:** the daily `brew bump` workflow (also runnable from the Actions tab) opens a PR that updates
  `version` and `sha256`. In the repository settings, enable *Actions → General → Allow GitHub Actions to create and
  approve pull requests* or it fails with a 403. PRs opened with `GITHUB_TOKEN` do not start other workflows, so
  bump PRs get no `brew test-bot` run. Run `brew audit` locally, or use a PAT for the bump step.
- `brew test-bot` checks every other PR on the `xcode-27` runner (macOS 27). Casks need no bottles, so a passing
  cask PR can be merged directly.
- Local style check: `brew style Casks/chrono.rb`.
