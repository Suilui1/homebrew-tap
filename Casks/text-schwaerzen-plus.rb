cask "text-schwaerzen-plus" do
  version "2.10.92"
  sha256 "0005c587a22c9280a36ee0466e8d687212b2f9d99ba34c9e981bed7e287607ce"

  url "https://github.com/Suilui1/text-schwaerzen-plus/releases/download/v#{version}/Text-schwaerzen-macos.dmg"
  name "Text schwärzen Plus"
  desc "Text in Bildern, PDFs und Textdateien unkenntlich machen"
  homepage "https://www.julius-k.de/text/"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_arm do
    app "Text schwärzen Plus (Apple Silicon).app"
  end

  on_intel do
    app "Text schwärzen Plus (Intel).app"
  end

  caveats <<~EOS
    Beim ersten Start fragt macOS nach (unbekannter Entwickler):
    Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen".
    Updates kommen über: brew upgrade --cask text-schwaerzen-plus

    Liegt das Programm schon in /Programme und stammt aus einer DMG oder einem .pkg, meldet
    Homebrew beim ersten Mal »already an App«. Dann hilft:
      brew install --cask --force text-schwaerzen-plus
  EOS
end