class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.132"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.132-aarch64-apple-darwin.tar.gz"
    sha256 "236e7eaad5f33f77e365d4becaacfcaf7e510913dda48333a041128628f702ee"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.132-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "647201d275e0ef6b76b190725213c42ead5396aad39b19a155ea5cd2026df204"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.132-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0272232b30a417b896c1553214a7e1f7fe11f2708ce0bfd28feab38ed3b53df"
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
