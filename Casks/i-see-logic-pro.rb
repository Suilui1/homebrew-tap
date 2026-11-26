cask "i-see-logic-pro" do
  version "1.4.0"
  sha256 "2865b97154cc2f90196805d0e06be5ab9011179878aa582dc511736e30cc6aba"

  url "https://github.com/karlingen/i-see-logic-pro/releases/download/v#{version}/ISeeLogicPro-#{version}.zip",
      verified: "github.com/karlingen/i-see-logic-pro/"
  name "I See Logic Pro"
  desc "Light theme for Logic Pro"
  homepage "https://github.com/karlingen/i-see-logic-pro"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "I See Logic Pro.app"

  caveats <<~EOS
    Apple has not notarized this app. Open it once with a right-click on the app
    and "Open", or run:
      xattr -dr com.apple.quarantine "#{appdir}/I See Logic Pro.app"
    The README of the project explains the first start:
      https://github.com/karlingen/i-see-logic-pro#install
  EOS
end
