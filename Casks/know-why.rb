cask "know-why" do
  arch arm: "arm64", intel: "x64"

  version "0.6.0"
  sha256 arm:          "e023bc4540348ce5b8b7f7a1c3f78aa5a47d73dcca71def68ea3ea2243f092e6",
         intel:        "3d72d20331e6fe8d0cabf4643dc33eac11b08a87a459cdf6f73378bf8b56a72d",
         arm64_linux:  "c103121396d7d9885086c361602d8cdf260b18e22f45eebf91519945d708b41c",
         x86_64_linux: "8c443a8f027dedc63aae1ffca2268376f54fd685e0c382547cda4daa25c1d6c6"

  on_macos do
    url "https://github.com/dnatag/know-why/releases/download/v#{version}/know-why-macos-#{arch}.dmg"

    depends_on macos: :ventura

    app "Know-Why.app"

    caveats <<~TEXT
      Apple hasn't checked this app, so macOS blocks it after installing
      and after each update. Try to open it, then allow it in
      System Settings > Privacy & Security with "Open Anyway".
    TEXT
  end
  on_linux do
    url "https://github.com/dnatag/know-why/releases/download/v#{version}/know-why-linux-#{arch}.AppImage"

    app_image "know-why-linux-#{arch}.AppImage", target: "Know-Why.AppImage"
  end

  name "Know-Why"
  desc "Short courses on the code your agents wrote"
  homepage "https://github.com/dnatag/know-why"

  # Not the lessons in ~/.code-tutor and ~/.code-tutor-app: they can't be downloaded again.
  zap trash: [
    "~/.local/share/io.github.dnatag.know-why",
    "~/Library/Caches/io.github.dnatag.know-why",
    "~/Library/WebKit/io.github.dnatag.know-why",
  ]
end
