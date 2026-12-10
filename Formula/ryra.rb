class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.128"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.128-aarch64-apple-darwin.tar.gz"
    sha256 "219561fd60c5fd9a55e6bab70722e2f02b0f8719c12205f25972f8796a2bc0ba"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.128-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2405784abd0b4a5fd006d0ea9fb822b7fbbd1e1e76457353c93212653abd7591"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.128-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "54901bae39a23c64091bc7ad05e57bd70b5f869855b399e01855b6d8c0657fd1"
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
