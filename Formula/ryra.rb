class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.129"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.129-aarch64-apple-darwin.tar.gz"
    sha256 "0f0941fe5d6a62d824c18031e624ceb395d538541a6f4f773add95632265a8ae"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.129-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3443bb9016d0c583e0558b8fcb909c2524133611c34fe43167578eb2633fbbc6"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.129-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e81c11c1713b78145754586d8a0fe0c7a21e937eb30f4376ad67cc32a2ff043"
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
