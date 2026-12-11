# This file is updated by .github/scripts/update-sing-box-ref1nd.rb.
class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd build)"
  homepage "https://github.com/reF1nd/sing-box-releases"
  version "1.15.0-alpha.18-reF1nd"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://github.com/reF1nd/sing-box-releases/releases"
    regex(/^v?(\d+(?:\.\d+)+-alpha\.\d+-reF1nd)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-darwin-arm64.tar.gz"
      sha256 "94ee04b9b937259f590e5b6448390818a3a254a26efcf71d96a3cdfe8e0650bf"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-darwin-amd64.tar.gz"
      sha256 "4098c5a2679623949256a47e5758de3d1a091fae650da92d1ce93e323c4f3e34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-linux-arm64-glibc.tar.gz"
      sha256 "82d27879b88410d911d44c150e602189b51a87a7b5067c3fe67ddc9d7ff220dd"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-linux-amd64-glibc.tar.gz"
      sha256 "02c83daa6b524402a9996689fe6c376334273dd371e910c32c629db5091df64d"
    end
  end

  conflicts_with "sing-box", because: "both install a sing-box binary"

  def install
    binary = Dir["**/sing-box"].find { |path| File.file?(path) && File.executable?(path) }
    odie "sing-box binary not found in release archive" if binary.nil?

    bin.install binary => "sing-box"

    license_file = Dir["**/LICENSE"].find { |path| File.file?(path) }
    doc.install license_file if license_file
  end

  service do
    run [opt_bin/"sing-box", "run", "--config", etc/"sing-box/config.json", "--directory", var/"lib/sing-box"]
    run_type :immediate
    keep_alive true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sing-box version")
  end
end
