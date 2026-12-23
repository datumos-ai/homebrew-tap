# The Homebrew cask of Datum Desktop, published to the public tap
# datumos-ai/homebrew-tap as Casks/datum-desktop.rb:
#
#   brew install datumos-ai/tap/datum-desktop
#
# Its source is distribution/homebrew/datum-desktop.rb in datum-app: each
# release (job "homebrew") fills in the version and the checksum of the macOS
# build it published and pushes the cask here. docs/homebrew.md has the rest.
cask "datum-desktop" do
  version "0.1.24"
  sha256 "3c18f4ee454adc97332c405ce6c6694a410ed5f2dcd88a0695966ce9586fe43b"

  url "https://releases.datumos.ai/app/#{version}/Datum-#{version}-macos-aarch64.tar.gz"
  name "Datum Desktop"
  desc "Chat with Datum agents beside terminals and coding agents"
  homepage "https://datumos.ai/"

  livecheck do
    url "https://releases.datumos.ai/app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # The app updates itself from the release channel.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Datum.app"
  binary "#{appdir}/Datum.app/Contents/MacOS/Datum", target: "datum-desktop"

  zap trash: [
    "~/.config/datum-desktop",
    "~/Library/Preferences/tech.ringieraxelspringer.datum.desktop.plist",
    "~/Library/Saved Application State/tech.ringieraxelspringer.datum.desktop.savedState",
  ]
end
