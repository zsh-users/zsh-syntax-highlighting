# Copyright © 2016 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if [[ $OSTYPE == msys ]]; then
  skip_test='Cannot chmod +x in msys2' # cargo culted from option-path_dirs.zsh
else
  mkdir kappa
  touch kappa.exe
  chmod +x kappa.exe
  cd kappa
  
  BUFFER='$PWD.exe; ${PWD}.exe'
  
  expected_region_highlight=(
    "1 8 unknown-token" # $PWD.exe - not eval'd; issue #328
    "9 9 commandseparator" # ;
    "11 20 unknown-token" # ${PWD}.exe
  )
fi
