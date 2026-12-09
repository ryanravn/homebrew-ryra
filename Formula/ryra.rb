class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.125"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.125-aarch64-apple-darwin.tar.gz"
    sha256 "e062abe9af3a2ecc5367c6444ed927eea9204e685d0c5782b965c2b5e92177de"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.125-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59556255e65570a5cc30b23fef3b33810edc0a524510da6cb45558f840e18232"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.125-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79cb19b989943532579c470925cf3bac968e821a451385040b65304daed33a17"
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
