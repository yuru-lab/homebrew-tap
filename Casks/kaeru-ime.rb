cask "kaeru-ime" do
  arch arm: "arm64"

  version "0.4.2"
  sha256 arm: "181b3aa7052a5287aae89d4ad93489fe210a61988c9c797afb1e3f5c158eb8f1"

  url "https://github.com/yuru-lab/kaeru-ime/releases/download/v#{version}/kaeru-ime-macos-#{arch}.tar.gz"
  name "Kaeru IME"
  desc "Local-first Japanese/Bilingual AI IME written in Pure Rust"
  homepage "https://github.com/yuru-lab/kaeru-ime"

  depends_on macos: :sonoma

  installer script: {
    executable: "#{staged_path}/kaeru-ime-macos-#{arch}/install.sh",
    args:       ["--homebrew", "#{version}", "181b3aa7052a5287aae89d4ad93489fe210a61988c9c797afb1e3f5c158eb8f1"],
    sudo:       false,
  }

  uninstall script: {
    executable: "#{staged_path}/kaeru-ime-macos-#{arch}/uninstall.sh",
    args:       ["--homebrew", "#{version}", "181b3aa7052a5287aae89d4ad93489fe210a61988c9c797afb1e3f5c158eb8f1"],
    sudo:       false,
  }

  zap trash: [
    "~/Library/Application Support/kaeru-ime",
  ]

  caveats <<~EOS
    Kaeru IME has been installed to ~/Library/Input Methods/KaeruIME.app
    and Kaeru Settings to ~/Applications/Kaeru Settings.app.

    If Kaeru does not appear immediately in your Menu Bar input sources:
      System Settings -> Keyboard -> Text Input -> Input Sources -> Edit... -> '+' -> Japanese -> Kaeru IME
  EOS
end
