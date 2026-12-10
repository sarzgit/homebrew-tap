cask "muffle" do
  version "0.2.0"
  sha256 "8f2304a5fc99be120b905a3dc0b81e97133a8e4d24f084898616c5e5dfcee902"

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
