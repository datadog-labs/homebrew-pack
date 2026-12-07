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
      url "https://github.com/DataDog/pup/releases/download/v3.0.2/pup_3.0.2_Darwin_arm64.tar.gz"
      sha256 "2589a738e6ce2dc9d6c865f3572bd3e0ec028f29ce53ac99df4acd6af9bcae42"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.2/pup_3.0.2_Darwin_x86_64.tar.gz"
      sha256 "3a12aa8c3067648bfcdcf4b0150dcad6be7aa388e093e80d9507b56a6075ec59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.0.2/pup_3.0.2_Linux_arm64.tar.gz"
      sha256 "323db99ede712df0f0d4f2037cb8699f043ecf997929d6d5bbe028ef3f3fbda1"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.2/pup_3.0.2_Linux_x86_64.tar.gz"
      sha256 "2ae3f8b6823c82175cc5a7ed52e8fba54eaa4858a13c61116fc7980310da8d38"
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
