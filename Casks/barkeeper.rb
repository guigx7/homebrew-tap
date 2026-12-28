cask "barkeeper" do
  version "0.3.0"
  sha256 "8466941df880b033fb08eac660eb9e744b140f2d6dc793a695d3036b7ef7eb54"

  url "https://github.com/guigx7/Barkeeper/releases/download/v#{version}/Barkeeper.zip"
  name "Barkeeper"
  desc "Hide, group and rearrange menu bar items"
  homepage "https://github.com/guigx7/Barkeeper"

  auto_updates true
  depends_on macos: :sonoma

  app "Barkeeper.app"

  # Barkeeper is not notarized: without this, macOS blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Barkeeper.app"]
  end

  uninstall quit: "br.tec.guigx.Barkeeper"

  zap trash: "~/Library/Preferences/br.tec.guigx.Barkeeper.plist"

  caveats <<~EOS
    Barkeeper is not notarized by Apple. This cask removed the macOS quarantine
    flag from the app so it can open.
  EOS
end
