# Updated by scripts/update-formula.sh: change the version and checksums with it, not by hand.
class Codcel < Formula
  desc "Transpile Excel workbooks into production-ready source code"
  homepage "https://codcel.io"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # aarch64-unknown-linux-musl
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # x86_64-unknown-linux-musl
    end
  end

  def install
    bin.install "codcel"
    generate_completions_from_executable(bin/"codcel", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codcel --version")
  end
end
