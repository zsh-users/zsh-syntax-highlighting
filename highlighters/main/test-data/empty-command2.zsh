# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Same test data and expectations as empty-command.zsh; the only difference is:
touch ';'

BUFFER='echo; ;'

expected_region_highlight=(
  "1 4 builtin" # echo
  "5 5 commandseparator" # ;
  "7 7 unknown-token" # ;
)
