cask "yogurt" do
  version :latest
  sha256 :no_check

  on_macos do
    url "https://github.com/FrigadeHQ/yogurt/releases/latest/download/Yogurt-mac-arm64.dmg"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "Yogurt.app"

    zap trash: [
      "~/Library/Application Support/Yogurt",
      "~/Library/Caches/so.yogurt.app",
      "~/Library/Caches/so.yogurt.app.ShipIt",
      "~/Library/Logs/Yogurt",
      "~/Library/Preferences/so.yogurt.app.plist",
      "~/Library/Saved Application State/so.yogurt.app.savedState",
    ]
  end
  on_linux do
    url "https://github.com/FrigadeHQ/yogurt/releases/latest/download/Yogurt-linux-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "Yogurt-linux-x86_64.AppImage", target: "Yogurt.AppImage"

    zap trash: [
      "~/.cache/Yogurt",
      "~/.config/Yogurt",
      "~/.local/share/Yogurt",
      "~/.local/state/Yogurt",
    ]
  end

  name "Yogurt"
  desc "Private, local meeting notes"
  homepage "https://yogurt.so/"

  auto_updates true
end
