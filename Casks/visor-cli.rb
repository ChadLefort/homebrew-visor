cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.3.0"
  sha256 arm:          "955e6f3621ec41f7d002ea75334c45d55581651156a10c522d9c37112a19a775",
         arm64_linux:  "aee99afc20a49ffba066cacdc396bb7d6098d58c5d290082177c7642c187c705",
         x86_64_linux: "a0bdd3315a6dee0b47f6f7874917376a56675db28a7b2e240c08f96f4a2d0ac0"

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
