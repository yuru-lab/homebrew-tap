cask "kaeru-ime" do
  arch arm: "arm64"

  version "0.4.0"
  sha256 arm: "465b207038f8fe82c8aa6ff061a7a721dc5215b8d74cf24d714a5d5a76600de4"

  url "https://github.com/yuru-lab/kaeru-ime/releases/download/v#{version}/kaeru-ime-macos-#{arch}.tar.gz"
  name "Kaeru IME"
  desc "Local-first Japanese/Bilingual AI IME written in Pure Rust"
  homepage "https://github.com/yuru-lab/kaeru-ime"

  depends_on macos: :sonoma

  installer script: {
    executable: "#{staged_path}/kaeru-ime-macos-#{arch}/install.sh",
    args:       ["--homebrew", "#{version}", "465b207038f8fe82c8aa6ff061a7a721dc5215b8d74cf24d714a5d5a76600de4"],
    sudo:       false,
  }

  uninstall script: {
    executable: "#{staged_path}/kaeru-ime-macos-#{arch}/uninstall.sh",
    args:       ["--homebrew", "#{version}", "465b207038f8fe82c8aa6ff061a7a721dc5215b8d74cf24d714a5d5a76600de4"],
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
