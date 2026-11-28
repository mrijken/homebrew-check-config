class CheckConfig < Formula
  desc "Declarative tool that verifies/sets your configuration files"
  homepage "https://github.com/mrijken/check-config"
  url "https://github.com/mrijken/check-config/archive/refs/tags/v0.9.14.tar.gz"
  version "0.9.14"
  sha256 "962e883707f3aba7dfe6e5cbcab7cdf936df66554a9b6f4489126cb30274ed1b"
  license "MIT"

  # Optional: allow users to install the latest commit with `brew install --HEAD`
  head "https://github.com/mrijken/check-config.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    # Verify the binary runs and outputs expected text (e.g., version flag)
    assert_match version.to_s, shell_output("#{bin}/check-config --version")
  end
end
