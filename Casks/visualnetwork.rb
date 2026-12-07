cask "visualnetwork" do
  version "0.4.3"
  sha256 "f1a52059c0520e2aeb5580d0ac8c6a5161aea9160a32bd750d2988fda13588cd"

  url "https://github.com/AES256Afro/VisualNetwork/releases/download/v#{version}/VisualNetwork-#{version}-macos-universal.zip"
  name "VisualNetwork"
  desc "Map devices, open ports and connections on the local network"
  homepage "https://github.com/AES256Afro/VisualNetwork"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "VisualNetwork.app"

  zap trash: [
    "~/Library/Application Support/VisualNetwork",
    "~/Library/Caches/io.github.aes256afro.visualnetwork",
    "~/Library/Preferences/io.github.aes256afro.visualnetwork.plist",
    "~/Library/Saved Application State/io.github.aes256afro.visualnetwork.savedState",
    "~/Library/WebKit/io.github.aes256afro.visualnetwork",
  ]
end
