cask "code-tutor" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:          "b7565a408d4579440fccccb60541d07903163d6b0e3b20c93d3f0e9d0e3ae247",
         intel:        "2b88b18cd68ffe3c056a0da3ac5eed5d0ed52944d968cc7c3f7997a238bf2f79",
         arm64_linux:  "c4af08486ea64c0353403e7cc609c8f85b0e2abc4af68844b029b801d6b71a1b",
         x86_64_linux: "79253fd214d5cca6ef4e80e1628f9e3995fe0a1e05e8e895a63cbed5c1d66ec3"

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
