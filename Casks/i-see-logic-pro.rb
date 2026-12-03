cask "i-see-logic-pro" do
  version "1.4.0"
  sha256 "2865b97154cc2f90196805d0e06be5ab9011179878aa582dc511736e30cc6aba"

  url "https://github.com/karlingen/i-see-logic-pro/releases/download/v#{version}/ISeeLogicPro-#{version}.zip"
  name "I See Logic Pro"
  desc "Light theme for Logic Pro"
  homepage "https://github.com/karlingen/i-see-logic-pro"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # The bundle itself runs from Sonoma on, so the cask follows the bundle. Logic Pro 13 and
  # macOS 26 are what the app was tested with; the caveats repeat that.
  depends_on macos: :sonoma

  app "I See Logic Pro.app"

  caveats <<~EOS
    The app needs Logic Pro 13.0 (build 7801) and macOS 26 or later; macOS 27.3 works.
    Apple has not notarized this app. Open it once with a right-click on the app
    and "Open", or run:
      xattr -dr com.apple.quarantine "#{appdir}/I See Logic Pro.app"
    The README of the project explains the first start:
      https://github.com/karlingen/i-see-logic-pro#install

    Liegt das Programm schon in /Programme und stammt aus einer DMG oder dem App Store, meldet
    Homebrew beim ersten Mal »already an App«. Dann hilft:
      brew install --cask --force i-see-logic-pro
  EOS
end
