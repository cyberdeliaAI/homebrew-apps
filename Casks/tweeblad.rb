cask "tweeblad" do
  version "0.3.0"
  sha256 "3dceb89d92f567682d47f40989c6fc3bf8ba8d4efa91dd526d8b6906a6edc8f3"

  url "https://github.com/cyberdeliaAI/tweeblad-releases/releases/download/v#{version}/Tweeblad-#{version}-macOS.zip"
  name "Tweeblad"
  desc "Personal agenda that works like a paper one"
  homepage "https://github.com/cyberdeliaAI/tweeblad-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tweeblad.app"

  # No zap: that would also throw away the agenda itself.
  caveats <<~EOS
    Your agenda stays in ~/Library/Application Support/app.organizer.desktop
    after uninstalling. Tweeblad updates itself with Check for Updates.
  EOS
end
