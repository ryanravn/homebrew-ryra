class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.148"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.148-aarch64-apple-darwin.tar.gz"
    sha256 "70c81401a03f0a7319f323b916f776f56b57e5a2c9dd834bda5d192e0c8a40bf"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.148-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b20f51767f9e12156407bf7771dad60fa5f8e118453a05b8b293e7644891b13"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.148-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e17b39c2f65a2443d1c105630e9fb7cd0a991e0ad738ccb97208ceb0f391f9c"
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
