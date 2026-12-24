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
      url "https://github.com/DataDog/pup/releases/download/v3.4.0/pup_3.4.0_Darwin_arm64.tar.gz"
      sha256 "0eee34078633279ea17d4a0918887eb1bd00aa00f1e647eebb4ffa6af310921d"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.4.0/pup_3.4.0_Darwin_x86_64.tar.gz"
      sha256 "e467686aec13cf32aa1d77a6a7c177f298955945a899796bab83b7250b044085"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.4.0/pup_3.4.0_Linux_arm64.tar.gz"
      sha256 "e9b462a5217ad48a1f1a91c64f7c536100735e4d717497a4fb0afb9c6cc9f1da"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.4.0/pup_3.4.0_Linux_x86_64.tar.gz"
      sha256 "e61be5aa254db45d4301472e48da6ea20211e67f90b495fe24be94a04d8ed691"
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
