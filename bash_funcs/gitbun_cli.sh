#!/bin/bash
# -*- coding: utf-8, tab-width: 2 -*-


function gitbun_cli () {
  local TASK="$1"; shift

  # common prep could go here

  local VAL="$TASK"
  case "$VAL" in
    [a-z]*_*_* ) ;;
    * ) VAL="${FUNCNAME}_$VAL";;
  esac
  # echo D: "type -t '$VAL': '$(type -t "$VAL")'" >&2
  [ "$(type -t "$VAL")" == function ] || return 4$(
    echo E: "Unsupported command: '$TASK'" >&2)
  "$VAL" "$@"
  return $?
}










return 0
