cask "tidy-ep" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.0"
  sha256 arm:   "b492373b8f569466ca06a31f51b32ff339382255b107f99ac6001897beccefcb",
         intel: "966b12360bf550dc588fc0cc60db8dd77f8878b15d0b420e2f8f4de394d1edcf"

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
