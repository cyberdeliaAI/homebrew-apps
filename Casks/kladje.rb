cask "kladje" do
  version "0.8.0"
  sha256 "9274ed7bd6c78b366638f7a614ebc4c6fc17160c9360e8f203b46051bab26ce9"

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
