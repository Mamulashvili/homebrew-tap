cask "port-radar" do
  version "0.1.0"
  sha256 "844460f4523c406da2c83f90dd0cf751a6f412c0a16fb59933e30acef86d72e2"

  url "https://github.com/Mamulashvili/Port-radar/releases/download/v#{version}/Port-Radar-#{version}.zip"
  name "Port Radar"
  desc "Desktop board of local development servers"
  homepage "https://github.com/Mamulashvili/Port-radar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Port Radar.app"

  uninstall quit: "dev.portradar.PortRadar"

  zap trash: [
    "~/Library/Application Support/PortRadar",
    "~/Library/Logs/PortRadar",
    "~/Library/Preferences/dev.portradar.PortRadar.plist",
  ]
end
