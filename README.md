# Homebrew tap

Small casks that are not in Homebrew/homebrew-cask.

## Install

```sh
brew tap suilui1/tap
brew trust suilui1/tap                       # Homebrew verlangt das für fremde Taps
brew install --cask i-see-logic-pro
brew install --cask jamman-card-tool
brew install --cask text-schwaerzen-plus
```

| Cask | What it installs | Upstream |
|---|---|---|
| `i-see-logic-pro` | I See Logic Pro, a light theme for Logic Pro | [karlingen/i-see-logic-pro](https://github.com/karlingen/i-see-logic-pro) |
| `jamman-card-tool` | JamMan Card Tool — manage the memory card of the DigiTech JamMan Solo XT (macOS, 8 languages) | [Suilui1/jamman-card-tool](https://github.com/Suilui1/jamman-card-tool) |
| `text-schwaerzen-plus` | Text schwärzen Plus — black out text in images, PDFs and text files | [Suilui1/text-schwaerzen-plus](https://github.com/Suilui1/text-schwaerzen-plus) |

None of the apps is notarized: they are ad-hoc signed. Each cask prints the first-start steps
in its caveats (System Settings → Privacy & Security → “Open Anyway”).

Updating: `brew upgrade --cask <name>`.
