cask "macvulcheck" do
  version "1.0.0"
  sha256 "18cc27c5e8b46067449c49dc3447bbc482373cf7fd04390df7892109ac15b4fd"

  url "https://github.com/AES256Afro/MacVulCheck/releases/download/v#{version}/MacVulCheck-#{version}-macos-universal.zip"
  name "MacVulCheck"
  desc "Vulnerability, virus and malware check with a fix plan"
  homepage "https://github.com/AES256Afro/MacVulCheck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "MacVulCheck.app"

  zap trash: [
    "~/Library/Application Support/MacVulCheck",
    "~/Library/Preferences/io.github.aes256afro.macvulcheck.plist",
    "~/Library/Saved Application State/io.github.aes256afro.macvulcheck.savedState",
  ]
end
