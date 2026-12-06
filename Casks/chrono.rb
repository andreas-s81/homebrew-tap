cask "chrono" do
  version "0.1.0"
  # PLACEHOLDER until v0.1.0 is released: paste the hash from the release's `Chrono-0.1.0.dmg.sha256` asset.
  # `brew bump` only acts on versions newer than this one, so later releases are bumped automatically.
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/andreas-s81/Chrono/releases/download/v#{version}/Chrono-#{version}.dmg"
  name "Chrono"
  desc "Time tracker with menu bar timer, timeline and analytics"
  homepage "https://github.com/andreas-s81/Chrono"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Chrono.app"

  zap trash: [
    "~/Library/Application Scripts/local.chrono.Chrono",
    "~/Library/Containers/local.chrono.Chrono",
  ]

  caveats <<~EOS
    Chrono is ad-hoc signed and not notarized, so macOS blocks it on first launch.
    Either open System Settings → Privacy & Security and choose "Open Anyway",
    or remove the quarantine flag once after installing:

      xattr -dr com.apple.quarantine #{appdir}/Chrono.app
  EOS
end
