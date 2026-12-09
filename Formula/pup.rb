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
      url "https://github.com/DataDog/pup/releases/download/v3.1.0/pup_3.1.0_Darwin_arm64.tar.gz"
      sha256 "70fd4453944aafa10b48f95c4d2a371cb276f397c42a6b9b91d5e55b6cd8d145"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.1.0/pup_3.1.0_Darwin_x86_64.tar.gz"
      sha256 "cfdc7d7d0af77b55deb20c2206783f9d31e859afe906f287f606ee5b40dae6f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.1.0/pup_3.1.0_Linux_arm64.tar.gz"
      sha256 "30dc85b1c2779b3c59ee61ae054fa5323a2dc8ec0f96d1b9e3886e4c71e89690"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.1.0/pup_3.1.0_Linux_x86_64.tar.gz"
      sha256 "dc8715e9a1de4466e7e2a1f0f946c513d59d3c368e6c2c552e4f61b0fa40fd0f"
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
