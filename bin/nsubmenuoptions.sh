#!/usr/bin/env bash
####################################################################
#
# A function to write various menu options onto the screen
#
####################################################################
source "$CONFDIR/bin/nentput.sh"
SPACER="      "
escape_char=$(printf "\u1b")

source "$CONFDIR/bin/nmenudraw.sh"
if [[ "$1" == "general" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $DRAWLINES; echo -en "\e[7mGeneral Reports\e[0m"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "L"; tput setaf $DRAWLINES; echo -en "ogical Issues Reports"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "O"; tput setaf $DRAWLINES; echo -en "ther Reports"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "A"; tput setaf $DRAWLINES; echo -en "dvanced SQL"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo "1) Aggregate Statistics"
  tput cup  9 4; echo "2) Files with physical corruption"
  tput cup 10 4; echo "3) Files not yet analysed at all"
  tput cup 11 4; echo "4) Files with one or more missing tags"
  tput cup 22 4; tput setaf $ALERT; echo -e "M) Return to Main Menu"
  
  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "") source "$CONFDIR/bin/nenreports.sh" aggsts; { MENUNEXT=sub:general; break; } ;;
    1) source "$CONFDIR/bin/nenreports.sh" aggsts; { MENUNEXT=sub:general; break; } ;;
    2) source "$CONFDIR/bin/nenreports.sh" phys; { MENUNEXT=sub:general; break; } ;;
    3) source "$CONFDIR/bin/nenreports.sh" nya; { MENUNEXT=sub:general; break; } ;;
    4) source "$CONFDIR/bin/nenreports.sh" nulltg; { MENUNEXT=sub:general; break; } ;;
    '[D') { MENUNEXT=sub:advsql; break; };;
    '[C') { MENUNEXT=sub:logical; break; };;
    G|g ) clear; { MENUNEXT=sub:general; break; };;
    L|l ) clear; { MENUNEXT=sub:logical; break; };;
    O|o ) clear; { MENUNEXT=sub:other; break; };;
    A|a ) clear; { MENUNEXT=sub:advsql; break; };;
    M|m ) clear; { MENUNEXT=reporting; break; };;
    * ) A=1;;
  esac
  done

elif [[ "$1" == "logical" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $HOTKEY; echo -en "G"; tput setaf $DRAWLINES; echo -en "eneral Reports"; echo -en "$SPACER"
  tput setaf $DRAWLINES; echo -en "\e[7mLogical Issues Reports\e[0m"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "O"; tput setaf $DRAWLINES; echo -en "ther Reports"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "A"; tput setaf $DRAWLINES; echo -en "dvanced SQL"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo -e "1) Inconsistent DATE & ALBUM tags"
  tput cup  9 4; echo "2) Inconsistent TRACKNUMBER tags"
  tput cup 10 4; echo "3) Inconsistent PERFORMER & COMMENT tags"
  tput cup 11 4; echo "4) Inconsistent PERFORMER & ALBUM tags"
  tput cup 12 4; echo "5) Inconsistent ARTIST & COMPOSER tags"
  tput cup 13 4; echo "6) Incongruous Bit Depth & Sample Rates"
  tput cup 22 4; tput setaf $ALERT; echo -e "M) Return to Main Menu"
  
  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "") source "$CONFDIR/bin/nenreports.sh" dates; { MENUNEXT=sub:logical; break; } ;;
    1) source "$CONFDIR/bin/nenreports.sh" dates; { MENUNEXT=sub:logical; break; } ;;
    2) source "$CONFDIR/bin/nenreports.sh" track; { MENUNEXT=sub:logical; break; } ;;
    3) source "$CONFDIR/bin/nenreports.sh" comper; { MENUNEXT=sub:logical; break; } ;;
    4) source "$CONFDIR/bin/nenreports.sh" albper; { MENUNEXT=sub:logical; break; } ;;
    5) source "$CONFDIR/bin/nenreports.sh" artcom; { MENUNEXT=sub:logical; break; } ;;
    6) source "$CONFDIR/bin/nenreports.sh" bits; { MENUNEXT=sub:logical; break; } ;;
    '[D') { MENUNEXT=sub:general; break; };;
    '[C') { MENUNEXT=sub:other; break; };;
    G|g ) clear; { MENUNEXT=sub:general; break; };;
    L|l ) clear; { MENUNEXT=sub:logical; break; };;
    O|o ) clear; { MENUNEXT=sub:other; break; };;
    A|a ) clear; { MENUNEXT=sub:advsql; break; };;
    M|m ) clear; { MENUNEXT=reporting; break; };;
    * ) A=1;;
  esac
  done

elif [[ "$1" == "other" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $HOTKEY; echo -en "G"; tput setaf $DRAWLINES; echo -en "eneral Reports"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "L"; tput setaf $DRAWLINES; echo -en "ogical Issues Reports"; echo -en "$SPACER"
  tput setaf $DRAWLINES; echo -en "\e[7mOther Reports\e[0m"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "A"; tput setaf $DRAWLINES; echo -en "dvanced SQL"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo -e "1) Recordings with album art issues"
  tput cup  9 4; echo "2) Folders with potential real volume boosts"
  tput cup 10 4; echo "3) Recordings with missing ReplayGain"
  tput cup 11 4; echo "4) Files missing audio data in filenames"
  tput cup 12 4; echo "5) Folders with multiple physical files"
  tput cup 13 4; echo "6) Possible duplicate recordings"
  tput cup 14 4; echo "7) Display the operations log"
  tput cup 22 4; tput setaf $ALERT; echo -e "M) Return to Main Menu"

  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "") source "$CONFDIR/bin/nenreports.sh" badart; { MENUNEXT=sub:other; break; } ;;
    1) source "$CONFDIR/bin/nenreports.sh" badart; { MENUNEXT=sub:other; break; } ;;
    2) source "$CONFDIR/bin/nenreports.sh" maxv; { MENUNEXT=sub:other; break; } ;;
    3) source "$CONFDIR/bin/nenreports.sh" replay; { MENUNEXT=sub:other; break; } ;;
    4) source "$CONFDIR/bin/nenreports.sh" namebt; { MENUNEXT=sub:other; break; } ;;
    5) source "$CONFDIR/bin/nenreports.sh" multtk; { MENUNEXT=sub:other; break; } ;;
    6) source "$CONFDIR/bin/nenreports.sh" dupes; { MENUNEXT=sub:other; break; } ;;
    7) source "$CONFDIR/bin/nenreports.sh" ops; { MENUNEXT=sub:other; break; } ;;
    '[D') { MENUNEXT=sub:logical; break; };;
    '[C') { MENUNEXT=sub:advsql; break; };;
    G|g ) clear; { MENUNEXT=sub:general; break; };;
    L|l ) clear; { MENUNEXT=sub:logical; break; };;
    O|o ) clear; { MENUNEXT=sub:other; break; };;
    A|a ) clear; { MENUNEXT=sub:advsql; break; };;
    M|m ) clear; { MENUNEXT=reporting; break; };;
    * ) A=1;;
  esac
  done
elif [[ "$1" == "advsql" ]]; then
  # ======================================================================================================
  # Advanced SQL is the top bar's fourth item: arriving here only highlights it; Enter then does what the
  # Reporting menu's option 4 does
  tput cup  5 4
  tput setaf $HOTKEY; echo -en "G"; tput setaf $DRAWLINES; echo -en "eneral Reports"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "L"; tput setaf $DRAWLINES; echo -en "ogical Issues Reports"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "O"; tput setaf $DRAWLINES; echo -en "ther Reports"; echo -en "$SPACER"
  tput setaf $DRAWLINES; echo -en "\e[7mAdvanced SQL\e[0m"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo "1) Report by use of SQL"
  tput cup  9 4; echo "2) Open DB Browser for SQLite"
  tput cup 10 4; echo "3) Open DBeaver"
  tput cup 22 4; tput setaf $ALERT; echo -e "M) Return to Main Menu"

  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "") source "$CONFDIR/bin/nenreports.sh" advsql; { MENUNEXT=sub:advsql; break; } ;;
    1) source "$CONFDIR/bin/nenreports.sh" advsql; { MENUNEXT=sub:advsql; break; } ;;
    2) open_dbbrowser; clear; { MENUNEXT=sub:advsql; break; } ;;
    3) open_dbeaver; clear; { MENUNEXT=sub:advsql; break; } ;;
    '[D') { MENUNEXT=sub:other; break; };;
    '[C') { MENUNEXT=sub:general; break; };;
    G|g ) clear; { MENUNEXT=sub:general; break; };;
    L|l ) clear; { MENUNEXT=sub:logical; break; };;
    O|o ) clear; { MENUNEXT=sub:other; break; };;
    A|a ) clear; { MENUNEXT=sub:advsql; break; };;
    M|m ) clear; { MENUNEXT=reporting; break; };;
    * ) A=1;;
  esac
  done
fi
