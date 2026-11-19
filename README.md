<p align="center">
  <a href="https://visor.chadlefort.com">
    <img alt="Visor: your local development agent, walking each item through Research, Branch, Reproduce, Implement, Validate, Review, Publish and Babysit" src=".github/assets/banner@2x.png" width="100%">
  </a>
</p>

<p align="center">
  The Homebrew tap for <a href="https://visor.chadlefort.com">Visor</a>, your local development agent. It walks tasks from research to green pull requests, through
  <strong>Research → Branch → Reproduce → Implement → Validate → Review → Publish → Babysit</strong>,
  with one <a href="https://pi.dev">Pi</a> agent conversation per task.
</p>

<p align="center">
  <a href="https://visor.chadlefort.com">Website</a> · <a href="https://visor.chadlefort.com/docs/">Docs</a> · <a href="https://www.youtube.com/watch?v=DRUyw0sQ750">Watch the tour</a> · <a href="https://www.youtube.com/watch?v=UkMTBYWaXek">Why I built it</a>
</p>

## Install

```sh
brew install --cask chadlefort/visor/visor
```

That one command adds the tap, downloads the DMG from Visor's [latest release](https://github.com/ChadLefort/visor/releases/latest), checks it against the release's checksum and puts Visor in Applications. Open it from there and the first launch walks you through setup.

## What's in the app

Manual mode pauses after each stage for your approval, and Auto keeps going until something blocks it. Workflow agents never merge a pull request or push the default branch. You merge from the app yourself.

Around that workflow:

- A browser pane beside the chat. Pick an element and Visor gets its selector, styles and a screenshot.
- iOS simulators and Android emulators beside the conversation, to tap, scroll and type in.
- Live mockups. Ask for options, then pick one with a click.
- Guided review of a pull request, its checks and its stack, then merge from the app.
- A code editor where you comment on a line and send it to the conversation.
- Plain chats, projects, todos and crons.
- The `visor` CLI, with a terminal UI for what needs you, your running worktrees and AI usage.

<p align="center">
  <a href="https://www.youtube.com/watch?v=DRUyw0sQ750">
    <img alt="Watch the Visor tour on YouTube" src=".github/assets/tour-thumbnail.jpg" width="640">
  </a>
</p>

Read [how Visor works](https://visor.chadlefort.com/docs/getting-started/how-visor-works/) for the workflow and its limits.

## Requirements

- A Mac with Apple silicon
- macOS Sequoia or later
- `git`. If `git --version` asks you to install the command line developer tools, accept, or run `xcode-select --install`.

Visor brings its own Bun, `visor` CLI and backend, so you don't need Node, Bun or a checkout of the code.

Not on a Mac, or rather skip Homebrew? There's a [DMG](https://visor.chadlefort.com/docs/install/macos/), [Linux packages](https://visor.chadlefort.com/docs/install/linux/) and a way to [build from source](https://visor.chadlefort.com/docs/install/from-source/).

## Update

Stop Visor's backend and quit Visor first. Choose **Stop Backend** from the Visor menu, then press ⌘Q. Then:

```sh
brew upgrade --cask visor
```

Every release is signed with the same Developer ID, so Visor keeps the macOS permissions you gave it.

## Uninstall

Stop the backend and quit Visor, then:

```sh
brew uninstall --cask visor
```

That removes the app and keeps your profile in `~/.config/visor`. To delete your conversations, settings and saved connector secrets too, along with the app's browser data, zap it instead:

```sh
brew uninstall --zap --cask visor
```

Zap can't be undone. Visor also keeps a copy of your shell environment in your keychain. To remove it, search Keychain Access for `dev.visor.desktop` and delete the item.

## Signing

Visor is signed with an Apple Developer ID and notarized by Apple, and each release staples Apple's approval to the app so Gatekeeper can check it offline. To check your copy:

```sh
spctl -a -vv /Applications/Visor.app
```

It should say `accepted` with `source=Notarized Developer ID`. See [how the Mac app is signed](https://visor.chadlefort.com/docs/install/macos/#how-the-mac-app-is-signed) for more.

Something not working? Start with [troubleshooting](https://visor.chadlefort.com/docs/troubleshooting/).

## Maintaining the cask

`Casks/visor.rb` is generated, so don't edit it by hand. Once a release is public, run this from a Visor checkout that sits next to this repository:

```sh
bun run release:cask
```

It takes the version from `apps/app/package.json` and the DMG's checksum from the release's `.sha256`, then rewrites `Casks/visor.rb`. To write a specific release, pass its version, as in `bun run release:cask 0.1.0`. Commit and push the result, and the next `brew update` picks it up.
