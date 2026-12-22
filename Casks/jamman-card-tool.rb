cask "jamman-card-tool" do
  version "3.145.246"
  sha256 "bb8cd5355a25c551d5eca109df90a2ff4bb34c6ccf77d9fe0aa235a2cd730485"

  url "https://github.com/Suilui1/jamman-card-tool/releases/download/v#{version}/JamMan-Card-Tool-macos.dmg"
  name "JamMan Card Tool"
  desc "Speicherkarte des JamMan Solo XT verwalten (auch über USB)"
  homepage "https://www.julius-k.de/tool/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "JamMan Card Tool.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/JamMan Card Tool.app"],
        must_succeed: false
  end

  caveats <<~EOS
    Die Quarantäne nach dem Download entfernt Homebrew automatisch. Sollte macOS
    beim ersten Start dennoch nach (unbekannter Entwickler) fragen:
    Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen".
    Updates kommen über: brew upgrade --cask jamman-card-tool

    Liegt das Programm schon in /Programme und stammt aus einer DMG oder einem .pkg, meldet
    Homebrew beim ersten Mal »already an App«. Dann hilft:
      brew install --cask --force jamman-card-tool
  EOS
end
