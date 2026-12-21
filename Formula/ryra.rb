class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.137"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.137-aarch64-apple-darwin.tar.gz"
    sha256 "8ad2bd82ef6a6e784597f7f74cdda9c8b36d73d14b930eb0181e9f195ba1ee4a"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.137-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "26d3c822814bf6a57c24887dd430e64cc57aec543cc8e15eb2a89a7d19a8e4d4"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.137-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe2fc8ad8baad6d31a5cb0a98e87fd9c4d1186e27a2e4b5666d7ee497df58620"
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
