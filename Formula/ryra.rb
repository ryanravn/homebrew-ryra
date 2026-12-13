class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.131"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.131-aarch64-apple-darwin.tar.gz"
    sha256 "8f604f0c754242c62382e3e262a8611e79b902e7fff6ba4f87b77e2b4324dc9c"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.131-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e18779d5a8abbf24a33eb6aaf8e9ecb2c7ec992784a3d18a506d0052360dcc07"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.131-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f7eeb1d26cd64f719d6bb3bb692bae840db2648fb2c0a05570357e8c8dd5648"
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
