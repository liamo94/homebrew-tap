# liamo94/tap

Homebrew casks for two macOS menu bar apps:

- [pockagent](https://github.com/liamo94/pockagent), a chat app for AI models.
- [Mangle](https://github.com/liamo94/mangle), a text editor for the selection or the clipboard.

```sh
brew tap liamo94/tap
brew trust --cask liamo94/tap/pockagent
brew install --cask pockagent

brew trust --cask liamo94/tap/mangle
brew install --cask mangle
```

Homebrew only loads casks from taps outside its own once you trust them. `brew trust` trusts that
one cask, not everything in the tap.

pockagent needs macOS 15 or later on Apple silicon. Mangle needs macOS 26.2 or later.

Both update themselves, so `brew upgrade` leaves them alone. `brew upgrade --greedy` updates them
through Homebrew instead.

`brew uninstall --cask <name>` removes the app. `brew uninstall --zap --cask pockagent` also
deletes your chats, settings and keys. `brew uninstall --zap --cask mangle` also deletes Mangle's
history, drafts and settings, which the App Store version of Mangle shares.

Each app's release workflow writes its cask when a release is published
(`.github/workflows/homebrew.yml` in the app's repo), so there's nothing to do here by hand.
Mangle's cask appears with its first release that does that, 1.9.0.
