cask "hanasu" do
  version "0.3.2"
  sha256 "d944e7a2ce27ed5ee4552f2a9dde234dabb5694f513ff9c4cefd4879020d4f08"

  url "https://github.com/kunalkushwaha/homebrew-hanasu/releases/download/v#{version}/Hanasu-#{version}-arm64.zip"
  name "Hanasu"
  desc "Speaking-first language tutor that runs on-device"
  homepage "https://github.com/kunalkushwaha/homebrew-hanasu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Hanasu.app"

  # The app was first called Japanese Coach. Its identifier and data folder keep that name, so
  # progress and permissions carry over.
  uninstall quit: "local.JapaneseCoach"

  # Progress and added lessons are the learner's data. Only --zap removes them.
  zap trash: [
    "~/Library/Application Support/JapaneseCoach",
    "~/Library/Preferences/local.JapaneseCoach.plist",
    "~/Library/Saved Application State/local.JapaneseCoach.savedState",
  ]

  caveats <<~EOS
    Hanasu is not notarized by Apple yet, so macOS blocks the first launch.
    Open Hanasu once, then go to System Settings > Privacy & Security and
    click "Open Anyway".

    macOS asks again for microphone permission after each update.
  EOS
end
