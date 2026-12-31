cask "ottosql" do
  version "0.5.0"
  sha256 "9c9fd46f85b9573488412a2cff05db61138412801aac78fcc7a6e7b67b9b77e5"

  url "https://github.com/OttoSQLApp/OttoSQL/releases/download/v#{version}/OttoSQL.dmg"
  name "OttoSQL"
  desc "AI-first database client"
  homepage "https://ottosql.com/"

  # OttoSQL updates itself, so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on :macos

  app "OttoSQL.app"

  # OttoSQL isn't signed with an Apple certificate yet, so macOS refuses to open it while it's marked
  # as downloaded. This clears the mark, on OttoSQL alone.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OttoSQL.app"]
  end

  # Only with brew uninstall --zap: saved connections, passwords, settings and history, to the Trash.
  zap trash: "~/Library/Application Support/com.ottosql.ottosql"
end
