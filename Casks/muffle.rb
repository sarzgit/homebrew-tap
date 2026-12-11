cask "muffle" do
  version "0.1.1"
  sha256 "7a90949548e70aa3f3d5110d05bdb076ae6c0947aa2df51f34121799eba4458a"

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
    "~/Library/Application Support/Muffle",
    "~/Library/Preferences/dev.sarzgit.muffle.plist",
  ]

  caveats <<~EOS
    At the moment, support is verified for the WH-1000XM6.
  EOS
end
