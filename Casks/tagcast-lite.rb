cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.8.1"
  sha256 arm:   "4985b88d13fee4d3bfd0b67d6c211ff9f45e788194295b33a332ead2dd8a740e",
         intel: "7a514b7342af4fe929a1c819df403850a091c67db70885f00597f88a906d1a3a"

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
