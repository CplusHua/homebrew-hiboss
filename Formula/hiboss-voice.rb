class HibossVoice < Formula
  desc "Speech runtime and models for HiBoss (sherpa-onnx, Kokoro, SenseVoice)"
  homepage "https://github.com/CplusHua/HiBoss-Releases"
  url "https://github.com/CplusHua/HiBoss-Releases/releases/download/voice-e82e3c62c02a/hiboss-voice-macos.zip"
  version "2026.12.13.1340"
  sha256 "05e241c12f6c54b9cad45cf428a8ebe9ebc19afff98e112979cc3931323d97a8"

  depends_on :macos

  def install
    libexec.install "voice"
  end

  test do
    assert_path_exists libexec/"voice/engine/lib/libsherpa-onnx-c-api.dylib"
  end
end
