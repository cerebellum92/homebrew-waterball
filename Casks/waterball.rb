cask "waterball" do
  version "0.1.17"
  sha256 "313e20283116a85c211963fb135a6de67cf2d7c9f212fe2b662ba2ce8cb5c303"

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
