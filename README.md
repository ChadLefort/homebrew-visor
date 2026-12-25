<p align="center">
  <a href="https://visor.chadlefort.com">
    <img alt="Visor: work with your agents side by side" src=".github/assets/banner@2x.png" width="100%">
  </a>
</p>

<p align="center">
  The Homebrew tap for <a href="https://visor.chadlefort.com">Visor</a>, an app for working with coding agents side by side.
  It takes tasks from research to green pull requests, on the model accounts you already have.
</p>

<p align="center">
  <a href="https://visor.chadlefort.com">Website</a> · <a href="https://visor.chadlefort.com/docs/">Docs</a> · <a href="https://www.youtube.com/watch?v=bqJSAPywiHs">Watch the tour</a> · <a href="https://www.youtube.com/watch?v=-MimWBgCVzg">Why I built it</a>
</p>

## Install

```sh
brew install --cask chadlefort/visor/visor
```

That one command adds the tap, downloads the DMG from Visor's [latest release](https://github.com/ChadLefort/visor/releases/latest), checks it against the release's checksum and puts Visor in Applications. Open it from there and the first launch walks you through setup.

The tap has three casks:

| Cask                | What you get                                                                                                                                                  |
| ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `visor`             | The Mac app                                                                                                                                                   |
| `visor-cli`         | [Visor for the terminal](https://visor.chadlefort.com/docs/install/terminal/), without the app. It runs on a Mac with Apple silicon and on Linux              |
| `multiplexer-links` | [Multiplexer Links](https://github.com/ChadLefort/multiplexer-links), a small Mac app that opens Visor's Neovim links in a new tab of Rex, tmux or Herdr |

Install the others the same way, as in `brew install --cask chadlefort/visor/visor-cli`.

## What's in the app

- **Panes.** Open anything beside anything. Chats, files, terminals and the browser split the window, or take a tab of their own.
- **Terminals.** Your [Rex](https://www.superlogical.com/rex) sessions from all your machines, as panes beside the chat.
- **Workflows.** Eight stages for a ticket, three for a small fix, one for research, or your own. Each stage waits for your OK, or runs on Auto.
- **Orchestrate.** Big work splits up across the models and machines you pick, then comes back as one.
- **VMs.** Give a chat its own VM, with its own checkout and dev servers.
- **Needs you.** One list of what's waiting on you, at the top of the sidebar.

There's also a code editor, a git graph, dev tools, emulators, crons, memory, GitHub and Jira pages and the `visor` CLI.

<p align="center">
  <a href="https://www.youtube.com/watch?v=bqJSAPywiHs">
    <img alt="Watch the Visor tour on YouTube" src=".github/assets/tour-thumbnail.jpg" width="640">
  </a>
</p>

Read [how Visor works](https://visor.chadlefort.com/docs/getting-started/how-visor-works/) for the workflow and its limits.

## Requirements

For the Mac app:

- A Mac with Apple silicon
- macOS 27 or newer. For an older macOS, use `visor-cli`.
- `git`. If `git --version` asks you to install the command line developer tools, accept, or run `xcode-select --install`.

Visor brings its own Bun, `visor` CLI and backend, so you don't need Node, Bun or a checkout of the code.

Not on a Mac, or want to skip Homebrew? Get the [DMG](https://visor.chadlefort.com/docs/install/macos/) or a [Linux package](https://visor.chadlefort.com/docs/install/linux/), or [build from source](https://visor.chadlefort.com/docs/install/from-source/).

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

Zap can't be undone. Delete the `visor.native` items in Keychain Access to clear the app's saved sign-ins.

## Signing

Visor is signed with an Apple Developer ID and notarized by Apple, and each release staples Apple's approval to the app so Gatekeeper can check it offline. To check your copy:

```sh
spctl -a -vv /Applications/Visor.app
```

It should say `accepted` with `source=Notarized Developer ID`. See [how the Mac app is signed](https://visor.chadlefort.com/docs/install/macos/#how-the-mac-app-is-signed) for more.

Something not working? Start with [troubleshooting](https://visor.chadlefort.com/docs/troubleshooting/).

## Maintaining the casks

The casks are generated, so don't edit them by hand. Once a Visor release is public, run this from a Visor checkout that sits next to this repository:

```sh
bun run release:cask
```

It takes the version from `apps/app/package.json` and the checksums from the release's `.sha256` files, then rewrites `Casks/visor.rb` and `Casks/visor-cli.rb`. To write a specific release, pass its version, as in `bun run release:cask 0.1.0`.

`Casks/multiplexer-links.rb` comes from `scripts/release.sh` in the [Multiplexer Links repository](https://github.com/ChadLefort/multiplexer-links), which leaves it in `dist/`.

Commit and push the result, and the next `brew update` picks it up.
