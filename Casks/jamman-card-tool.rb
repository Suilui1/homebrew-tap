cask "jamman-card-tool" do
  version "3.145.223"
  sha256 "1811e2395544bc40729e68bce9ff7ec6c1439efdf86c7f15c705cb4a1f23ab8d"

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
