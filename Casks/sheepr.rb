cask "sheepr" do
  version "0.1.4"
  sha256 "4522bd7cacba1ecd8d43f7f1a967fd0aad5908f8499ebf943c73d87fe9f4ceb6"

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
