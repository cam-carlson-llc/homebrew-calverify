class Calverify < Formula
  desc "Verify C2PA Content Credentials in media files"
  homepage "https://calverify.com"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.0/calverify-v0.5.0-aarch64-apple-darwin"
      sha256 "044e9d63de0b5b2b305cdd9a4f04bbe3391ead0155a7e479f51a9e4ca4a00d54"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.0/calverify-v0.5.0-x86_64-apple-darwin"
      sha256 "18a1ce07e8b621d5ba2b118fb62752cf935b668fc8d696cfabd0bb26f7b42ad9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.0/calverify-v0.5.0-aarch64-unknown-linux-musl"
      sha256 "9664fd6f72456a3b389b46ba8121b80dd2f652b49ce5b418eb517a508c6a1bfd"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.0/calverify-v0.5.0-x86_64-unknown-linux-musl"
      sha256 "7c7badb93151326a3a76a867d52ae854934ba3d371b40a93cd17bc7e431066e1"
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
