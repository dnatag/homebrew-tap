cask "code-tutor" do
  arch arm: "arm64", intel: "x64"

  version "0.3.2"
  sha256 arm:          "d25b8c6b9def69a6583e13bbb82510da210d2dbcf9870299c6bd93f5aaef1b99",
         intel:        "faae933beda85e74ac394a1595932ffff82e5ee02d78ddc3629bd0e83e77aba6",
         arm64_linux:  "f8e79805d11f383a26ac6dbe990376871db6ce52c7145bebba07dcd50d5f3fa3",
         x86_64_linux: "be2d46a1c655126e5a4959565e43097d8f9f2ea10f1d493df93bea0e6fcb0ae9"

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
