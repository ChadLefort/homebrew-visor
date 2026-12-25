cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.1.0"
  sha256 arm:          "90c386e6247824cf4491fb925f5a34849c704d52d12c0ffc4529939f89cc49b1",
         arm64_linux:  "2c603c12650a58d57434d5bc5982dd90f8b99529e03b14ece3d9864b64570922",
         x86_64_linux: "ffe8db625e4ba8ff92383b8736c7accebdecfbc6bf949e054aef929bb1678704"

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

  binary "visor/visor"

  zap trash: "~/.config/visor"
end
