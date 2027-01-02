cask "visor" do
  version "0.5.1"
  sha256 "98d20c79b3820f3d8aec008bf711a952c39f4fc42e8247faab2f245ece9243b7"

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
