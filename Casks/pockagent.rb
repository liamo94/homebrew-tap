cask "pockagent" do
  version "0.9.6"
  sha256 "8f6dc828c90d61df1292c6ccd48533c18bfca7bfb22a17a57b7cb6878005f3e5"

  url "https://github.com/liamo94/pockagent/releases/download/v#{version}/pockagent-#{version}-arm64-mac.zip"
  name "pockagent"
  desc "Menu bar chat app for AI models"
  homepage "https://pockagent.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "pockagent.app"

  zap trash: [
    "~/.local/bin/pockagent",
    "~/Library/Application Support/pockagent",
    "~/Library/Caches/co.liamo.pockagent",
    "~/Library/Caches/co.liamo.pockagent.ShipIt",
    "~/Library/Caches/pockagent-helper",
    "~/Library/Caches/pockagent-updater",
    "~/Library/HTTPStorages/co.liamo.pockagent",
    "~/Library/Preferences/co.liamo.pockagent.plist",
    "~/Library/Saved Application State/co.liamo.pockagent.savedState",
  ]
end
