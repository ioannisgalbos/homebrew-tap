cask "tidy-ep" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.0"
  sha256 arm:   "a6fe17407fc2e9f766eeeca6fcc8e22d83928fff1ed1c197d3e6cd71f90a7916",
         intel: "81df3842793d4bfc38e2658a5a0c1fd2f75395e9947e0b583b9301f82a62f52a"

  url "https://github.com/ioannisgalbos/tidy-ep/releases/download/v#{version}/tidy-ep-#{version}-macos-#{arch}.dmg"
  name "tidy-ep"
  desc "Music collection organiser for macOS with Discogs & MusicBrainz metadata"
  homepage "https://github.com/ioannisgalbos/tidy-ep"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "tidy-ep.app"

  zap trash: [
    "~/.config/tidy-ep",
  ]
end
