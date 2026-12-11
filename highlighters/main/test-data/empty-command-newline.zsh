# Copyright © 2019 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Newline after semicolon isn't unknown-token
BUFFER=$':;\n:'

expected_region_highlight=(
  '1 1 builtin' # :
  '2 2 commandseparator' # ;
  '3 3 commandseparator' # \n
  '4 4 builtin' # :
)
