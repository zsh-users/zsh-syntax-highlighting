# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# sudo(8) resolves its target command via execvp(3)-style lookup, which never
# searches $path for a name containing a slash -- unlike the shell's own
# PATH_DIRS option (see option-path_dirs.zsh). So even though PATH_DIRS makes
# 'bar/testing-issue-228' resolve to a real command when run directly, the
# same word after 'sudo' should not, since sudo itself wouldn't find it (#595).
#
# The first two occurrences in one buffer are deliberate: _zsh_highlight_main__type's
# command-type cache is keyed on the command name alone and persists for the
# whole buffer (reset only on precmd), so this also guards against the first,
# plain-command occurrence (correctly classified "command" under PATH_DIRS)
# poisoning the cache and leaking that result into the second, sudo-prefixed
# occurrence of the exact same name.
if [[ $OSTYPE == msys ]]; then
  skip_test='Cannot chmod +x in msys2'
else
  setopt PATH_DIRS
  mkdir -p foo/bar
  touch foo/bar/testing-issue-228
  chmod  +x foo/bar/testing-issue-228
  path+=( "$PWD"/foo )

  # sudo may not be installed where the tests are run
  sudo(){}
  local cmd=bar/testing-issue-228

  BUFFER='bar/testing-issue-228; sudo bar/testing-issue-228; sudo $cmd; command bar/testing-issue-228'

  expected_region_highlight=(
    "1 21 command" # bar/testing-issue-228 (plain, PATH_DIRS applies)
    "22 22 commandseparator" # ;
    "24 27 precommand" # sudo
    "29 49 unknown-token" # bar/testing-issue-228 -- not found via sudo's own lookup, even though the name was just cached as "command" above
    "50 50 commandseparator" # ;
    "52 55 precommand" # sudo
    "57 60 unknown-token" # $cmd
    "61 61 commandseparator" # ;
    "63 69 precommand" # command
    "71 91 command" # bar/testing-issue-228 (zsh looks it up itself, so PATH_DIRS applies)
  )
fi
