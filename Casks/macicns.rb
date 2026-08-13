cask "macicns" do
  version "1.0.1"
  sha256 "be4830687425d2c8d0c75a530bde287048189e43f134fd5bd68d135a7a688e6a"

  url "https://github.com/guigx7/mac-icns/releases/download/v#{version}/MacICNS-v#{version}-macos-arm64.zip"
  name "MacICNS"
  desc "Apply and maintain custom macOS application icons"
  homepage "https://github.com/guigx7/mac-icns"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MacICNS.app"

  caveats <<~EOS
    MacICNS is not notarized yet. On first launch, open it once, then go to
    System Settings → Privacy & Security and choose Open Anyway if macOS blocks it.
  EOS
end
