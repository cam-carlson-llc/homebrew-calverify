class Calverify < Formula
  desc "Verify C2PA Content Credentials in media files"
  homepage "https://calverify.com"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.2.0/calverify-v0.2.0-aarch64-apple-darwin"
      sha256 "f078a1ea5a81adb880355ec902ce9a5936803f82c736773616f33b5e792dbb8c"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.2.0/calverify-v0.2.0-x86_64-apple-darwin"
      sha256 "115d415d8b28bb8f2a9c3c6c6f89482a234119493cb44607f707c7ef4644408a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.2.0/calverify-v0.2.0-aarch64-unknown-linux-musl"
      sha256 "32fb8edef8e28d70bc9a0edec6a7c1cdffd42fc76afa144def2e40b4c8373aa2"
    end
    on_intel do
      url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.2.0/calverify-v0.2.0-x86_64-unknown-linux-musl"
      sha256 "49678dfc0470a7b4cb0c5f2fabc2a887dbc96e93ca69b8dc445e2b61e258f6f4"
    end
  end

  def install
    bin.install Dir["calverify-v#{version}-*"].first => "calverify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/calverify --version")
  end
end
