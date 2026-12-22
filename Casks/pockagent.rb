cask "pockagent" do
  version "0.9.1"
  sha256 "3023447352a08e5874f664872dbd67c254c0835bf46adfdb262a49486bd2a69d"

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
  depends_on macos: ">= :sequoia"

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
