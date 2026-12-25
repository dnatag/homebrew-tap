cask "code-tutor" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:          "c7801062589066585f7738a63674e0e9bcebc249c62b5720670f9e960aa7ce85",
         intel:        "d8db412c7b3143af230b95a25fcaeaeb55ccf7dea2441e966c3fc3cb7819db61",
         arm64_linux:  "1334042714995679754b42710955d02ccae9d1839c2547ae1829ad691d737bfb",
         x86_64_linux: "8138670ff2faa6cf970a4124e01c339fa56e8caaf76b0d9d4ada543307ceae40"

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
