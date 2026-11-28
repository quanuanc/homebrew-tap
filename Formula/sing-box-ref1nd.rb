# This file is updated by .github/scripts/update-sing-box-ref1nd.rb.
class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd build)"
  homepage "https://github.com/reF1nd/sing-box-releases"
  version "1.15.0-alpha.15-reF1nd"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://github.com/reF1nd/sing-box-releases/releases"
    regex(/^v?(\d+(?:\.\d+)+-alpha\.\d+-reF1nd)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-darwin-arm64.tar.gz"
      sha256 "a3474dffa7eaeef5f12264f49cf1cc9692c0564ec5a6e48ca2dacd6cf996bb8b"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-darwin-amd64.tar.gz"
      sha256 "41784f20edb84881ec35e92eaced39fb2b882d3c874b2f05f6f1480586fbcb7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-linux-arm64-glibc.tar.gz"
      sha256 "091c3c927f591aaec67930dd2b10f4b6e40b685608df76c80d5f866abccee6e8"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-linux-amd64-glibc.tar.gz"
      sha256 "caa82185f66ae698c3c453bc773720906cf4c1aff013eecd47a80c38f90e1c07"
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
