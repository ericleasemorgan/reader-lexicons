#!/usr/bin/env python

# lexicon2vectors.py - given a carrel and an integer (i), output words and their i similar words in the form of an edges table; useful for visualizing clusters of lexicon words

# Eric Lease Morgan <eric_morgan@infomotions.com>
# (c) Infomotions, LLC; distributed under a GNU Public License

# November 11, 2026 - first documentation but written more than a year ago


# configure
HEADER  = [ 'source', 'target', 'weight' ]
LIBRARY = 'localLibrary'

# require
import rdr
import sys

# get input and make it operating sytem independent
if len( sys.argv ) !=3 : sys.exit( 'Usage: ' + sys.argv[ 0 ] + " <carrel> <topn>" )
carrel = sys.argv[ 1 ]
topn   = int( sys.argv[ 2 ] )

# initialize
library = rdr.configuration( LIBRARY )
lexicon = library/carrel/( rdr.ETC )/( rdr.LEXICON )
with open( lexicon ) as handle: lexicon = handle.read().splitlines()

# sanity check
rdr.checkForSemanticIndex( carrel, rdr.configuration( LIBRARY ) )

# start the output
print( '\t'.join( HEADER ) )

# process each word in the lexicon
for word in lexicon :

	# do the work and process each result
	try : results = rdr.word2vec( carrel, type='similarity', query=word, topn=topn ).splitlines()
	except AttributeError : continue
	
	for result in results :

		# parse and output
		( similarity, score ) = result.split( '\t' )
		print( '\t'.join( [ word, similarity, str( score ) ] ) )

# done
exit()
