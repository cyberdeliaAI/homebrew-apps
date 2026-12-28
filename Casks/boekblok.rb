cask "boekblok" do
  arch arm: "arm64", intel: "x64"

  # Verify both disk images locally with tools/release_cask.py before updating either hash.
  version "0.2.0"
  sha256 arm:   "d2c8787679d40fbc00bb220404a7092dbb380845a80db3b828ca8980cbe6186b",
         intel: "dfd71e4126373e028defd08cbcf15c5e277a0db4e28eb88f90181385dde9a759"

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
