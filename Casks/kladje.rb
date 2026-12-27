cask "kladje" do
  version "0.8.1"
  sha256 "24fe5a22d7d144467066203a8ef34dce4020bc92f15bcbffbbc83d335e5aa1f0"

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
