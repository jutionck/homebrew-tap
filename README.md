# jutionck/homebrew-tap

Homebrew casks for [r2rack](https://github.com/jutionck/r2rack), a desktop app to manage many Cloudflare R2 accounts.

```sh
brew trust jutionck/tap
brew install --cask jutionck/tap/r2rack
```

Homebrew asks you to trust a tap before it loads casks from it; `brew trust` does that once, and the install adds the tap.

r2rack isn't code-signed, so macOS blocks the first launch. After installing, allow it once:

```sh
xattr -dr com.apple.quarantine /Applications/r2rack.app
```

The cask is updated automatically when a new r2rack release is published. r2rack also updates itself from inside the app.
