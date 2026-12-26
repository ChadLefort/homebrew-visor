cask "visor" do
  version "0.1.1"
  sha256 "cc1aeb576d71e1bf5ddfface3abc74d814643ee2605fb5642ef70a3bbec2554a"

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
