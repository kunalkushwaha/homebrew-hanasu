<img src="images/icon.png" width="96" align="right" alt="The Japanese Coach icon: a red speech bubble holding the character あ">

# Japanese Coach for Homebrew

**Learn to speak Japanese from zero, by speaking.** Japanese Coach teaches
conversational Japanese in ten-minute lessons: hear a phrase, say it, recall
it, then use it in a short conversation where your Mac plays the other person.
Everything runs on your Mac with Apple's own speech recognition, voices and
Apple Intelligence: no cloud services, no accounts, no telemetry.

<p align="center">
  <img src="images/conversation.png" width="620" alt="A conversation in Japanese Coach: Tanaka has said よろしく おねがいします, and the learner is asked to say “Pleased to meet you” into the microphone">
</p>

## Install

```bash
brew install --cask kunalkushwaha/japanese-coach/japanese-coach
```

Japanese Coach isn't notarized by Apple yet, so macOS blocks it the first time
you open it. Go to **System Settings › Privacy & Security** and click **Open
Anyway**.

To update, run `brew upgrade --cask japanese-coach`. macOS asks for microphone
permission again after each update. That's expected until releases are signed.
Your progress and the lessons you added are kept.

## Requirements

- macOS 27 or later, on a Mac with Apple silicon.
- A microphone, and somewhere you can talk out loud.
- Apple's Japanese speech model. Japanese Coach downloads it the first time
  you use the microphone.
- For the "Ask the coach" panel: Apple Intelligence turned on. The lessons
  work without it.

## What's in it

- **Twelve lessons for complete beginners**, in three units: first meetings,
  conversation hacks (what to say when you don't understand, how to buy time)
  and everyday office Japanese.
- **Speaking first.** Your Mac listens and checks what you said. No kana or
  kanji is needed to start.
- **Review.** Phrases you have learned come back just before you would forget
  them.
- **See how you are doing.** The Progress page shows how often you practise,
  how often your Mac understood you on the first try, which phrases need more
  work, and what to do next. It is worked out on your Mac from a record of how
  each line went. Nothing you say is kept, and nothing is sent anywhere.
- **Ask the coach.** Questions about the lesson you are on, answered on your
  Mac.
- **Add your own lessons.** Copy the lesson-writing prompt from the app, give
  it to any AI tool or a Japanese-speaking colleague, and import the file. The
  app reviews it before adding it, and says so plainly when it finds problems.

Release notes are on the [Releases](https://github.com/kunalkushwaha/homebrew-japanese-coach/releases)
page.

## Uninstall

```bash
brew uninstall --cask japanese-coach
brew uninstall --zap --cask japanese-coach   # also removes your progress and added lessons
```
