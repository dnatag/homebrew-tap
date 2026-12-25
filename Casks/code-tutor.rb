cask "code-tutor" do
  arch arm: "arm64", intel: "x64"

  version "0.3.3"
  sha256 arm:          "828d065c7359bea3cff4ef30a0e9d544f916a58580abd0b71986fe5b1e8a2f3b",
         intel:        "eb37f1f645ad640f477bdda841b205399ed4dbcb83e20d49fcef0517e7c01251",
         arm64_linux:  "9d4014289ec8cfd0f5b0def20f3f3d10e6acfcfe5970848e296cf38cf03d5883",
         x86_64_linux: "1a4fa76f47b3de697f5d4b000633ecdca7f6203e2512b47f66207745c5c60e36"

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
