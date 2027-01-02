cask "visor" do
  version "0.5.2"
  sha256 "29ab4b47a6a252850e27fd8e1e8754b8fd2fcc26a24b30f0fc346d206208b75a"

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
