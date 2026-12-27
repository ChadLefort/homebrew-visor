cask "visor" do
  version "0.2.1"
  sha256 "a925de388d96b7eba73cb84e023413c50049194173ed41f5baec12a4c9549da2"

  url "https://github.com/ChadLefort/visor/releases/download/v#{version}/Visor-#{version}.dmg"
  name "Visor"
  desc "App for working with coding agents side by side"
  homepage "https://visor.chadlefort.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Visor.app"

  zap trash: [
    "~/.config/visor",
    "~/Library/Application Support/dev.visor.native",
    "~/Library/Caches/dev.visor.native",
    "~/Library/Preferences/dev.visor.native.plist",
  ]
end
