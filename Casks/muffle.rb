cask "muffle" do
  version "0.5.3"
  sha256 "9a29e83e53fdb68b64548fe5ffcff7e9de07471066063ffc3aa9e92bcd6d5beb"

  url "https://github.com/sarzgit/muffle/releases/download/v#{version}/Muffle-#{version}.dmg"
  name "Muffle"
  desc "Menu bar controls for Sony noise cancelling headphones"
  homepage "https://github.com/sarzgit/muffle"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Muffle.app"
  binary "#{appdir}/Muffle.app/Contents/MacOS/muffle"

  zap trash: [
    "~/Library/Application Support/Muffle",
    "~/Library/Preferences/dev.sarzgit.muffle.plist",
  ]

  caveats <<~EOS
    At the moment, support is verified for the WH-1000XM6.
  EOS
end
