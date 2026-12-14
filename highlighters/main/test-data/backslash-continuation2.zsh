# Copyright © 2020 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'echo foo\\\nbar"baz"'

expected_region_highlight=(
  '1 4 builtin' # echo
  '6 18 default "issue #705"' # foo\\\nbar"baz"
  '14 18 double-quoted-argument "issue #705"' # "baz"
  # TODO: when fixing this, see if we can highlight the backslash-newline sequence as a comment.
)
