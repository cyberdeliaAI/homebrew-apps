cask "tabfive" do
  version "1.0.4"
  sha256 "43034e2c13abdc4a9324eb493d49ede28b6555e3072b53406ed0f83c44023e9a"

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
