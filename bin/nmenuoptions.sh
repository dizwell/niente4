#!/usr/bin/env bash
####################################################################
#
# A function to write various menu options onto the screen
#
####################################################################
source "$CONFDIR/bin/nentput.sh"
SPACER="      "
escape_char=$(printf "\u1b")

if [[ "$1" == "database" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $DRAWLINES; echo -en "\e[7mDatabase\e[0m"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "I"; tput setaf $DRAWLINES; echo -en "ntegrity Checks"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "R"; tput setaf $DRAWLINES; echo -en "eporting"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "A"; tput setaf $DRAWLINES; echo -en "dministration"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "Q"; tput setaf $DRAWLINES; echo -en "uit"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo "1) Create a music database"
  tput cup  9 4; echo "2) Wipe & reload a database from scratch"
  tput cup 10 4; echo "3) Add/Remove music files incrementally"
  tput cup 11 4; echo "4) Wipe a music database"
  tput cup 13 4; echo -e "C) Change Working Database"
  tput cup 22 4; tput setaf $ALERT; echo -e "X) Exit the program" 

  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "" ) source "$CONFDIR/bin/nencreatedb.sh"; { MENUNEXT=database; break; } ;;
    1 ) source "$CONFDIR/bin/nencreatedb.sh"; { MENUNEXT=database; break; } ;;
    2 ) pick_scan_folder && source "$CONFDIR/bin/nennukedb.sh" quiet && source "$CONFDIR/bin/nenrefreshdb.sh"; { MENUNEXT=database; break; };;   # Choose the folder first; no reload if the wipe is declined
    3 ) pick_scan_folder && source "$CONFDIR/bin/nenrefreshdb.sh"; { MENUNEXT=database; break; };;   # Choose the folder first (as Giocoso)
    4 ) source "$CONFDIR/bin/nennukedb.sh" verbose; { MENUNEXT=database; break; };;
    D|d ) clear; { MENUNEXT=database; break; };;
    I|i ) clear; { MENUNEXT=integrity; break; };;
    R|r ) clear; { MENUNEXT=reporting; break; };;
    A|a ) clear; { MENUNEXT=administration; break; };;
    Q|q ) clear; { MENUNEXT=quit; break; };;
    C|c ) source "$CONFDIR/bin/nennodb.sh" database; { MENUNEXT=database; break; };;
    X|x ) exit_program ;;
    '[D') { MENUNEXT=quit; break; };;
    '[C') { MENUNEXT=integrity; break; };;
    * ) A=1;;
  esac
  done

elif [[ "$1" == "integrity" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $HOTKEY; echo -en "D"; tput setaf $DRAWLINES; echo -en "atabase"; echo -en "$SPACER"
  tput setaf $DRAWLINES; echo -en "\e[7mIntegrity Checks\e[0m"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "R"; tput setaf $DRAWLINES; echo -en "eporting"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "A"; tput setaf $DRAWLINES; echo -en "dministration"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "Q"; tput setaf $DRAWLINES; echo -en "uit"
  # ======================================================================================================
  tput cup 3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo -e "1) Perform a full integrity check"
  tput cup  9 4; echo "2) Perform a differential integrity check"
  tput cup 10 4; echo "3) Perform a fast integrity check"
  tput cup 11 4; echo "4) Check album art for all files"
  tput cup 12 4; echo "5) Check album art for new files"
  tput cup 13 4; echo "6) Check all files for volume boosts"
  tput cup 14 4; echo "7) Check new files for volume boosts"
  tput cup 16 4; echo -e "C) Change Working Database"
  tput cup 22 4; tput setaf $ALERT; echo -e "X) Exit the program" 
  
  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "" ) source "$CONFDIR/bin/nenintegrity.sh" full; { MENUNEXT=integrity; break; };;
    1 ) source "$CONFDIR/bin/nenintegrity.sh" full; { MENUNEXT=integrity; break; };;
    2 ) source "$CONFDIR/bin/nenintegrity.sh" diff; { MENUNEXT=integrity; break; };;
    3 ) source "$CONFDIR/bin/nenintegrity.sh" logic; { MENUNEXT=integrity; break; };;
    4 ) source "$CONFDIR/bin/nenartscan.sh" full; { MENUNEXT=integrity; break; };;
    5 ) source "$CONFDIR/bin/nenartscan.sh" diff; { MENUNEXT=integrity; break; };;
    6 ) source "$CONFDIR/bin/nenvolchk.sh" full; { MENUNEXT=integrity; break; };;
    7 ) source "$CONFDIR/bin/nenvolchk.sh" partial; { MENUNEXT=integrity; break; };;
    D|d ) clear; { MENUNEXT=database; break; };;
    I|i ) clear; { MENUNEXT=integrity; break; };;
    R|r ) clear; { MENUNEXT=reporting; break; };;
    A|a ) clear; { MENUNEXT=administration; break; };;
    Q|q ) clear; { MENUNEXT=quit; break; };;
    C|c ) source "$CONFDIR/bin/nennodb.sh" database; { MENUNEXT=integrity; break; };;
    X|x ) exit_program ;;
    '[D') { MENUNEXT=database; break; };;
    '[C') { MENUNEXT=reporting; break; };;
    * ) A=1;;
  esac
  done

elif [[ "$1" == "reporting" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $HOTKEY; echo -en "D"; tput setaf $DRAWLINES; echo -en "atabase"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "I"; tput setaf $DRAWLINES; echo -en "ntegrity Checks"; echo -en "$SPACER"
  tput setaf $DRAWLINES; echo -en "\e[7mReporting\e[0m"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "A"; tput setaf $DRAWLINES; echo -en "dministration"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "Q"; tput setaf $DRAWLINES; echo -en "uit"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo -e "1) General Reports"
  tput cup  9 4; echo "2) Logical Issues Reports"
  tput cup 10 4; echo "3) Other Reports"
  tput cup 11 4; echo "4) Advanced SQL Reporting"
  tput cup 13 4; echo -e "C) Change Working Database"
  tput cup 22 4; tput setaf $ALERT; echo -e "X) Exit the program" 
  
  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "" ) { MENUNEXT=sub:general; break; };;
    1 ) { MENUNEXT=sub:general; break; };;
    2 ) { MENUNEXT=sub:logical; break; };;
    3 ) { MENUNEXT=sub:other; break; };;
    4 ) { MENUNEXT=sub:advsql; break; };;
    D|d ) clear; { MENUNEXT=database; break; };;
    I|i ) clear; { MENUNEXT=integrity; break; };;
    R|r ) clear; { MENUNEXT=reporting; break; };;
    A|a ) clear; { MENUNEXT=administration; break; };;
    Q|q ) clear; { MENUNEXT=quit; break; };;
    C|c ) source "$CONFDIR/bin/nennodb.sh" database; { MENUNEXT=reporting; break; };;
    X|x ) exit_program ;;
    '[D') { MENUNEXT=integrity; break; };;
    '[C') { MENUNEXT=administration; break; };;
    * ) A=1;;
  esac
  done

elif [[ "$1" == "administration" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $HOTKEY; echo -en "D"; tput setaf $DRAWLINES; echo -en "atabase"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "I"; tput setaf $DRAWLINES; echo -en "ntegrity Checks"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "R"; tput setaf $DRAWLINES; echo -en "eporting"; echo -en "$SPACER"
  tput setaf $DRAWLINES; echo -en "\e[7mAdministration\e[0m"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "Q"; tput setaf $DRAWLINES; echo -en "uit"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}"
  tput cup  8 4; tput setaf $MAINTEXT; echo -e "1) Edit Configuration File"
  tput cup  9 4; echo -e "2) Display software licence"
  tput cup 10 4; echo -e "3) Wipe the Niente operations log"
  tput cup 11 4; echo -e "4) Change the program colour scheme"
  tput cup 12 4; echo -e "5) Check for a newer version"
  tput cup 14 4; echo -e "C) Change Working Database"
  tput cup 22 4; tput setaf $ALERT; echo -e "X) Exit the program"  
  
  until [[ "$option" == "q" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
   "" ) clear; source "$CONFDIR/bin/nenconf.sh"; { MENUNEXT=administration; break; } ;;
    1 ) clear; source "$CONFDIR/bin/nenconf.sh"; { MENUNEXT=administration; break; } ;;
    2 ) if [[ ! -d "$CONFDIR/tmp" ]]; then mkdir -p "$CONFDIR/tmp"; fi
        # As Giocoso and Semplice: fetched from main (the release), trying up to five times; only a non-empty file counts
        if [[ ! -s "$CONFDIR/tmp/license.txt" ]]; then
          for attempt in {1..5}; do
            if wget -q --tries=1 "https://raw.githubusercontent.com/dizwell/niente4/main/LICENSE" -O "$CONFDIR/tmp/license.txt" && [[ -s "$CONFDIR/tmp/license.txt" ]]; then
              break
            fi
            sleep 1
          done
        fi
        if [[ -s "$CONFDIR/tmp/license.txt" ]]; then
          fmt -w 90 < "$CONFDIR/tmp/license.txt" > "$CONFDIR/tmp/licensewrapped.txt"
          $SEDPROG -i 's/\\n/\n/g' "$CONFDIR/tmp/licensewrapped.txt"  # Sorts out spurious extra blank lines, replacing them with singles
          $SEDPROG -i '1s/^/\n/' "$CONFDIR/tmp/licensewrapped.txt"    # Add a blank line to the start of the file for appearance's sake
          dialog --backtitle "Niente GPL v2 Software Licence" --title " Text of the GPLv2 Licence " --ok-label "OK" --extra-button --extra-label "Cancel" --textbox "$CONFDIR/tmp/licensewrapped.txt" 20 95
        else
          rm -f "$CONFDIR/tmp/license.txt"
          dialog --backtitle "Niente GPL v2 Software Licence" --msgbox "\nThe licence text could not be downloaded. Please check your internet connection and try again." 9 70
        fi
        { MENUNEXT=administration; break; } ;;
    3 ) clear; source "$CONFDIR/bin/nenlogdel.sh"; { MENUNEXT=administration; break; } ;;
    4 ) clear; source "$CONFDIR/bin/nencolour.sh"; { MENUNEXT=administration; break; };;
    5 ) check_new_version; { MENUNEXT=administration; break; };;

    D|d ) clear; { MENUNEXT=database; break; };;
    I|i ) clear; { MENUNEXT=integrity; break; };;
    R|r ) clear; { MENUNEXT=reporting; break; };;
    A|a ) clear; { MENUNEXT=administration; break; };;
    Q|q ) clear; { MENUNEXT=quit; break; };;
    C|c ) source "$CONFDIR/bin/nennodb.sh" database; { MENUNEXT=administration; break; };;
    X|x ) exit_program ;;
    '[D') { MENUNEXT=reporting; break; };;
    '[C') { MENUNEXT=quit; break; };;
    * ) A=1;;
  esac
  done

elif [[ "$1" == "quit" ]]; then
  # ======================================================================================================
  tput cup  5 4
  tput setaf $HOTKEY; echo -en "D"; tput setaf $DRAWLINES; echo -en "atabase"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "I"; tput setaf $DRAWLINES; echo -en "ntegrity Checks"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "R"; tput setaf $DRAWLINES; echo -en "eporting"; echo -en "$SPACER"
  tput setaf $HOTKEY; echo -en "A"; tput setaf $DRAWLINES; echo -en "dministration"; echo -en "$SPACER"
  tput setaf $DRAWLINES; echo -en "\e[7mQuit\e[0m"
  # ======================================================================================================
  tput cup  3 4; tput setaf $LOGO; echo -en "Using database: "; tput setaf $INFOTEXT; echo -en "${DBNAME^}";
  tput cup  8 4; tput setaf $MAINTEXT; echo -e "1) Quit the Program"
  
  until [[ "$option" == "Z" ]]; do
  tput cup 25 4; tput setaf $MAINTEXT; echo -n "Type a menu item: "; tput setaf $SPINNER;
  tput cup 25 24; tput cvvis; read -n 1 -s -r option
  if [[ $option == "$escape_char" ]]; then
    read -rsn2 option
  fi
  case $option in
    ""  ) exit_program ;;
    1   ) exit_program ;;
    D|d ) clear; { MENUNEXT=database; break; };;
    I|i ) clear; { MENUNEXT=integrity; break; };;
    R|r ) clear; { MENUNEXT=reporting; break; };;
    A|a ) clear; { MENUNEXT=administration; break; };;
    Q|q ) clear; { MENUNEXT=quit; break; };;
    X|x ) exit_program ;;
    '[D') { MENUNEXT=administration; break; };;
    '[C') { MENUNEXT=database; break; };;
    * ) A=1;;
  esac
  done
fi

