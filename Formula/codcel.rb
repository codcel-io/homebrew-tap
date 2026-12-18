# Updated by scripts/update-formula.sh: change the version and checksums with it, not by hand.
class Codcel < Formula
  desc "Transpile Excel workbooks into production-ready source code"
  homepage "https://codcel.io"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "43f3495e342648aac0445bdaa974eafa2b423257556014e0233fbaa1fb0a8e07" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1de72dfe0e52dc93b4287f68be87c76b7e72acd6b3b607df2f7cf0df97c0570e" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7442a1e8fc4f261cc835ca0e391e5fd777fde5b9f7a039e5df2b24cb8a0652b" # aarch64-unknown-linux-musl
    end
    on_intel do
      url "https://github.com/codcel-io/codcel-cli/releases/download/v#{version}/codcel-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d45ec8cef0978eaaaa81e4b342cc7ae98f5abf20c61cbcfe613fc4327b3e3144" # x86_64-unknown-linux-musl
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
