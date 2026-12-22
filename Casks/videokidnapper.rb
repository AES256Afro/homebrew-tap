cask "videokidnapper" do
  arch arm: "arm64", intel: "x86_64"

  version "1.10.0"
  sha256 arm:   "c5cb50171b8fef1d9a2ecc6c7e493d90882a387f8f4fd07eed770ba552d6dac6",
         intel: "1dda91a129548c7709bcb6ef4ce7e2ada34ee865ec18ca76c1cfc4ebbdcb043f"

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
