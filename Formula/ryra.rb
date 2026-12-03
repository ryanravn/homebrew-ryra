class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.122"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.122-aarch64-apple-darwin.tar.gz"
    sha256 "926fc672d7be53ee06cb08a89c6b503f8530ac46c38ceb590a9bb7901bafd4af"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.122-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee3248ab77b75801f0e1e6b1edc16ad6f0374661768b6d1b0bfa7c81465d984f"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.122-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06b335f47c4cb3434f6c70747efced06e599c6577b94ddf67fcf45e68f59f4ec"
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
