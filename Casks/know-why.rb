cask "know-why" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:          "59ed57d7cdb339d5348c197d1022e6ec1dbf3fa4add8b4c01221b11e4498c182",
         intel:        "e3228b28f968bbe193ce6ce15edaaf8d0c2620407f1e389b9cf0af1d65b6630a",
         arm64_linux:  "0dbb04e99ccfec6538766a6b5df61552ba5c954f2c42ef6b4a65384962d5a41c",
         x86_64_linux: "ebddccc54370262789b70a3c4de480c76ba81680202eb64db7731d9862035f10"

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
