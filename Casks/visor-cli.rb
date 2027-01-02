cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.5.1"
  sha256 arm:          "0c433578697ff8306d68a1da9c38e73fbccbdc8dd36330c7545e4cc9e9aae834",
         arm64_linux:  "96b0888df7b67d3d22a81b4542422d009841b3228d430e2c9efe223a7541003a",
         x86_64_linux: "f2b1774b7645d541cdcd42d6d7959c50f15d7f9d60d917aa325955e42b2f9919"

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
