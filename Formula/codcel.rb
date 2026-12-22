# Updated by scripts/update-formula.sh: change the version and checksums with it, not by hand.
class Codcel < Formula
  desc "Transpile Excel workbooks into production-ready source code"
  homepage "https://codcel.io"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "ba120886b7364439cf06517773dc175b6227e73dd839f15bc94e9c2a2b084bf4" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f9e1b499b109d3d46130bfa6b136b23144a2a3d2d9b76adfec30ae603b1cad1f" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a898571c4900b8b330de42b79b0011fe81170e6d6232ba15d963e216551cf6d" # aarch64-unknown-linux-musl
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "314f921f30a3a695520de2a3726c6529012a2bfa9485b599cbe0001fae449daf" # x86_64-unknown-linux-musl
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
