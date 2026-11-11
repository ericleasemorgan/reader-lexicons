#!/usr/bin/env bash

# lexicon2related.sh - a front-end to lexicon2related.py

# Eric Lease Morgan <eric_morgan@infomotions.com>
# (c) Infomotions, LLC; distributed under a GNU Public License

# November 11, 2026 - first documentation but written more than a year ago


# configure
LEXICON2RELATED='./bin/lexicon2related.py'
ETC='etc'
LEXICON='lexicon.txt'

# get input
if [[ -z $1 ]]; then
	echo "Usage: $0 <carrel> <threshold>" >&2
	exit
fi
CARREL=$1
THRESHOLD=$2

# initialize, submit the work, and done
LEXICON=$(rdr get)/$CARREL/$ETC/$LEXICON
$LEXICON2RELATED $CARREL $THRESHOLD | sponge $LEXICON
exit
