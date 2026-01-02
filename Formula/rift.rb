# typed: false
# frozen_string_literal: true

# Homebrew formula for Rift
# To install: brew tap etacassiopeia/rift && brew install rift
#
# This formula is auto-updated by GitHub Actions on each release.
# Manual edits will be overwritten.

class Rift < Formula
  desc "High-performance, Mountebank-compatible HTTP chaos engineering proxy"
  homepage "https://github.com/EtaCassiopeia/rift"
  license "Apache-2.0"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/EtaCassiopeia/rift/releases/download/v#{version}/rift-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA256_ARM64"
    end
    on_intel do
      url "https://github.com/EtaCassiopeia/rift/releases/download/v#{version}/rift-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X86_64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EtaCassiopeia/rift/releases/download/v#{version}/rift-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_ARM64"
    end
    on_intel do
      url "https://github.com/EtaCassiopeia/rift/releases/download/v#{version}/rift-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_X86_64"
    end
  end

  def install
    # Install all binaries from the bin/ directory
    bin.install "bin/rift"
    bin.install "bin/mb"
    bin.install "bin/rift-lint"
    bin.install "bin/rift-tui"
  end

  def caveats
    <<~EOS
      Rift has been installed with the following binaries:
        - rift: Main HTTP proxy server (Mountebank-compatible)
        - mb: Alias for rift (Mountebank compatibility)
        - rift-lint: Imposter configuration validator
        - rift-tui: Terminal UI for managing imposters

      To start the server:
        rift --port 2525

      Or use the Mountebank-compatible alias:
        mb --port 2525

      For more information, visit:
        https://github.com/EtaCassiopeia/rift
    EOS
  end

  test do
    assert_match "rift", shell_output("#{bin}/rift --version")
    assert_match "rift-lint", shell_output("#{bin}/rift-lint --version")
  end
end
