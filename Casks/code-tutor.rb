cask "code-tutor" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:          "49fa45532ed550fbdf0749ff99b95e16664fb3fca2bb502edafe488030134924",
         intel:        "e25f3a82fe7683086b39ea6fbbb1eb5b3503b17432688ce16f47307a96fdb50f",
         arm64_linux:  "dafbc865c0d04ca907ae2b5111aba8613f99d4eedf06de707931881dcb9f6cf1",
         x86_64_linux: "8829e53e8ef568bc2475128428bad6319d6215d1e5b5aad90352d6e2f25257ad"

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
