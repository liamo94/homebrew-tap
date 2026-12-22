# liamo94/tap

Homebrew casks for [pockagent](https://github.com/liamo94/pockagent), a macOS menu bar chat app.

```sh
brew tap liamo94/tap
brew trust --cask liamo94/tap/pockagent
brew install --cask pockagent
```

Homebrew only loads casks from taps outside its own once you trust them. `brew trust` trusts this
one cask, not everything in the tap.

pockagent needs macOS 15 or later on Apple silicon.

pockagent updates itself, so `brew upgrade` leaves it alone. `brew upgrade --greedy` updates it
through Homebrew instead.

`brew uninstall --cask pockagent` removes the app. `brew uninstall --zap --cask pockagent` also
deletes your chats, settings and keys.

pockagent's release workflow updates `Casks/pockagent.rb` when a release is published
(`.github/workflows/homebrew.yml` in the pockagent repo), so there's nothing to do here by hand.
