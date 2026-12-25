cask "multiplexer-links" do
  version "0.1.1"
  sha256 "9a47aacf6520c84dec488054c693631574d88368b3b88db36abfb6a9d07a9c66"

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
