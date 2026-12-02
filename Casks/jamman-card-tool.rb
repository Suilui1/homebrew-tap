cask "jamman-card-tool" do
  version "3.145.46"
  sha256 "12e0615e3d16bd480d3ee58d443afdf02cf9ae3de9dce858b1394db7e6547198"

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
  EOS
end
