cask "sprokkel" do
  version "0.1.0"
  sha256 "7530338a3059f68f59c87659ace0deb3bc16839b974d2139dda9046f828a10a9"

  url "https://github.com/cyberdeliaAI/sprokkel-releases/releases/download/v#{version}/Sprokkel-#{version}-macOS.zip"
  name "Sprokkel"
  desc "Collects the pictures and other media of a website in a folder"
  homepage "https://github.com/cyberdeliaAI/sprokkel-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Sprokkel.app"

  # No zap: that would also throw away the projects and the rules someone wrote.
  caveats <<~EOS
    Your projects and rules stay in ~/Library/Application Support/Sprokkel
    after uninstalling, and downloaded files stay in their own folders.
  EOS
end
