class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.133"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.133-aarch64-apple-darwin.tar.gz"
    sha256 "bfd1dcd00175e57d7f8136800ba9f49a2a6c9de35a1b89e1aa192fa220617f0e"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.133-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fd70d966194d1cb2ed88bc4a812a0e9d02384d4bd2f947798eed8e1c174ecfc9"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.133-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39bce2b877eeb459f453c113042e679d09b8ce294c45958bc1fd04347453c38a"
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
