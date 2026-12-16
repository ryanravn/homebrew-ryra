class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.134"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.134-aarch64-apple-darwin.tar.gz"
    sha256 "faae5295ec4ad2b1310756e6699c17717c2c2cbf19a0a825badd8b3e58c84851"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.134-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76d75b1b690011bf166b3cc4fcac735b6a28f69651915afc09e9dd9bc7337b3f"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.134-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12e65fac00d4eb595ea2b6a1792613c07d7052f8c1bd7d9dbbea991b111aae28"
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
