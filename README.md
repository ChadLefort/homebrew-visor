# Homebrew tap for Visor

[Visor](https://visor.chadlefort.com/) is your local development agent. This tap installs its Mac app.

```sh
brew install --cask chadlefort/visor/visor
```

That one command adds the tap, downloads the DMG from Visor's [latest release](https://github.com/ChadLefort/visor/releases/latest), checks it against the release's checksum and puts Visor in Applications. Open it from there and the first launch walks you through setup.

## Requirements

- A Mac with Apple silicon
- macOS Sequoia or later
- `git`. If `git --version` asks you to install the command line developer tools, accept, or run `xcode-select --install`.

Visor brings its own Bun, `visor` CLI and backend, so you don't need Node, Bun or a checkout of the code.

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
