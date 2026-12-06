cask "chrono" do
  version "0.1.0"
  # Placeholder until the first release exists. Fill in with the contents of the release's
  # `Chrono-<version>.dmg.sha256` asset, or let `brew bump` open the PR that does it.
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
