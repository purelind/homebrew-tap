cask "pulsar-monitor" do
  version "1.1.19,232"
  sha256 "839dfb2453bc1d1e8aee566de957469c87cd954f46b42442685e0106fad19b18"

  url "https://pulsarmac.app/downloads/Pulsar-#{version.csv.first}-#{version.csv.second}.zip"
  name "Pulsar"
  desc "Native system monitor for processes, network connections and resource usage"
  homepage "https://pulsarmac.app/"

  livecheck do
    url "https://pulsarmac.app/releases.json"
    strategy :json do |json|
      json["releases"]&.map do |item|
        next if item["version"].blank? || item["build"].blank?

        "#{item["version"]},#{item["build"]}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Pulsar.app"

  zap trash: [
    "~/Library/Application Support/Pulsar",
    "~/Library/Preferences/com.purelind.Pulsar.plist",
  ]
end
