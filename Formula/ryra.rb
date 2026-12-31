class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.147"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.147-aarch64-apple-darwin.tar.gz"
    sha256 "763c495fa70bbb71950a32575bc1ea1be1bd6cae7c149f35a885037867c18ca2"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.147-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a5c413483fdca867fce78c406d901bc4d57bf4504705a130b269810073dafe3"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.147-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "302c646ed804c6a82737a69a92a53441e313c120d5e3298e2abd06b4fa271f41"
    end
  end
  def install
    bin.install "ryra"
    (pkgshare/"licenses").install "licenses/acknowledgements.txt"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/ryra --version")
  end
end
