cask "meeting-pilot" do
  version "0.4.0"
  sha256 "f4d433269e1815b5d0ab17898149be4389baa709dffe9b759b080b1a972a0fb1"

  url "https://github.com/mard4/meeting-pilot/releases/download/v#{version}/MeetingPilot.dmg"
  name "Meeting Pilot"
  desc "Records Teams meetings, transcribes them on-device and publishes summaries"
  homepage "https://meetingpilotapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Meeting Pilot.app"

  zap trash: [
    "~/Library/Application Support/Meeting Pilot",
    "~/Library/Caches/io.github.mard4.MeetingPilot",
    "~/Library/HTTPStorages/io.github.mard4.MeetingPilot",
    "~/Library/Preferences/io.github.mard4.MeetingPilot.plist",
    "~/Library/Saved Application State/io.github.mard4.MeetingPilot.savedState",
  ]
end
