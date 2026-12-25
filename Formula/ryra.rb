class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.139"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.139-aarch64-apple-darwin.tar.gz"
    sha256 "f8ae7bdf995913694df7b1be3c6b6ced4ade015fbd2c0d701c86fe2f256b403d"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.139-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57bc24bb890a990108cc591849f7e604f6179430b456aa9d35742532f9a6d39d"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.139-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1645c78b28b667eeaef7742c8f93dbb2bccf2a1afaed6d307f253500229eec57"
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
