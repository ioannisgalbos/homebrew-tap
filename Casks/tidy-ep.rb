cask "tidy-ep" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.1"
  sha256 arm:   "13e12daf51ec297cda6f4efb09cef29eb27a3b9a84a28630948af61addf84ade",
         intel: "8d3c3753c88aa58dd44f1d12918b63df7cefdae1a9b1e87f58009272b82daea7"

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
