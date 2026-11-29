class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.119"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.119-aarch64-apple-darwin.tar.gz"
    sha256 "cc416dc9240ccb501756033f3e18e52105ac75edc82dcc559654b82b80c5b66c"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.119-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb2e11826394a883bde949928048c9e7a6a9899ba28769e0b3835e34418250e1"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.119-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a36c5df52e6ca8ae175576d3ffc61d39b91f04b4c643ae0fa3abf124ebe46d80"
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
