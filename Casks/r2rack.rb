cask "r2rack" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "37c871d6d7d883e454281b01c2deab1070bb6541af493be9e5be2fa9e0d8e8e8",
         intel: "609a7fa488fe007f45047542d44071b7a8b478bb01438c33fb83edf3ac60f99e"

  url "https://github.com/jutionck/r2rack/releases/download/v#{version}/r2rack_#{version}_#{arch}.dmg",
      verified: "github.com/jutionck/r2rack/"
  name "r2rack"
  desc "Manage many Cloudflare R2 accounts with API tokens"
  homepage "https://r2rack.jutionck.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # r2rack updates itself; brew upgrade works too.
  auto_updates true
  depends_on macos: ">= :high_sierra"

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
