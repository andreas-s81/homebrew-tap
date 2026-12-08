cask "chrono" do
  version "0.4.0"
  sha256 "40b4f467a4289d86aae999381d09f61724269d2cd272121eb6563d98a2993481"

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
