(cfuf:register-categories-not-unified '(verb punctuation prep conj relpro modal))
(cfuf:clear-bk-class)

(for-each load '("types.scm"
                 "adverbial-macros.scm"
                 "transitivity.scm"
                 "voice.scm"
                 "adverbial.scm"
                 "clause.scm"
                 "mood.scm"
                 "verb-group.scm"
                 "np.scm"
                 "complex.scm"
                 "determiner.scm"
                 "special.scm"
                 "nba.scm"
                 "gr-modular.scm"))
