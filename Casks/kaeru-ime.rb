cask "kaeru-ime" do
  arch arm: "arm64"

  version "0.1.1"
  sha256 arm: "dfc7372ce8f6329d7e9b3751b97557698fee425c0d9fbd7409fb16a545fa49b8"

  url "https://github.com/yuru-lab/kaeru-ime/releases/download/v#{version}/kaeru-ime-macos-#{arch}.tar.gz"
  name "Kaeru IME"
  desc "Local-first Japanese/Bilingual AI IME written in Pure Rust"
  homepage "https://github.com/yuru-lab/kaeru-ime"

  depends_on macos: :sonoma

  installer script: {
    executable: "#{staged_path}/kaeru-ime-macos-#{arch}/install.sh",
    sudo:       false,
  }

  uninstall script: {
    executable: "#{staged_path}/kaeru-ime-macos-#{arch}/uninstall.sh",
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
