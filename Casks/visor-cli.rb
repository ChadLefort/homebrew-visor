cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.2.0"
  sha256 arm:          "dc2b824881fa1f1483a7e6ba6bd55f9e21aecd220e598be31d75a8c5f7bccb14",
         arm64_linux:  "6ac30d089446c5d5b78fddcfdcede9f466651f1a26be853d2efbcb6a157d3351",
         x86_64_linux: "e2da44d94959019b66580a2ec1afac2a360ebfafd03e8bfb9420ef79b94fdfb7"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/ChadLefort/visor/releases/download/v#{version}/Visor-Terminal-#{version}-#{os}-#{arch}.tar.gz"
  name "Visor for the terminal"
  desc "Work with coding agents side by side, without the desktop app"
  homepage "https://visor.chadlefort.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  artifact "visor", target: "#{HOMEBREW_PREFIX}/lib/visor"
  binary "#{HOMEBREW_PREFIX}/lib/visor/visor"

  zap trash: "~/.config/visor"

  caveats <<~EOS
    After an upgrade, move a running Visor to the new version with:
      visor durable start
  EOS
end
