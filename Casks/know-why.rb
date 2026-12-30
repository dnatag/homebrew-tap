cask "know-why" do
  arch arm: "arm64", intel: "x64"

  version "0.6.3"
  sha256 arm:          "6a29a75ec6ce6194da8b257293d0c26bb1173b74951f731d2c5116280a26a759",
         intel:        "e27a9cbd17ee6eb25245d1959aa10131764c83a107d0712c46473439932be4e0",
         arm64_linux:  "a5ce6dbcf655331296bfdb95e1f8290cd1abda0300656a7c27f606b1471d143a",
         x86_64_linux: "49e8eb3e9e7449e398d8697a0236812dc1ebfc5d980278c8239ebcb10f3c4fb2"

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
