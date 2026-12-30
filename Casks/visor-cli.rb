cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.5.0"
  sha256 arm:          "01123a756c7c129925ad8f33a2fd95278152fa26b969034fd53ffb35444914ff",
         arm64_linux:  "ae0cf5d37d962bdaeb1e3607aed07a7fdb1f204aadd386739c87901c44705457",
         x86_64_linux: "73165dcb433b2096debf1146db8eb62330b8bade211a291e1168e66764b6f5ab"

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
