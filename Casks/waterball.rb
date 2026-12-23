cask "waterball" do
  version "0.1.16"
  sha256 "b52b3f8357a310586104ccbd71512af5b806a40dc528182703737d14c2c89131"

  url "https://github.com/cerebellum92/waterball/releases/download/v#{version}/Waterball_v#{version}_macOS.dmg"
  name "Waterball"
  desc "Cross-platform BBS terminal client with live chat and UAO support"
  homepage "https://github.com/cerebellum92/waterball"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Waterball.app"

  caveats <<~EOS
    Waterball is ad-hoc signed. If macOS Gatekeeper blocks first launch or upgrade, run:
      xattr -cr /Applications/Waterball.app
    Or open System Settings -> Privacy & Security -> Open Anyway.
  EOS

  zap trash: [
    "~/Library/Application Support/com.waterball.bbs",
    "~/Library/Caches/com.waterball.bbs",
    "~/Library/Preferences/com.waterball.bbs.plist",
  ]
end
