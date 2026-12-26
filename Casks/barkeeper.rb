cask "barkeeper" do
  version "0.2.0"
  sha256 "34f77d9e2f68177e728171e088726d6a8382d24b0dd6bf9c61f094a72d501bbe"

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
