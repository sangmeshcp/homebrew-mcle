#!/bin/sh
# Installs this checkout's formula from a throwaway tap and runs its test.
set -eu
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1
brew=$(command -v brew || echo /home/linuxbrew/.linuxbrew/bin/brew)
"$brew" tap-new --no-git local/mcle
cp Formula/mcle.rb "$("$brew" --repository local/mcle)/Formula/mcle.rb"
"$brew" install local/mcle/mcle
"$brew" test local/mcle/mcle
"$brew" uninstall mcle
"$brew" untap local/mcle
