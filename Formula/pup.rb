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
      url "https://github.com/DataDog/pup/releases/download/v3.0.3/pup_3.0.3_Darwin_arm64.tar.gz"
      sha256 "b60a92f2c033a8f3904dda1a8ae3593f6d2f9cb7bfd73a0609f952cd560b1e05"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.3/pup_3.0.3_Darwin_x86_64.tar.gz"
      sha256 "626c73825e867fe983dc5027433de23829352658fc1f06da4fa5af3d7498fe3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.0.3/pup_3.0.3_Linux_arm64.tar.gz"
      sha256 "bcf211a9beee7c2df8374fb46d47f7747e06f1a42716e0f1ab86ad79346b126f"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.3/pup_3.0.3_Linux_x86_64.tar.gz"
      sha256 "ff84ef2b30171930877d0039c68c49a820855fd911d4364287320f192a33c174"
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
