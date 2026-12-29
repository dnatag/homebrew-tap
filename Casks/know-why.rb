cask "know-why" do
  arch arm: "arm64", intel: "x64"

  version "0.6.2"
  sha256 arm:          "62198fa6727c8360e236ff127400ffe4280ba1449f46455cd0208b447b9a06f4",
         intel:        "329a72de9ad735ea095a72f2354c335ef06ed35c61ce10d409b4a567faf92e5a",
         arm64_linux:  "07dec41a434550ba461c624f13f2b19dc74865f7877098b9eaf17c45a5f445ff",
         x86_64_linux: "5b409d65fafc4589ca788b5b0d660933d576fb9af166bf60a5006f99541bc6ae"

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
