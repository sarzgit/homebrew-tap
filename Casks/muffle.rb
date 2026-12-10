cask "muffle" do
  version "0.4.2"
  sha256 "c623c5123fa5d1f4a48afb09c91666f4556ecb60a87aa8f22d63e99255a9e6df"

  url "https://github.com/sarzgit/muffle/releases/download/v#{version}/Muffle-#{version}.dmg"
  name "Muffle"
  desc "Menu bar controls for Sony noise cancelling headphones"
  homepage "https://github.com/sarzgit/muffle"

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
