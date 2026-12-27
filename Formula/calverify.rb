class Calverify < Formula
  desc "Verify C2PA Content Credentials in media files"
  homepage "https://calverify.com"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.3.0/calverify-v0.3.0-aarch64-apple-darwin"
      sha256 "2c311dd30a29cdffc5b4498b95db69e7e4a995a8de265597112012da9c4e92ae"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.3.0/calverify-v0.3.0-x86_64-apple-darwin"
      sha256 "76215e8a0e19e2697d38ad62792d831d0948fc4ea70d4c6036e4beb2ce19de5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.3.0/calverify-v0.3.0-aarch64-unknown-linux-musl"
      sha256 "0d8a203e93abc37f999769d9f244761fd02b8f87e04095f096cbe9dffd661365"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.3.0/calverify-v0.3.0-x86_64-unknown-linux-musl"
      sha256 "08b310492a693597fff4b495bf47cdfe5a3e797c1bac1edc36c002ecad5f2a84"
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
