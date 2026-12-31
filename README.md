# Homebrew tap for OttoSQL

[OttoSQL](https://ottosql.com) is an AI-first database client in pure Rust. Its code is at
[OttoSQLApp/OttoSQL](https://github.com/OttoSQLApp/OttoSQL). To install it on a Mac, Apple silicon or
Intel:

```sh
brew install --cask OttoSQLApp/tap/ottosql
```

It needs Homebrew 6.0.13 or later; `brew update` brings an older one up to date.

| | |
|---|---|
| Update it | It updates itself. By hand: `brew upgrade --cask ottosql` |
| Remove it | `brew uninstall --cask ottosql` |
| Remove it with everything it saved: connections, passwords, settings and history | `brew uninstall --zap --cask ottosql` |

**OttoSQL isn't signed with an Apple certificate yet**, so Apple hasn't checked it, and macOS refuses
to open it while it's marked as downloaded. The cask clears that mark, on OttoSQL alone. Homebrew
still checks that the download is the one [the cask](Casks/ottosql.rb) names, by its checksum.

Both files here are written by a script at each release, so please open issues and pull requests at
[OttoSQLApp/OttoSQL](https://github.com/OttoSQLApp/OttoSQL/issues).
