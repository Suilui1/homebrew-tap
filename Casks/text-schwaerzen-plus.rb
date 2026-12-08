cask "text-schwaerzen-plus" do
  version "2.10.87"
  sha256 "e47c59bcb0394db14164ccd458b5b0440ed7c94bd7b46b1cb87b31a0546d40a1"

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
