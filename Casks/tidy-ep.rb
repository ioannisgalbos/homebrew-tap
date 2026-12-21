cask "tidy-ep" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.0"
  sha256 arm:   "48d770677945cb7d7f9b4909748bb54bd3a38c35c10b4d39cf6ad7cc441d2126",
         intel: "fdba00b3047c7e8323bf3c6c26c0cf309c80aec48fada500262a07a7c79c3d44"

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
