cask "ottosql" do
  version "0.5.1"
  sha256 "14e1b959b75a26cb17d044bc89fe310e54d8dc782e276dd1239d0121d8ebbf1a"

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
