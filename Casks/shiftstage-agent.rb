cask "shiftstage-agent" do
  version "1.3.1"
  sha256 "57e9c0b7c5fc99b7d20d6e9ecafb57b6482d054f3d328f9f6f1225d9248b3717"

  url "https://github.com/shiftstage/homebrew-shiftstage/releases/download/v#{version}/ShiftStage-Agent-#{version}.zip"
  name "ShiftStage Agent"
  desc "Agent that serves terminal, files and Git to the ShiftStage phone app"
  homepage "https://shiftstage.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The agent updates itself from a signed manifest; brew upgrade does not fight it.
  auto_updates true
  depends_on macos: :sequoia

  app "ShiftStage Agent.app"

  uninstall quit:       "com.sannikov.shiftstage.agent",
            login_item: "ShiftStage Agent"

  # The keychain is left alone: trusted devices and tokens belong to the user,
  # and the cask does not delete them.
  zap trash: [
    "~/Library/Application Support/ShiftStage Agent",
    "~/Library/Caches/com.sannikov.shiftstage.agent",
    "~/Library/HTTPStorages/com.sannikov.shiftstage.agent",
    "~/Library/Preferences/com.sannikov.shiftstage.agent.plist",
    "~/Library/Saved Application State/com.sannikov.shiftstage.agent.savedState",
  ]
end
