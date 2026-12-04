cask "text-schwaerzen-plus" do
  version "2.10.71"
  sha256 "59fdea73285060ddc01fea97a4a99300e17a212206764c32e374ddbf02b352dd"

  url "https://github.com/Suilui1/text-schwaerzen-plus/releases/download/v#{version}/Text-schwaerzen-macos.dmg"
  name "Text schwärzen Plus"
  desc "Text in Bildern, PDFs und Textdateien unkenntlich machen"
  homepage "https://www.julius-k.de/text/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Text schwärzen Plus.app"

  caveats <<~EOS
    Beim ersten Start fragt macOS nach (unbekannter Entwickler):
    Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen".
    Updates kommen über: brew upgrade --cask text-schwaerzen-plus

    Liegt das Programm schon in /Programme und stammt aus einer DMG oder einem .pkg, meldet
    Homebrew beim ersten Mal »already an App«. Dann hilft:
      brew install --cask --force text-schwaerzen-plus
  EOS
end
