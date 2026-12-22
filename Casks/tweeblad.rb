cask "tweeblad" do
  version "0.4.0"
  sha256 "2f4355ca0fc694d40a79387022ae24a2eacf3be0578ea717b20dcf685efaff33"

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
