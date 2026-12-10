cask "muffle" do
  version "0.4.0"
  sha256 "ef7f685ad4af0bc83356a030f00ad7daa8157259238ac2756f38b698d49a6be0"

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
