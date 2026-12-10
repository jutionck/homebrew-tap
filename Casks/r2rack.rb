cask "r2rack" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "76ca7636914da9c6d49424476c5b665d7266bbd3af087812a487c182f052e8d2",
         intel: "67587df7b343af741a81f39974dea7f5b5446d540ad9440308fc6ea2c83c7072"

  url "https://github.com/jutionck/r2rack/releases/download/v#{version}/r2rack_#{version}_#{arch}.dmg"
  name "r2rack"
  desc "Manage many Cloudflare R2 accounts with API tokens"
  homepage "https://r2rack.jutionck.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # r2rack updates itself; brew upgrade works too.
  auto_updates true
  depends_on :macos

  app "r2rack.app"

  zap trash: [
    "~/Library/Application Support/dev.r2rack.app",
    "~/Library/Caches/dev.r2rack.app",
    "~/Library/Saved Application State/dev.r2rack.app.savedState",
    "~/Library/WebKit/dev.r2rack.app",
  ]

  caveats <<~EOS
    r2rack is not code-signed, so macOS blocks the first launch.
    Allow it once with:
      xattr -dr com.apple.quarantine #{appdir}/r2rack.app
    or open it, then System Settings → Privacy & Security → Open Anyway.

    Saved API tokens live in the macOS Keychain (service dev.r2rack.app);
    `brew uninstall --zap` removes the app's data but not those entries.
  EOS
end
