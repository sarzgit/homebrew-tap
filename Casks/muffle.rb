cask "muffle" do
  version "0.3.0"
  sha256 "a230dd39eba2620232d993649babc533bedb7be28b16fd1b198037a7507aa6bf"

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
    At the moment, support is verified for the WH-1000XM6.
  EOS
end
