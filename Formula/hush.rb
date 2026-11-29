class Hush < Formula
  desc "Touch-friendly terminal volume control"
  homepage "https://github.com/Kyu-seok/hush"
  url "https://github.com/Kyu-seok/hush/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "90f2e726da3b523adf0374aa6a4c1efae103063a45dd70ed528bcd25ae7dbca2"
  license "MIT"
  head "https://github.com/Kyu-seok/hush.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ENV["CGO_ENABLED"] = "1"
    system "go", "build", *std_go_args(ldflags: "-X github.com/Kyu-seok/hush/internal/version.Version=v#{version}")
  end

  test do
    assert_equal "hush v#{version}", shell_output("#{bin}/hush version").strip
    assert_match "Usage:", shell_output("#{bin}/hush --help")
  end
end
