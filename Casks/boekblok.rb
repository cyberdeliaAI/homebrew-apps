cask "boekblok" do
  arch arm: "arm64", intel: "x64"

  # Verify both disk images locally with tools/release_cask.py before updating either hash.
  version "0.1.0"
  sha256 arm:   "82bbd6bb289388ad58df2b6c0a98de181430243169271ad411c050dbf8455a26",
         intel: "dd7be2d59c4ffa16b1da192b5c1148a5cb2b2c9f5fb666158337761f044f4c45"

  url "https://github.com/cyberdeliaAI/boekblok-releases/releases/download/v#{version}/Boekblok_#{version}_mac-#{arch}.dmg"
  name "Boekblok"
  desc "Turns Word and Markdown manuscripts into checked ebooks"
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
