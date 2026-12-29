cask "visor" do
  version "0.4.0"
  sha256 "cb8139e7c82f4a9d0aa3a7e665ca41d77b3a061269043061514c35acfb1a39ba"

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
