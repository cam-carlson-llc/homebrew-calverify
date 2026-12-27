class Calverify < Formula
  desc "Verify C2PA Content Credentials in media files"
  homepage "https://calverify.com"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.4.0/calverify-v0.4.0-aarch64-apple-darwin"
      sha256 "6d51b828bd6e34df972a3fcf04d6fcf8e62bff89b96b72d4a57d244ac69517b7"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.4.0/calverify-v0.4.0-x86_64-apple-darwin"
      sha256 "8e0c3c5a38d04fdb9cb5234688c6dd9f79e57487787d62de88121a687d532c4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.4.0/calverify-v0.4.0-aarch64-unknown-linux-musl"
      sha256 "1f04bb59ec7422bd7dde7c279b4c84b226e2835da7ef166e198bf6cced9f9e2b"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.4.0/calverify-v0.4.0-x86_64-unknown-linux-musl"
      sha256 "6303217ab549e01bafb6ecc101081f39834eb94db3e8c72a4230dea77072811d"
    end
  end

  def install
    bin.install Dir["calverify-v#{version}-*"].first => "calverify"
    chmod 0755, bin/"calverify"
    generate_completions_from_executable(bin/"calverify", "--completions")
    (man1/"calverify.1").write Utils.safe_popen_read(bin/"calverify", "--man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/calverify --version")
  end
end
