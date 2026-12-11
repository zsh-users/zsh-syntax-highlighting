# Copyright © 2017 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

setopt interactive_comments

BUFFER=': <<#foo'

expected_region_highlight=(
  "1 1 builtin" # :
  "3 4 redirection" # <<
  "5 8 comment" # #foo
)
