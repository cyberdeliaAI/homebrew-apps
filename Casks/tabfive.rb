cask "tabfive" do
  version "1.0.4"
  sha256 "166febed0f719afe3e0790a4f37da39a910acfc886d97cf7fa06c7812aca6266"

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
