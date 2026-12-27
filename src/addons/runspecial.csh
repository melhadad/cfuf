#!/bin/csh -f

cd inputs
foreach file (cset fset pattern control)
  echo ${file}:
  echo '***'
  cat $file
  echo '***'
  ../bin/debug/runspecial -$file $file
  echo '__________________________________________'
end
