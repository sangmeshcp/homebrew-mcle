class Mcle < Formula
  desc "Local emulator for AWS, Azure, Google Cloud, OCI and IBM Cloud"
  homepage "https://github.com/sangmeshcp/MCLE"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/sangmeshcp/MCLE/releases/download/v0.1.0/mcle-0.1.0-universal-apple-darwin.tar.gz"
    sha256 "e0a460d8fc288c9791352061ff3480f2569273f1c656d7d4a5ef2b56bc1a0dc1"
  end

  on_linux do
    on_arm do
      url "https://github.com/sangmeshcp/MCLE/releases/download/v0.1.0/mcle-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ce8b0c186405a34a07db78d79d26086eeec66475b2d183327f192f538f62d64"
    end
    on_intel do
      url "https://github.com/sangmeshcp/MCLE/releases/download/v0.1.0/mcle-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53f707b3474c4fb86446c705dd239cb8438b311c4d27b80b1d95be3b63540381"
    end
  end

  def install
    bin.install "mcle"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/mcle --version")
  end
end
