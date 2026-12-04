cask "jamman-card-tool" do
  version "3.145.61"
  sha256 "68ae4557a7f033dfba3a0d75d97bb13af2b544e29bae936583c8cf733a06ad9a"

  url "https://github.com/Suilui1/jamman-card-tool/releases/download/v#{version}/JamMan-Card-Tool-macos.dmg"
  name "JamMan Card Tool"
  desc "Speicherkarte des JamMan Solo XT verwalten (auch über USB)"
  homepage "https://www.julius-k.de/tool/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "JamMan Card Tool.app"

  caveats <<~EOS
    Beim ersten Start fragt macOS nach (unbekannter Entwickler):
    Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen".
    Updates kommen über: brew upgrade --cask jamman-card-tool

    Liegt das Programm schon in /Programme und stammt aus einer DMG oder einem .pkg, meldet
    Homebrew beim ersten Mal »already an App«. Dann hilft:
      brew install --cask --force jamman-card-tool
  EOS
end
