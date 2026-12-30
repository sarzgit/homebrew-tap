cask "muffle" do
  version "0.3.0"
  sha256 "30536fda0461877f584e1ac4732ce1ae468fbccb1080be3a19c1aef3c5df8e0e"

  url "https://github.com/sarzgit/muffle/releases/download/v#{version}/Muffle-#{version}.dmg"
  name "Muffle"
  desc "Menu bar controls for Sony noise cancelling headphones"
  homepage "https://github.com/sarzgit/muffle"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Muffle.app"
  binary "#{appdir}/Muffle.app/Contents/MacOS/muffle"

  uninstall quit: "dev.sarzgit.muffle"

  zap trash: [
    "~/Library/Application Support/dev.sarzgit.muffle.instance",
    "~/Library/Application Support/Muffle",
    "~/Library/Preferences/dev.sarzgit.muffle.plist",
  ]

  caveats <<~EOS
    Support is verified for WH-1000XM6 and ULT WEAR (WH-ULT900N).
  EOS
end
