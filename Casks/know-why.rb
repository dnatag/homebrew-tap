cask "know-why" do
  arch arm: "arm64", intel: "x64"

  version "0.6.1"
  sha256 arm:          "9e4c49a78bef958855fc6d22eeafeb7e04375e4f1fe1be684010d0e6f7b8755d",
         intel:        "35e3cd8bde74e8c600bdb813f069de4ae5870dbbe4299184ff969e9771dbbf01",
         arm64_linux:  "749d1740456091707fe712b50a21bb880f75442e954bd5ea36e5ffad3e5cdfc3",
         x86_64_linux: "d2a59efe79ad1dd00c654063eb7ab03d97c31b7a5f1562c97126e879ed89f159"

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

  # Not the lessons in ~/.know-why: they can't be downloaded again.
  zap trash: [
    "~/.local/share/io.github.dnatag.know-why",
    "~/Library/Caches/io.github.dnatag.know-why",
    "~/Library/WebKit/io.github.dnatag.know-why",
  ]
end
