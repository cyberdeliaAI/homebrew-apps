cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.7.1"
  sha256 arm:   "81d88c3c08cbeeb82be68a2889c066de3c835d78b2a42eb0a0de4b72a2b900dd",
         intel: "dcc05250e851294881d7b023095ffdda257e58bfd8935916d5c03603099d2b9a"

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
