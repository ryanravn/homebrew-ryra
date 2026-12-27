class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.142"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.142-aarch64-apple-darwin.tar.gz"
    sha256 "b1de5903050d3992ac44b3ab6f6dde254068b8d47935f1a8e336405f2b3b2eb4"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.142-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1313e0ef017b321e9e8c25be2ced35fa7c98ef3f5ee081d5e46b2a6af2137b60"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.142-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "503fd481e19ec61212cdcc9c9eac32e6c0d77d8834386943af5a162997cfbfad"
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
