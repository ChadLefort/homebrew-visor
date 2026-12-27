cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.2.1"
  sha256 arm:          "9b49aa1ed7ef12f72852da05582fb37cfa85457f6cafd8c611111026adfb66b0",
         arm64_linux:  "cfc634d9a8eef1c6456050de677aea429527b45ff3611987d3ce2db6d7024ef6",
         x86_64_linux: "17a34cc081dd33bc06a48f5e2767e57ae757cbb8d2ca5df74e2d875a85a99d9e"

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
