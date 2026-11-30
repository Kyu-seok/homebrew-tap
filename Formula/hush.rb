class Hush < Formula
  desc "Touch-friendly terminal volume control"
  homepage "https://github.com/Kyu-seok/hush"
  url "https://github.com/Kyu-seok/hush/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b297aa8b45276833f1e285c524580f5b767db8b51f23e13fe1e4c5fa5f6ac29c"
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
