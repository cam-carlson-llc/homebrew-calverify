class Calverify < Formula
  desc "CLI for verifying C2PA cryptographic integrity of images"
  homepage "https://github.com/cam-carlson-llc/calvin-verify-cli"
  url "https://github.com/cam-carlson-llc/calvin-verify-cli/releases/download/v0.1.0/calverify-v0.1.0-x86_64-unknown-linux-gnu"
  sha256 "266cc4c7dbd6f37f91d227885365d36d4d110b384fe73432e014efa525085104"
  version "0.1.0"

  def install
    bin.install "calverify-v0.1.0-x86_64-unknown-linux-gnu" => "calverify"
  end
end
