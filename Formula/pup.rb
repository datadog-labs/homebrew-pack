# Unless explicitly stated otherwise all files in this repository are licensed
# under the Apache License Version 2.0.
# This product includes software developed at Datadog (https://www.datadoghq.com/).
# Copyright 2026-present Datadog, Inc.

class Pup < Formula
  desc "Go-based command-line wrapper for easy interaction with Datadog APIs"
  homepage "https://github.com/datadog-labs/pup"
  license "Apache-2.0"
  # Some 1.10.0 installs recorded their keg as version "64", which Homebrew
  # compares as newer than any 1.x release and so would never be upgraded.
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.4/pup_3.2.4_Darwin_arm64.tar.gz"
      sha256 "be94a9e149a1527dc5fd5cdc14185a22da71f9df2656490f3343c5e47bb1498a"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.4/pup_3.2.4_Darwin_x86_64.tar.gz"
      sha256 "4db1968898c62db2da270ecf275754b183c83a3948cc2027c15ca482d37a889b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.4/pup_3.2.4_Linux_arm64.tar.gz"
      sha256 "55d39d241a9f91d3e81fbc5036bfece890d6b7903d5b2ab3512cc1ef15bc8c11"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.4/pup_3.2.4_Linux_x86_64.tar.gz"
      sha256 "d7f157945410dbb2cfbf9c8aec55dd40e144f57bb7341a1a78f178c8763554eb"
    end
  end

  def install
    bin.install "pup"

    # `pup completions <shell>` prints a completion script generated from the
    # binary's own command tree, so the installed completions match the shipped
    # CLI exactly and are refreshed on every upgrade. Installed for the shells
    # Homebrew supports by default (bash, zsh, fish); `pup completions
    # <shell> --install` remains available for elvish/powershell and for an
    # auto-refreshing loader outside the keg.
    generate_completions_from_executable(bin/"pup", "completions")
  end

  test do
    assert_match "Datadog API CLI", shell_output("#{bin}/pup --help")

    assert_path_exists bash_completion/"pup"
    assert_path_exists zsh_completion/"_pup"
    assert_path_exists fish_completion/"pup.fish"
  end
end
