cask "pulsar-monitor" do
  version "1.1.13,224"
  sha256 "6cd7993454de717496535af28a131db8974a20a0fca809ecb69f41a26de3d9d9"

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
