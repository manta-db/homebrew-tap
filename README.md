# Homebrew tap for Manta

[Manta](https://mantadb.dev) is a database client for macOS, Windows and Linux. Coding agents work on your data in it, and every write waits for your approval.

```sh
brew install --cask manta-db/tap/manta
```

The app and the `manta` command are both installed. Manta is not notarized by Apple yet, so macOS blocks it the first time you open it. To allow it, go to **System Settings → Privacy & Security** and choose **Open Anyway**.

A workflow in this repository points the cask at each new [release](https://github.com/manta-db/manta/releases).
