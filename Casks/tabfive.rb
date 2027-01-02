cask "tabfive" do
  version "1.0.5"
  sha256 "8484ec3b60def97b6bd27b86669df5eabbab02085ae13fd5cd40028da2ac7fa2"

  url "https://github.com/cyberdeliaAI/tabfive-releases/releases/download/v#{version}/TabFive-#{version}.dmg"
  name "TabFive"
  desc "Dual-pane file manager with tabs and keyboard shortcuts"
  homepage "https://tabfive.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "TabFive.app"
end
