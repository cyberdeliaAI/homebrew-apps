cask "boekblok" do
  arch arm: "arm64", intel: "x64"

  # Verify both disk images locally with tools/release_cask.py before updating either hash.
  version "0.3.0"
  sha256 arm:   "e42fd9214dc494d54632a2203b6c68aef0241a9cab9625dcc65a75f701ceaf3b",
         intel: "7d17078ef4580cd22520224e8854e72093017e1c65989b847de9ae42fdd61c5e"

  url "https://github.com/cyberdeliaAI/boekblok-releases/releases/download/v#{version}/Boekblok_#{version}_mac-#{arch}.dmg"
  name "Boekblok"
  desc "Ebook editor with live preview and EPUB validation"
  homepage "https://boekblok.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Boekblok.app"

  # No zap: that would also throw away the themes and shared pages someone made.
  caveats <<~EOS
    Your books stay in the folders you chose. Your themes, shared pages and
    settings stay in ~/Library/Application Support/app.boekblok.desktop
    after uninstalling.
  EOS
end
