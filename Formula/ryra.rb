class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.138"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.138-aarch64-apple-darwin.tar.gz"
    sha256 "c37f60498e20fe43cbaf253e03178275236ceefff2e453212105ac94f88de336"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.138-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7036e297ba54724670fdba64e9395facb9cc9c8585674b23abf68c256f7ccb6"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.138-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e02d7d1d8ffabe5c50eeab27ad967f948179ae89de17a086aaec528d8be1ffe7"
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
