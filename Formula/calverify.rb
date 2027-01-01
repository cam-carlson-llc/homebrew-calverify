class Calverify < Formula
  desc "Verify C2PA Content Credentials in media files"
  homepage "https://calverify.com"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.1/calverify-v0.5.1-aarch64-apple-darwin"
      sha256 "97b5d6c12869ef2baefc3c623a79d363033f2a3362ebf1686553177b9c7ba825"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.1/calverify-v0.5.1-x86_64-apple-darwin"
      sha256 "f43da156b939b1847823e7530e4a854a95fa93e2720a0e1a2a4ca16a9ffda70a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.1/calverify-v0.5.1-aarch64-unknown-linux-musl"
      sha256 "faa6d7dcd27757d5e9c091bed82e64ca9ec7c89b49c96f3a173a093414ea8b7e"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.5.1/calverify-v0.5.1-x86_64-unknown-linux-musl"
      sha256 "4a4235cd918752ab556e1bc4c0ddd70785add16bc3647e2f761910bf87c3d91f"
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
