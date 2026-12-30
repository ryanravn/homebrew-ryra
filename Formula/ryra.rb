class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.146"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.146-aarch64-apple-darwin.tar.gz"
    sha256 "efd380d6ee197b7187b56b07ef29b7e4415eb5c5f418dc9e6f097975ae1c9bbc"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.146-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abd0844259abae8aede7e2cbb1c36f3bcb00bda4e0bd6d35ec6b91d874441e3b"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.146-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07bd78106504b12e50282723826f8913d9a7d85bfb729e1038b1871a3f0eab73"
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
