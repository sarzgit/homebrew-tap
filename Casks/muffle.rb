cask "muffle" do
  version "0.2.1"
  sha256 "18d9c1a07dafe828448c11c53a85b0a06e4974f3893d30f63d0955a5cb9f7d87"

  url "https://github.com/sarzgit/muffle/releases/download/v#{version}/Muffle-#{version}.zip"
  name "Muffle"
  desc "Menu bar controls for noise cancelling headphones"
  homepage "https://github.com/sarzgit/muffle"

  depends_on macos: ">= :sonoma"

  app "Muffle.app"
  binary "#{appdir}/Muffle.app/Contents/MacOS/muffle"

  zap trash: [
    "~/Library/Application Support/Muffle",
    "~/Library/Preferences/dev.sarzgit.muffle.plist",
  ]

  caveats <<~EOS
    Muffle isn't notarized yet. If macOS blocks the first launch, open
    System Settings > Privacy & Security and click "Open Anyway".
    At the moment, support is verified for the WH-1000XM6.
  EOS
end
