# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

mkdir mydir
touch mydir/path-tilde-named.test
hash -d D=mydir

BUFFER='ls ~D/path-tilde-named.test ~"D"'

expected_region_highlight=(
  "1 2  command" # ls
  "4 27 path" # ~D/path-tilde-named.test
  "29 32 path" # ~"D"
  "30 32 double-quoted-argument" # "D"
)
