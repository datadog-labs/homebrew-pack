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
      url "https://github.com/DataDog/pup/releases/download/v3.3.0/pup_3.3.0_Darwin_arm64.tar.gz"
      sha256 "826f658b1207718f688e65a20957c11a28cb33897b1c5ac622f41083f4d2571f"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.3.0/pup_3.3.0_Darwin_x86_64.tar.gz"
      sha256 "e433161a02eb87d0ecf40ac399407aaa669d7e2502ed335ec352f063b4e3a30f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.3.0/pup_3.3.0_Linux_arm64.tar.gz"
      sha256 "74b1e20c7a3c442da18913321a1b85f12042e710e403f8e8f108921664a1b2b0"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.3.0/pup_3.3.0_Linux_x86_64.tar.gz"
      sha256 "1ecb302bb4a7bd8703d7426e61bcd2892bcb0aa70ed0ec7e0c3f02ac053ea009"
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
