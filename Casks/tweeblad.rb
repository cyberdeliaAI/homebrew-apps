cask "tweeblad" do
  # One universal ZIP covers both processors. Verify it locally with tools/release_cask.py.
  version "0.4.1"
  sha256 "27234ad11e2db65ccda963aa919c96d39606091b37512920cf2f4daa6644bfe3"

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
