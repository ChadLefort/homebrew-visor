cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.5.2"
  sha256 arm:          "14a0de104d0dc77940bbdeb1b5ad4ecfc5ed34d2e0beb5037994bef70fce7b0a",
         arm64_linux:  "01189b08aaff8e6c3f35898c15eb9dc8566e2291cf7dae9b54086a979b0396cb",
         x86_64_linux: "c1143ae06a663edf212cfe21ee24f1b2196dd99cd81adf222dd8e42bd5de8a8e"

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
