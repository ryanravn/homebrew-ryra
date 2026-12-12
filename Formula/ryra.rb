class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.130"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.130-aarch64-apple-darwin.tar.gz"
    sha256 "4eeb4ac27350021fb232a33966dbf859a3421206f5b77d00125e4b22f80c378e"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.130-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc3f793307edc82fa97a7e56f8a5b4de2abc993a250b67fc6455c0fd317408fb"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.130-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b64b6de32925079ac775ac739467dff8679880f4374e06ac4a0130db7c83820"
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
