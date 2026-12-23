cask "japanese-coach" do
  version "0.2.0"
  sha256 "e6f0edca8d9e9a23cee8459229371ecc80366e7ad00e50eb2a490a54b99f8669"

  url "https://github.com/kunalkushwaha/homebrew-japanese-coach/releases/download/v#{version}/JapaneseCoach-#{version}-arm64.zip"
  name "Japanese Coach"
  desc "Speaking-first Japanese tutor that runs on-device"
  homepage "https://github.com/kunalkushwaha/homebrew-japanese-coach"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "JapaneseCoach.app"

  uninstall quit: "local.JapaneseCoach"

  # Progress and added lessons are the learner's data. Only --zap removes them.
  zap trash: [
    "~/Library/Application Support/JapaneseCoach",
    "~/Library/Preferences/local.JapaneseCoach.plist",
    "~/Library/Saved Application State/local.JapaneseCoach.savedState",
  ]

  caveats <<~EOS
    Japanese Coach is not notarized by Apple yet, so macOS blocks the first launch.
    Open Japanese Coach once, then go to System Settings > Privacy & Security and
    click "Open Anyway".

    macOS asks again for microphone permission after each update.
  EOS
end
