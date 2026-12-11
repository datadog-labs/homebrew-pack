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
      url "https://github.com/DataDog/pup/releases/download/v3.2.1/pup_3.2.1_Darwin_arm64.tar.gz"
      sha256 "330029707b455660d0677af709043f66c6fbcf34e51eaa3aa8d5ce968ace573f"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.1/pup_3.2.1_Darwin_x86_64.tar.gz"
      sha256 "fe1608d588cfc44ca7cdf095cadec76a45c79de75523458db269fd03447b0555"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.1/pup_3.2.1_Linux_arm64.tar.gz"
      sha256 "366188533e064d03584981ed5cfc1eb6feef417d3c1f3f91953e5d9527b02cd9"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.1/pup_3.2.1_Linux_x86_64.tar.gz"
      sha256 "c190e23f63b31f7bc6f7f5c3eb194ee9760485670cb603890f0d79a90459c2cf"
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
