class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.135"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.135-aarch64-apple-darwin.tar.gz"
    sha256 "5fadc3bdf283c5474b04ee8e41ae0b6b7df57b16e8711ff505ee4a15d66c1858"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.135-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecbc0e238a65199a8503a3791eb63ea078007c3f922c6066e23fbfa84bb5f254"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.135-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0096111b1803063b447f4d60a640b7dcc5c6e8698b35d672c92feccdec511ab8"
    end
  end
  def install
    bin.install "ryra"
    (pkgshare/"licenses").install "licenses/herdr-ui.txt"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/ryra --version")
  end
end
