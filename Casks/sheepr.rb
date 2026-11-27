cask "sheepr" do
  version "0.1.5"
  sha256 "a69f7de521ac17b0e463e2852e41f933ecc2b1c19b7f4dfc10b8902baa322dac"

  url "https://github.com/lukaso/sheepr/releases/download/v#{version}/sheepr-macos-universal.tar.gz"
  name "Sheepr"
  desc "Run a command and kill every process it started, escapees included"
  homepage "https://github.com/lukaso/sheepr"

  depends_on macos: :monterey

  app "Sheepr.app"
  binary "#{appdir}/Sheepr.app/Contents/MacOS/sheepr"

  zap trash: "~/.local/state/sheepr"

  caveats <<~EOS
    Uninstalling does not remove Sheepr's privacy grants. To remove its Full Disk Access, run this
    before you uninstall (macOS may no longer find Sheepr afterwards):
      tccutil reset SystemPolicyAllFiles com.lukaso.sheepr
  EOS
end
