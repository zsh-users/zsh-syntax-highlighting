# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

# Define named and anonymous function using the alternative syntax
BUFFER=$'function f { pwd }; function { pwd }'

expected_region_highlight=(
  '1 8 reserved-word' # function
  '10 10 default' # f
  '12 12 reserved-word' # {
  '14 16 builtin' # pwd
  '18 18 reserved-word' # }
  '19 19 commandseparator' # ;
  '21 28 reserved-word' # function
  '30 30 reserved-word' # {
  '32 34 builtin' # pwd
  '36 36 reserved-word' # }
)
