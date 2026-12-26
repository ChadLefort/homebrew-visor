cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.1.1"
  sha256 arm:          "103ce249ad5a88be3b85b6125efa34dd2813cf2b4e54b490b5ec361b136b3f67",
         arm64_linux:  "113130847f18d7f79845324ca361c6fadb46c277f069cb53a4a24e0b80c898af",
         x86_64_linux: "0995d8d2bfb21aa3cd7e8e68538908b6ff151a384d82362c1f4e20c0a2bbd94b"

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
