# Updated by scripts/update-formula.sh: change the version and checksums with it, not by hand.
class Codcel < Formula
  desc "Transpile Excel workbooks into production-ready source code"
  homepage "https://codcel.io"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "7fadc6e60c1c7662b3f56ac880f3beb0f91042627bda1107a782efa2045549e7" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ea6786a1e9d45c09d1d18129cf985c2dd9ad0f84d4eb6424954fa7ab7a561546" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "63782bbf89e886cc41b3b9ae79593799744b0df03e70c7f1433cd81f9b48289b" # aarch64-unknown-linux-musl
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8135217960407ffd2f4fb386c09064ba0982ba2db347dc19d9350618565b9061" # x86_64-unknown-linux-musl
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
