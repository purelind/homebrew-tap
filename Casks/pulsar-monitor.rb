cask "pulsar-monitor" do
  version "1.1.24,241"
  sha256 "e0b6f851ce495904ff595e468a4c20e7d1965c77e6a2fe2a226c4d44a287e9d1"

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
