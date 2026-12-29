class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.145"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.145-aarch64-apple-darwin.tar.gz"
    sha256 "df0f1b6995734f45ebd29cabad306d6e6035f496cd2ffef86a7a47d94af29d4d"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.145-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00d01e8df445f04f1eef8c4bfd83327561863e0ee5faef9fe2eaf075a2f75e4f"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.145-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c152bddba8a37ee0ea3b082df902c2197d11cb03290decf816b7a65f7d2d654"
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
