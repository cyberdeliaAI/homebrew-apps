cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.8.2"
  sha256 arm:   "24c80cb9a13e146fec46c877095647d6f480e5ba31ec4f93594eba12614e6981",
         intel: "cc45c942e832cbd9587beb39761685a077bc7aa30916b927d001e1cad12e5b4c"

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
