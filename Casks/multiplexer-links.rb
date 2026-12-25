cask "multiplexer-links" do
  version "0.1.0"
  sha256 "f94f7c76e9bfcf562734a3a2ddd6d9f35efd3d8b50f0d5a6cccaa5146acdbbb1"

  url "https://github.com/ChadLefort/multiplexer-links/releases/download/v#{version}/Multiplexer-Links-#{version}.zip"
  name "Multiplexer Links"
  desc "Opens links to files in Neovim, in your terminal multiplexer"
  homepage "https://github.com/ChadLefort/multiplexer-links"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Multiplexer Links.app"

  uninstall quit: "dev.visor.multiplexer-links"

  zap trash: [
    "~/.config/multiplexer-links",
    "~/Library/Caches/Multiplexer Links",
  ]
end
