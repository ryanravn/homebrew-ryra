class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.140"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.140-aarch64-apple-darwin.tar.gz"
    sha256 "ff208321b724801fa6f4833840e9f08586f316b105fe2d412948f54eb96ac010"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.140-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b276412dfae8bcccc0738d39c1adc15614b0889e95bb0ce4c197eaf8a68d393e"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.140-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "144e265421accc387450f46f46f6c5ce027627732600d2fd42aacafbaa8992de"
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
