class Hiboss < Formula
  desc "MCP server that lets AI coding agents phone you over SIP"
  homepage "https://github.com/CplusHua/HiBoss-Releases"
  url "https://github.com/CplusHua/HiBoss-Releases/releases/download/v0.1.0/hiboss-macos-universal.zip"
  version "0.1.0"
  sha256 "05b6a03bc2d28f0b38460a9250ad2e30152aa188c26b3a1b56977d0a8dec2feb"

  depends_on :macos
  depends_on "cplushua/hiboss/hiboss-voice"

  def install
    libexec.install Dir["*"]
    # hiboss looks for voice/ beside itself; the opt path survives voice upgrades.
    libexec.install_symlink Formula["cplushua/hiboss/hiboss-voice"].opt_libexec/"voice"
    bin.install_symlink libexec/"hiboss"
  end

  def caveats
    <<~EOS
      Configure the SIP line and register HiBoss with your AI coding agents:
        hiboss setup
        hiboss install
      macOS may ask to allow your terminal to access devices on the local network.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hiboss version")
  end
end
