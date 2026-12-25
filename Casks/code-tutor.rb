cask "code-tutor" do
  arch arm: "arm64", intel: "x64"

  version "0.3.1"
  sha256 arm:          "96bf0270aaebc3f755a707107ed8f6c91893f740dd9890bda613f1879681bd46",
         intel:        "caaa2849dbc56c7eb5ca40e6cdeead859735859b2ca95e5d27e943a5c8196d68",
         arm64_linux:  "9ce8f30eb7878eaa5063783010f726939816afa98fee8d5be5e787e342ded1e3",
         x86_64_linux: "35930941ea9a6a63b1236f8d1324bd7545acd769fd6e2910e18137967be0ca64"

  on_macos do
    url "https://github.com/dnatag/code-tutor/releases/download/v#{version}/code-tutor-macos-#{arch}.dmg"

    depends_on macos: :ventura

    app "code-tutor.app"

    caveats <<~TEXT
      Apple hasn't checked this app, so macOS blocks it after installing
      and after each update. Try to open it, then allow it in
      System Settings > Privacy & Security with "Open Anyway".
    TEXT
  end
  on_linux do
    url "https://github.com/dnatag/code-tutor/releases/download/v#{version}/code-tutor-linux-#{arch}.AppImage"

    app_image "code-tutor-linux-#{arch}.AppImage", target: "code-tutor.AppImage"
  end

  name "code-tutor"
  desc "Teaches you a codebase in short lessons, beside the code"
  homepage "https://github.com/dnatag/code-tutor"

  # Not the lessons in ~/.code-tutor and ~/.code-tutor-app: they can't be downloaded again.
  zap trash: [
    "~/.local/share/io.github.dnatag.code-tutor",
    "~/Library/Caches/io.github.dnatag.code-tutor",
    "~/Library/WebKit/io.github.dnatag.code-tutor",
  ]
end
