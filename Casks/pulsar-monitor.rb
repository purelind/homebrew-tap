cask "pulsar-monitor" do
  version "1.1.23,240"
  sha256 "7bd01cbd3c8829ca730d2e71f0c8e0593d870fac492e748beae031cdeba6e5a7"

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
