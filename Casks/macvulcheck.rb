cask "macvulcheck" do
  version "1.1.0"
  sha256 "e4803be2d350155c594596692b5665fae2467bb1af1d64316a6a77ea83c246f6"

  url "https://github.com/AES256Afro/MacVulCheck/releases/download/v#{version}/MacVulCheck-#{version}-macos-universal.zip"
  name "MacVulCheck"
  desc "Vulnerability, virus and malware check with a fix plan"
  homepage "https://github.com/AES256Afro/MacVulCheck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "MacVulCheck.app"

  zap trash: [
    "~/Library/Application Support/MacVulCheck",
    "~/Library/Preferences/io.github.aes256afro.macvulcheck.plist",
    "~/Library/Saved Application State/io.github.aes256afro.macvulcheck.savedState",
  ]
end
