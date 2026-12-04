# This file is updated by .github/scripts/update-sing-box-ref1nd.rb.
class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd build)"
  homepage "https://github.com/reF1nd/sing-box-releases"
  version "1.15.0-alpha.16-reF1nd"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://github.com/reF1nd/sing-box-releases/releases"
    regex(/^v?(\d+(?:\.\d+)+-alpha\.\d+-reF1nd)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-darwin-arm64.tar.gz"
      sha256 "718e5a6447b2a1765ee7dc39275a4bf2bd03e90f307489350a9aedd45faa8e74"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-darwin-amd64.tar.gz"
      sha256 "c4d885e028c50bc65eb3b11602170b92421856dcfd72fa838592b392add66a8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-linux-arm64-glibc.tar.gz"
      sha256 "2558e4f83ee558315979ca4ed8511ec5400e23cd80391dbdd879ac29ab20220f"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-linux-amd64-glibc.tar.gz"
      sha256 "80f272093c7dd4881014c7170603355c6ca4fbb96b56a638c7af1fb6b3b96099"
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
