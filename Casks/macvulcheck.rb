cask "macvulcheck" do
  version "1.0.1"
  sha256 "53d7030e84d8545858c6bb3d20ea43250e25ba8137fc005fdf58b02291337f1b"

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
