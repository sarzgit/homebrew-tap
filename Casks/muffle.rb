cask "muffle" do
  version "0.4.1"
  sha256 "3ea9d643c40fef219ef80af6a57a8d391386b1f07ea3db2e16db188dc6afd263"

  url "https://github.com/sarzgit/muffle/releases/download/v#{version}/Muffle-#{version}.zip"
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
