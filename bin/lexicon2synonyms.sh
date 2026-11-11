#!/usr/bin/env bash

# lexicon2synonyms.sh - a front-end to lexicon2synonyms.py

# Eric Lease Morgan <eric_morgan@infomotions.com>
# (c) Infomotions, LLC; distributed under a GNU Public License

# November 11, 2026 - first documentation, but written more than eighteen months ago


# configure
LEXICON2SYNONYMS='./bin/lexicon2synonyms.py'
ETC='etc'
LEXICON='lexicon.txt'

# get input
if [[ -z $1 ]]; then
	echo "Usage: $0 <carrel>" >&2
	exit
fi
CARREL=$1

# initialize, submit the work, and done
LEXICON=$(rdr get)/$CARREL/$ETC/$LEXICON
$LEXICON2SYNONYMS $CARREL | sponge $LEXICON
exit
