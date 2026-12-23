cask "hanasu" do
  version "0.3.0"
  sha256 "2073addf37800a393ae602f44e88ba940a4b6b73eb3b59c1a8f431652d941c0b"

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
