cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "05d4c7e4a2f733e112b26e30be0f2cf3f5458aa569ac84ae54b9b01cda786fa8",
         intel: "c1e0103c37db8ff654e7363ad6a399079967ac48e8b075ef5b59955baff8e19d"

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
