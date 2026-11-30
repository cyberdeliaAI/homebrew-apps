cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "29af3f9638a6698004daa94b37308b987a561ba2b76ef4a6785aa66c68c48dc1",
         intel: "f724c0fb0a24b3cc294b6647936a9b618302d0812fc2672942214f8a97425f94"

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
