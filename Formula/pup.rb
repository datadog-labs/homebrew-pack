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
      url "https://github.com/DataDog/pup/releases/download/v3.0.0/pup_3.0.0_Darwin_arm64.tar.gz"
      sha256 "927cd1355d84454b14e2da98f885fa167b296d484b296934bdd28be17f2b0428"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.0/pup_3.0.0_Darwin_x86_64.tar.gz"
      sha256 "d1d3b272cf49869e1c2e0e3fb8f780b7b30ae62dfdb98fa85b203de1a02f2238"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.0.0/pup_3.0.0_Linux_arm64.tar.gz"
      sha256 "a2fb5a3817b91a86dfd68c12fe83558e2de69e0417447753f34c1a7e8df86766"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.0/pup_3.0.0_Linux_x86_64.tar.gz"
      sha256 "24a0dd80b098510b2949504857b7f976289a0d17e144ab65cb756e39aacdd3c6"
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
