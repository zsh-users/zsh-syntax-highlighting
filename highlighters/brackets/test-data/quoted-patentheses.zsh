# Copyright © 2015 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER='echo "foo ( bar"'

expected_region_highlight=(
"11 11 bracket-error"
)
