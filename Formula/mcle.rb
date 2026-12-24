class Mcle < Formula
  desc "Local emulator for AWS, Azure, Google Cloud, OCI and IBM Cloud"
  homepage "https://github.com/sangmeshcp/MCLE"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/sangmeshcp/MCLE/releases/download/v0.2.0/mcle-0.2.0-universal-apple-darwin.tar.gz"
    sha256 "9dbdfd48b243aade13bee8597a69e5bf11c908310d2be2526587f4bd58539ee3"
  end

  on_linux do
    on_arm do
      url "https://github.com/sangmeshcp/MCLE/releases/download/v0.2.0/mcle-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d60427afe0ebf23c7eb0189672c2f0944a583ab04b09658cb0fcec1e6dcaed41"
    end
    on_intel do
      url "https://github.com/sangmeshcp/MCLE/releases/download/v0.2.0/mcle-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "feb442dbc39cf799f87b948ae047f1d1219279f893c32e8d8e9d18b826c922f4"
    end
  end

  def install
    bin.install "mcle"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/mcle --version")
  end
end
