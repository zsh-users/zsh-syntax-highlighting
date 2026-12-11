# Copyright © 2018 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

BUFFER=$'\\\n; ls'

expected_region_highlight=(
  '3 3 unknown-token' # ;
  '5 6 command' # ls
)
