cask "tagcast-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "d962015ce5d6f32e623cd02fae23d173738b5cd95d38bf9b1afee68edb907129",
         intel: "a23cab68b2e1806b1ed735b84b0855d116b4f60bf5b4de593c57265e6eb17ad6"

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
