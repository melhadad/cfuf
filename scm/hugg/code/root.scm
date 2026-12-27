(cfuf:register-categories-not-unified '(verb punctuation prep conj relpro modal))
(cfuf:clear-bk-class)

(for-each load '("heb-types.scm"
                 "htransitivity.scm"
                 "hcomplex.scm"
                 "hnp.scm"
                 "functional2.scm"
                 "determiners.scm"
                 "misc.scm"
                 "relational.scm"
                 "functional.scm"
                 "hgr-modular.scm"))
