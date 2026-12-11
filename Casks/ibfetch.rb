cask "ibfetch" do
  arch arm: "arm64", intel: "x64"

  version "1.8.4"
  sha256 arm:   "1b9f2fd26b51c1c2b308c824685e19c2871ee4fb88fc8dca40203ec7c240d405",
         intel: "ed57b1332314c786f612cca46cac46693a59320132d5bb441d41dfa2dbe16ab8"

  url "https://github.com/cyberdeliaAI/ibfetch/releases/download/v#{version}/ibfetch-#{version}-macos-#{arch}.zip"
  name "ibfetch"
  desc "Selective music downloader for iBroadcast"
  homepage "https://github.com/cyberdeliaAI/ibfetch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ibfetch.app"
  binary "#{appdir}/ibfetch.app/Contents/MacOS/ibfetch", target: "ibfetch-cli"

  caveats <<~EOS
    Quit ibfetch before upgrading. Open ibfetch from Applications for the native window.
    Run ibfetch-cli gui for the local browser interface, or ibfetch-cli --help for commands.
    Music, settings and sign-in records remain after uninstalling.
    Update this Homebrew copy with brew upgrade --cask cyberdeliaAI/apps/ibfetch.

    The Mac downloads are Developer ID signed and notarized by Apple,
    with the notarization ticket attached.
  EOS
end
