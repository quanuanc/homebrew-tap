# This file is updated by .github/scripts/update-sing-box-ref1nd.rb.
class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd build)"
  homepage "https://github.com/reF1nd/sing-box-releases"
  version "1.15.0-alpha.17-reF1nd"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://github.com/reF1nd/sing-box-releases/releases"
    regex(/^v?(\d+(?:\.\d+)+-alpha\.\d+-reF1nd)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-darwin-arm64.tar.gz"
      sha256 "8da53c0bb31a028bda4804f0fccb9c4c0e8dd0ef7148e43b8dc77fc42f51f5cc"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-darwin-amd64.tar.gz"
      sha256 "dc8c28d1808532560d1e29adf33676ed798c927c30753f6282f797cf33020cb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-linux-arm64-glibc.tar.gz"
      sha256 "e78772c8dfdcb6c398ee695ea3f29efc516a8904f223cada29b2ab7a7582abfb"
    end

    on_intel do
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-linux-amd64-glibc.tar.gz"
      sha256 "e8078398ff6bc8fa6353565a1518aa6f40efc0fa2a32742e90853f5d139ea16e"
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
