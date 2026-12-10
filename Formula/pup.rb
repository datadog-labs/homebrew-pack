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
      url "https://github.com/DataDog/pup/releases/download/v3.2.0/pup_3.2.0_Darwin_arm64.tar.gz"
      sha256 "e0ec3cd3ea31d51d2e2f0124fe6e4d20fc311b5e2b50c42a58ad96ac4a4681f4"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.0/pup_3.2.0_Darwin_x86_64.tar.gz"
      sha256 "4610da25d9e802aad3191003be72da2aced96dfdc5ea63b4748e911e8cf7020e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.0/pup_3.2.0_Linux_arm64.tar.gz"
      sha256 "f77dd19e66b7ffab4c4a512a7d5f5b7b4a91716175aea6f5265d877426ae282a"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.0/pup_3.2.0_Linux_x86_64.tar.gz"
      sha256 "25a0945251ec9d221962d2b4ea9755a267fd9f0d2ee16f3d1bfede0f4160729b"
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
