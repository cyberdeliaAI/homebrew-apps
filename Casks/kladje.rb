cask "kladje" do
  version "0.8.2"
  sha256 "2c45728efc72436c4ca77fb7748cad029d762d982b218fdf39b6fd19552d61b8"

  url "https://github.com/cyberdeliaAI/kladje/releases/download/v#{version}/Kladje_#{version}_universal.dmg"
  name "Kladje"
  desc "Calm Markdown editor with live preview"
  homepage "https://kladje.app/"

  # Kladje releases are previews until 1.0, so tags are checked instead of the latest release.
  livecheck do
    url "https://github.com/cyberdeliaAI/kladje.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  auto_updates true
  depends_on :macos

  app "Kladje.app"

  zap trash: [
    "~/Library/Application Support/app.kladje.editor",
    "~/Library/Caches/app.kladje.editor",
    "~/Library/WebKit/app.kladje.editor",
  ]
end
