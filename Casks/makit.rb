cask "makit" do
  version "0.2.39"
  sha256 "644d0b8f34be755ca9bdcf80a5fbe6240a9e372ecb6e5fb4f356e6bf919ba89d"

  url "https://github.com/nicholas-hoult/makit/releases/download/v#{version}/makit-#{version}-universal.dmg"
  name "makit"
  desc "Native manager for local Claude Code and Codex sessions"
  homepage "https://github.com/nicholas-hoult/makit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "makit.app"

  zap trash: "~/.claude/makit"
end
