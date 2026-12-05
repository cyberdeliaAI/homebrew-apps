cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "1865b3b4786b57a7fd31d83d85819e190937d9c5c4af539d3cda941c7066ef71",
         intel: "bea13a292d79cfb0eb3e45fc2a20d57daafb31365522562d780b5ae2d58abaf1"

  url "https://github.com/cyberdeliaAI/tagcast-lite/releases/download/v#{version}/tagcast-lite-#{version}-macos-#{arch}.zip"
  name "Tagcast Lite"
  desc "Lightweight, read-only iBroadcast player"
  homepage "https://github.com/cyberdeliaAI/tagcast-lite"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Tagcast Lite.app"
end
