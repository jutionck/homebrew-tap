cask "r2rack" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "b60dcb22a103e08952c22fc29e50f93e0a39289e51cca94ed6e07374ee38a4ce",
         intel: "d24fafed6a0bcfc0be006f22c7f5a298269944a8ec01718f52d3510af38ae6b5"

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
