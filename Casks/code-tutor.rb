cask "code-tutor" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:          "8036204b87534602599fba41271536afb5fa9cc8497ad283da0e52f6dbdea74a",
         intel:        "00e2c783d511e393fbfafeb5b6ad963a66f1dbfe04d8d8d6f239ab91e4cc4be3",
         arm64_linux:  "9365d641a26cf5a4db31379bc670248a27f1618f1c6ad8c24be0e91750a62123",
         x86_64_linux: "a99eebccab3adc35545ad3e9afb7c2d3e4c6b5c57911e94c5a5fc1f78e33d228"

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
