<img src="images/icon.png" width="96" align="right" alt="The Hanasu icon: a red speech bubble holding the character あ">

# Hanasu

**Practise speaking a language out loud, with your Mac as the other person.**
Hanasu (話す, "to speak") teaches in ten-minute lessons: hear a phrase, say it,
recall it, then use it in a short conversation. Everything runs on your Mac
with Apple's own speech recognition, voices and Apple Intelligence: no cloud
services, no accounts, no telemetry.

**[Try a lesson in your browser](https://kunalkushwaha.github.io/homebrew-hanasu/)**,
in English, 日本語, or both side by side. For a walk through installing and
using it, with pictures, see the
[guide](https://kunalkushwaha.github.io/homebrew-hanasu/guide.html)
(日本語 / English).

Hanasu was called Japanese Coach until version 0.3.0.

<p align="center">
  <img src="images/conversation.png" width="620" alt="A conversation in the Japanese course: Tanaka has said よろしく おねがいします, and the learner is asked to say “Pleased to meet you” into the microphone">
</p>

## Courses

| Course | Who it is for | Lessons |
|---|---|---|
| Japanese | English speakers starting from zero | 12 |
| English | Japanese speakers | 3 |
| English speaking practice | People who read and write English but are not comfortable speaking it | 3 |

Choose a course from the menu at the bottom of the sidebar. You can switch at
any time: each course keeps its own progress.

In English speaking practice there is nothing to translate. The card describes
the situation, and you find the words yourself:

<p align="center">
  <img src="images/meeting.png" width="620" alt="A conversation in English speaking practice: in the weekly meeting Tom explains why the release should move, and the learner is asked to say they agree with what was just said">
</p>

The two English courses are new and short. The Japanese explanations in the
course for Japanese speakers have not yet been checked by a native speaker.

## Install

```bash
brew install --cask kunalkushwaha/hanasu/hanasu
```

Hanasu isn't notarized by Apple yet, so macOS blocks it the first time you
open it. Go to **System Settings › Privacy & Security** and click **Open
Anyway**.

To update:

```bash
brew update && brew upgrade --cask hanasu
```

`brew update` matters: without it, Homebrew can take up to a day to notice a
new version. **Hanasu › About Hanasu** shows the version you have. macOS asks
for microphone permission again after each update. That's expected until
releases are signed. Your progress and the lessons you added are kept.

### Coming from Japanese Coach

Hanasu is a new cask in a renamed tap, so Homebrew does not upgrade Japanese
Coach in place. Remove the old one, then install Hanasu:

```bash
brew uninstall --cask japanese-coach
brew untap kunalkushwaha/japanese-coach
brew install --cask kunalkushwaha/hanasu/hanasu
```

Leave out `--zap` when you uninstall: your progress and the lessons you added
stay on your Mac, and Hanasu picks them up.

## Requirements

- macOS 27 or later, on a Mac with Apple silicon.
- A microphone, and somewhere you can talk out loud.
- Apple's speech model for the language you are practising, about 350 MB. If
  your Mac does not have it yet, Hanasu downloads it the first time you use
  the microphone or add a lesson file in that course, and shows how far the
  download has got.
- For the "Ask the coach" panel: Apple Intelligence turned on. The lessons
  work without it.

## What's in it

- **Speaking first.** Your Mac listens and checks what you said. In the
  Japanese course no kana or kanji is needed to start.
- **Conversations.** Each lesson ends in a short scene where your Mac plays
  the other person and you answer out loud.
- **See how it sounded.** After you say a line, Hanasu draws the rise and fall
  of your voice beside the lesson voice's, and shows how long the line took,
  where you stopped, and any words your Mac was less sure it heard. It is a
  guide, not a grade: it never decides whether you pass, it says nothing about
  speed, and it can be wrong in a noisy room. Your voice is measured and
  dropped. Nothing you say is kept.
- **Review.** Phrases you have learned come back just before you would forget
  them.
- **Choose the voice.** Pick which of your Mac's voices reads the lessons, in
  any accent of the language, from the Voice menu at the bottom of the
  sidebar. The same menu explains how to download a larger, more natural
  voice from Apple, free.
- **See how you are doing.** The Progress page shows how often you practise,
  how often your Mac understood you on the first try, which phrases need more
  work, and what to do next, for the course you are in. It is worked out on
  your Mac from a record of how each line went. Nothing you say is kept, and
  nothing is sent anywhere.
- **Add your own lessons.** Give the lesson-writing prompt to any AI tool, or
  to a colleague who knows the language, and import the file with **Add
  lessons › Import a lesson file…** The app reviews it before adding it, and
  says so plainly when it finds problems. In the Japanese course the prompt is
  in the same menu. For the two English courses it is in the
  [guide](https://kunalkushwaha.github.io/homebrew-hanasu/guide.html#own-lessons).

In the Japanese course only, for now:

- **Ask the coach.** Questions about the lesson you are on, answered on your
  Mac.

The app's own buttons and instructions are in English in every course.

Release notes are on the [Releases](https://github.com/kunalkushwaha/homebrew-hanasu/releases)
page.

## Uninstall

```bash
brew uninstall --cask hanasu
brew uninstall --zap --cask hanasu   # also removes your progress and added lessons
```
