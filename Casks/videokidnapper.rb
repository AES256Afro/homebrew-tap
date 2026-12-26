cask "videokidnapper" do
  arch arm: "arm64", intel: "x86_64"

  version "1.10.1"
  sha256 arm:   "2e8f2840044662be885994382b7f109f23a0ead8bc13a1c21b39165f3f194082",
         intel: "b514b336394b2c70d6e7674c2d62869451c51df63b980caf05f7afa95e4e7700"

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
