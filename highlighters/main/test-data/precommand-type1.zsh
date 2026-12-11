# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Test the behaviour of a builtin that exists as a command as well.
# The spaces in $BUFFER are to align precommand-type*.zsh test files.
BUFFER=$'test  ; builtin test  ; builtin command test  ; nice test  '

# Our expectations assumes that a 'test' external command exists (in addition
# to the 'test' builtin).  Let's verify that, using the EQUALS option (which
# is on by default).  If there's no 'test' command, the expansion will fail,
# diagnose a message on stdout, and the harness will detect a failure.
#
# This seems to work on all platforms, insofar as no one ever reported a bug
# about their system not having a 'test' binary in PATH.  That said, if someone
# ever does see this test fail for this reason, we should explicitly create
# a 'test' executable in cwd and 'rehash'.
: =test

expected_region_highlight=(
  '1 4 builtin' # test
  '7 7 commandseparator' # ;

  '9 15 precommand' # builtin
  '17 20 builtin' # test
  '23 23 commandseparator' # ;

  '25 31 precommand' # builtin
  '33 39 precommand' # command
  '41 44 command "issue #608"' # test
  '47 47 commandseparator' # ;

  '49 52 precommand' # nice
  '54 57 command "issue #608"' # test
)
