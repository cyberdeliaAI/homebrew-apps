cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "1b0ec74d9a2e468ced95bf8bab67c06dafa4cd4a87e5ebb022efbd81195761d2",
         intel: "3da1a585b644cafede84190496368a42f1de3bf1bb8b461754dbd72b9f507086"

  url "https://github.com/cyberdeliaAI/tagcast-lite/releases/download/v#{version}/tagcast-lite-#{version}-macos-#{arch}.zip"
  name "Tagcast Lite"
  desc "Lightweight desktop player for iBroadcast"
  homepage "https://github.com/cyberdeliaAI/tagcast-lite"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Tagcast Lite.app"
end
