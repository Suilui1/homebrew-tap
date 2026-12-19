cask "text-schwaerzen-plus" do
  version "2.10.105"
  sha256 "79fa7a0f2ce9e7798cf11dcc58b33a1da5f847b12ced4457524e927e829afb55"

  on_arm do
    app "Text schwärzen Plus (Apple Silicon).app"
  end
  on_intel do
    app "Text schwärzen Plus (Intel).app"
  end

  url "https://github.com/Suilui1/text-schwaerzen-plus/releases/download/v#{version}/Text-schwaerzen-macos.dmg"
  name "Text schwärzen Plus"
  desc "Text in Bildern, PDFs und Textdateien unkenntlich machen"
  homepage "https://www.julius-k.de/text/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Text schwärzen Plus (Apple Silicon).app"],
        must_succeed: false
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Text schwärzen Plus (Intel).app"],
        must_succeed: false
  end

  caveats <<~EOS
    Die Quarantäne nach dem Download entfernt Homebrew automatisch. Sollte macOS
    beim ersten Start dennoch nach (unbekannter Entwickler) fragen:
    Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen".
    Updates kommen über: brew upgrade --cask text-schwaerzen-plus

    Liegt das Programm schon in /Programme und stammt aus einer DMG oder einem .pkg, meldet
    Homebrew beim ersten Mal »already an App«. Dann hilft:
      brew install --cask --force text-schwaerzen-plus
  EOS
end
