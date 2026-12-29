cask "visor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "0.4.0"
  sha256 arm:          "2773935182bd31bc7293f782186024d458f5c23699a47dadfd6188a968fbf77b",
         arm64_linux:  "8005d016b45276de7771c798e9a50f34e2b424f663fe074f70191bd86edbafab",
         x86_64_linux: "c350e01b48d9526f189fa8804b450633445efc568ca9fb48ad11acbf69109f2b"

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
