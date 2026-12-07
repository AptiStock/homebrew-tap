cask "aptistockx" do
  version "3.1.1"
  sha256 "94db1d31a06bdde6a26f24169d28d6f7c42615f661aace5a348c290c22c68fa1"

  url "https://downloads.aptistock.com/3.1/AptiStockX-#{version}-macOS-universal.dmg"
  name "AptiStockX"
  desc "Desktop stock analysis and portfolio research app"
  homepage "https://aptistock.com/"

  livecheck do
    url "https://aptistock.com/download"
    regex(/AptiStockX[._-]v?(\d+(?:\.\d+)+)[._-]macOS[._-]universal\.dmg/i)
  end

  depends_on :macos

  app "AptiStockX.app"

  zap trash: [
    "~/Library/Application Support/AptiStockX",
    "~/Library/Preferences/com.aptistock.aptistockx.plist",
    "~/Library/Saved Application State/com.aptistock.aptistockx.savedState",
  ]
end
