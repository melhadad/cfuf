(load (string-append *cfuf-common-path* "testsuit/ir1.scm"))
(store-verbs '(("sell" "sells" "sold" "selling" "sold")))

(def-test-func 'ir1_1 "Mary is liked by John." _ir1_1)
(def-test-func 'ir1_2 "<fail>" _ir1_2)
(def-test-func 'ir1_3 "Cars are sold by John." _ir1_3)
(def-test-func 'ir1_4 "The meal is eaten by the man." _ir1_4)
