class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.123"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.123-aarch64-apple-darwin.tar.gz"
    sha256 "a30c6cbf855ead89b1f0bca9aae4e6580bb123a11c1a789f5342e7a87914810f"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.123-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a543cc3c032d35f1e44055feecd6de33e9fb00a4cebb695c26799f9b8a4dee2"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.123-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e0cfbbc1f7cc4756bce123087bbfaa1879d8fcb61cb3f0136c1fcc4a58a5907"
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
