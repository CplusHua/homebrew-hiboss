class Hiboss < Formula
  desc "MCP server that lets AI coding agents phone you over SIP"
  homepage "https://github.com/CplusHua/HiBoss-Releases"
  url "https://github.com/CplusHua/HiBoss-Releases/releases/download/v0.1.1/hiboss-program-macos-universal.zip"
  version "0.1.1"
  sha256 "62d3383cbf4c223048e57cd6641a62c6658e3926c1b7fb7c06b1d05284c27cbe"

  depends_on :macos
  depends_on "cplushua/hiboss/hiboss-voice"

  def install
    # hiboss finds its speech files through the hiboss-voice opt link.
    libexec.install Dir["*"]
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
