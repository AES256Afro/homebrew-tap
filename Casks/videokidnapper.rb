cask "videokidnapper" do
  arch arm: "arm64", intel: "x86_64"

  version "1.9.3"
  sha256 arm:   "4518df4953e9796b4174186ddf37c841a17dfcaa1b0f6c35f46ceaee9e844a1a",
         intel: "da40bf0529195054359c211e3dfddcb9c3cab55eb6ab0e3ac122c93bccf8c0e4"

  url "https://github.com/AES256Afro/VideoKidnapper/releases/download/v#{version}/VideoKidnapper-#{version}-macos-#{arch}.dmg"
  name "VideoKidnapper"
  desc "Trim videos, add captions and stickers, and export GIF, MP4 or MP3"
  homepage "https://github.com/AES256Afro/VideoKidnapper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "VideoKidnapper.app"

  zap trash: [
    "~/.videokidnapper_crash.log",
    "~/.videokidnapper_settings.json",
    "~/.videokidnapper_temp",
    "~/Library/Preferences/com.aes256.videokidnapper.plist",
    "~/Library/Saved Application State/com.aes256.videokidnapper.savedState",
  ]
end
