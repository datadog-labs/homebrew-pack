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
      url "https://github.com/DataDog/pup/releases/download/v2.7.5/pup_2.7.5_Darwin_arm64.tar.gz"
      sha256 "db1222fae60ee2b6af25dacfa8c152b4e6370511ae4d2b64cea53a14080d33d2"
    else
      url "https://github.com/DataDog/pup/releases/download/v2.7.5/pup_2.7.5_Darwin_x86_64.tar.gz"
      sha256 "dd9d7a9491bf2f554928898339eb77aa61a2f8c1ab2e311aa8ed6712750c00f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v2.7.5/pup_2.7.5_Linux_arm64.tar.gz"
      sha256 "3c01b5e577723d99f82bfa112ec671470dfb6aed710257f7da3faf949df4de4e"
    else
      url "https://github.com/DataDog/pup/releases/download/v2.7.5/pup_2.7.5_Linux_x86_64.tar.gz"
      sha256 "c4674420ca221683dd6a05648d871ecb2675e3eb8bb5f74ca9a46141699de78b"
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
