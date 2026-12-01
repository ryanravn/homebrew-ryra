class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.121"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.121-aarch64-apple-darwin.tar.gz"
    sha256 "f7c8eddaa401f10291b1df668a5e3f166eeee42c0c14bb14270279e82e1ca498"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.121-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "754e1d1dbe071030203d43e0d82a231cbab3eba1ec720ec98e8656cf2b629338"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.121-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d65ebe62d9f936e21994048b4833e695e4cf835ebdcf7cf4d1adc3d64ac00bb"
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
