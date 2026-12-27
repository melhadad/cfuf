#!/bin/csh -f

cd inputs
foreach file (addr external type value)
  echo ${file}:
  echo '***'
  cat $file
  echo '***'
  ../bin/debug/runvalue $file
  echo '__________________________________________'
end
