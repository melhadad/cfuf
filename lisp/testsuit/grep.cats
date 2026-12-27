egrep '\(cat [^ (){]*\)' $1 | sed 's,.*\((cat [^ (){]*)\).*,\1,g' | sort |
uniq | less
