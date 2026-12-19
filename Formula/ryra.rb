class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.136"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.136-aarch64-apple-darwin.tar.gz"
    sha256 "ccbe57670f9c66c39ce84cbbdd9cefe1011eb97eeded8ad93e81c338a4a632d4"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.136-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a80a2b7ad213891ecd5beb283982952c0beffe0bb70aebd42c5041d8f8d62e1"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.136-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5244c8e149626eb22974b8357f4eb165dba74d77763b4691c21bfe1cb2889ce"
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
