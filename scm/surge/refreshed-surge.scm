(define gr '
  ((alt top-level-cat
        (:wait {^ cat})
        (((cat #(under ds))
          (alt simple
               (:index simple)
               (((simple yes)
                 (directive none)
                 (subordinate none)
                 (connective none)
                 (cset ((= pc)))
                 (pattern (pc)))
                ((simple no)
                 (cset ((= connective directive subordinate)))
                 (alt connective
                      (((connective none)
                        (subordinate none)
                        (pattern (directive)))
                       ((connective
                          ((cat connective) (break-sentence no)))
                        (subordinate given)
                        (subordinate ((punctuation ((after ",")))))
                        (alt ds-order
                             (:wait {^ connective order})
                             (:index (connective order))
                             (((connective ((order dcs)))
                               (pattern (directive connective subordinate)))
                              ((connective ((order scd)))
                               (pattern (subordinate connective directive))))))
                       ((connective
                          ((cat connective) (break-sentence yes)))
                        (subordinate given)
                        (pattern (subordinate connective directive))
                        (connective ((punctuation ((capitalize yes)))))
                        (subordinate ((punctuation ((after "."))))))
                       ((connective sentence)
                        (subordinate given)
                        (pattern (subordinate directive))
                        (directive ((punctuation ((capitalize yes)))))
                        (subordinate ((punctuation ((after "."))))))))))))
         ((cat #(under connective))
          (pattern (head))
          (head ((lex {^2 lex}) (cat conj)))
          (alt connective-lex
               (:index (head lex))
               (((head ((lex "so"))) (order scd))
                ((head ((lex "and"))) (order scd))
                ((head ((lex "since"))) (order dcs))
                ((head ((lex "because"))) (order dcs))
                ((head ((lex "although"))) (order dcs))
                ((head ((lex "but"))) (order scd))
                ((head ((lex "therefore"))) (order scd)))))
         ((cat simple-clause)
          (generic-cat clause)
          (complex none)
          (verb {^ process})
          (proc {^ process})
          (partic {^ participants})
          (circum {^ circumstances})
          (pred-modif {^ predicate-modifiers})
          (process ((type {^ process-type})))
          (process-type {^ process process-type})
          (lex-roles {^ lexical-roles})
          (participants
            ((fset (agent affected
                          created
                          range
                          processor
                          phenomenon
                          sayer
                          addressee
                          verbalization
                          carrier
                          attribute
                          identified
                          identifier
                          located
                          location
                          time
                          possessor
                          possessed))))
          (alt type-of-roles
               (((lexical-roles none) (partic given))
                ((lexical-roles given)
                 (partic none)
                 (process-type lexical))
                ((synt-roles given)
                 (partic none)
                 (process-type syntactic))
                ((lexical-roles none)
                 (partic none)
                 (alt (((process-type natural-phenom))
                       ((mood #(under imperative))
                        (process
                          ((alt (((type #(under material))
                                  (effective #(under no)))
                                 ((type #(under mental))
                                  (transitive #(under no))))))))
                       ((partic any)))))))
          (oblique ((fset (1 2 3 4 5 6 7 8))))
          (synt-roles
            ((fset (subject
                     object
                     iobject
                     subj-comp
                     obj-comp
                     dative
                     by-obj))))
          (innermost-role {^ oblique 1})
          (alt mood
               (:index mood)
               (:demo "Deciding between mood finite and non-finite")
               (((mood finite)
                 (alt finite
                      (:index mood)
                      (:demo "Is the clause declarative, interrogative, relative or subordinate?")
                      (((mood declarative)
                        (generic-mood declarative)
                        (pattern
                          ({^ headers
                              1}
                              {^
                              headers
                              2}
                              stop-header
                              dots
                              start
                              dots)))
                       ((mood interrogative)
                        (generic-mood interrogative)
                        (scope ((gap yes)))
                        (alt (((mood wh) (dative-move no)) ((mood yes-no))))
                        (process ((interrogative {^2 mood})))
                        (cset ((- fronted-aux)))
                        (alt aux
                             (:wait {^ verb tensed-feature})
                             (((fronted-aux
                                 ((person {^2 verb tensed-feature person})
                                  (number {^2 verb tensed-feature number})
                                  (ending {^2 verb tensed-feature ending})
                                  (tense {^2 verb tensed-feature tense})
                                  (cat {^2 verb tensed-feature cat})
                                  (lex {^2 verb tensed-feature lex})))))))
                       ((mood bound)
                        (generic-mood declarative)
                        (pattern
                          (stop-header dots binder dots start dots))
                        (binder ((cat conj)))
                        (alt bound-moods
                             (:index mood)
                             (((mood bound-nominal)
                               (binder
                                 ((lex ((alt (given "that" "whether" "if"))))))
                               (alt bound-scoped
                                    (:index scoped)
                                    (:wait scoped)
                                    (((scoped no))
                                     ((scoped #(under yes))
                                      (binder ((gap yes))))))
                               (alt mood-bound-nominal
                                    (:index mood)
                                    (((mood bound-nominal-declarative))
                                     ((mood bound-nominal-subjunctive)
                                      (modality none)
                                      (epistemic-modality none)
                                      (deontic-modality none)
                                      (process ((ending root)))))))
                              ((mood bound-adverbial)))))
                       ((mood relative)
                        (generic-mood relative)
                        (scope ((gap yes)))))))
                ((mood non-finite)
                 (modality none)
                 (epistemic-modality none)
                 (deontic-modality none)
                 (alt non-finite-moods
                      (:index mood)
                      (((mood imperative)
                        (generic-mood imperative)
                        (process ((ending root) (voice active)))
                        (innermost-role ((alt (none ((gap yes))))))
                        (pattern (stop-header dots start dots)))
                       ((pattern (stop-header binder dots start dots))
                        (generic-mood embedded-mood)
                        (alt non-finite-binder
                             (((binder none)) ((binder ((cat conj))))))
                        (alt embedded-moods
                             (:index mood)
                             (((mood present-participle)
                               (process ((ending present-participle))))
                              ((mood past-participle)
                               (process
                                 ((ending past-participle)
                                  (tensed-feature ((gap yes)))
                                  (voice passive))))
                              ((mood verbless)
                               (process ((type ascriptive) (gap yes))))
                              ((mood #(under bare-infinitive))
                               (process ((ending root))))
                              ((mood infinitive)
                               (process ((ending infinitive)))
                               (alt infinitive
                                    (((mood #(under for-to-infinitive))
                                      (pattern
                                        (stop-header dots for start dots))
                                      (for ((cat prep) (lex "for"))))
                                     ((mood infinitive)))))))))))))
          (alt transitivity
               (:index process-type)
               (:demo "Is the process simple or composite?")
               (((process-type lexical)
                 (process ((subcat given)))
                 (oblique {^ process subcat}))
                ((process-type simple-process)
                 (alt simple-process
                      (:index process-type)
                      (((process-type material)
                        (participants
                          ((fset (agent affected created range))))
                        (alt material-simple-agentive
                             (:index (process agentive))
                             (((process ((agentive yes)))
                               (oblique
                                 ((fset (1 2)) (1 {^ ^ participants agent})))
                               (alt effective
                                    (:index (process effective))
                                    (((process ((effective yes)))
                                      (alt effect-type
                                           (:index (process effect-type))
                                           (((process
                                               ((effect-type dispositive)))
                                             (participants
                                               ((affected given)
                                                (fset (agent affected))))
                                             (oblique
                                               ((2
                                                 {^
                                                 ^
                                                 participants
                                                 affected}))))
                                            ((process ((effect-type creative)))
                                             (participants
                                               ((created given)
                                                (fset (agent created))))
                                             (oblique
                                               ((2
                                                 {^
                                                 ^
                                                 participants
                                                 created})))))))
                                     ((process ((effective no) (agentive yes)))
                                      (participants ((fset (agent range))))
                                      (alt range-transitive
                                           (:index (participants range))
                                           (((participants ((range given)))
                                             (oblique
                                               ((2 {^ ^ participants range}))))
                                            ((participants ((range none)))
                                             (oblique ((fset (1)))))))))))
                              ((process ((agentive no) (effective yes)))
                               (oblique ((fset (1))))
                               (alt af-type
                                    (:index (process effect-type))
                                    (((process ((effect-type dispositive)))
                                      (participants ((fset (affected))))
                                      (oblique
                                        ((1 {^ ^ participants affected}))))
                                     ((process ((effect-type creative)))
                                      (participants ((fset (created))))
                                      (oblique
                                        ((1
                                          {^
                                          ^
                                          participants
                                          created}))))))))))
                       ((process-type mental)
                        (participants ((fset (processor phenomenon))))
                        (oblique
                          ((fset (1 2))
                           (1 {^2 participants processor})
                           (2 {^2 participants phenomenon})))
                        (alt mental-transitive
                             (:index (process transitive))
                             (((process ((transitive yes)))
                               (participants ((phenomenon any))))
                              ((process ((transitive no)))
                               (participants ((phenomenon none)))))))
                       ((process-type verbal)
                        (participants
                          ((fset (sayer addressee verbalization))))
                        (oblique ((fset (1 2 3))))
                        (alt sayer-present
                             (((participants ((sayer none))))
                              ((participants ((sayer given)))
                               (oblique ((1 {^2 participants sayer}))))))
                        (alt verbalization-present
                             (((participants ((verbalization none)))
                               (oblique ((2 none))))
                              ((participants ((verbalization given)))
                               (oblique
                                 ((2 {^2 participants verbalization}))))))
                        (alt addressee-present
                             (((participants ((addressee none)))
                               (oblique ((3 none))))
                              ((participants ((addressee given)))
                               (oblique ((3 {^3 participants addressee})))))))
                       ((process-type relation)
                        (alt mode
                             (:index (process mode))
                             (((process ((mode attributive) (voice active)))
                               (oblique ((1 {^ ^ participants carrier}))))
                              ((process ((mode equative)))
                               (oblique ((1 {^ ^ participants identified}))))))
                        (process
                          ((change-mode ((alt (current maintain change))))))
                        (alt relational-simple
                             (:index process-type)
                             (((process-type ascriptive)
                               (alt ascriptive-mode
                                    (:index (process mode))
                                    (((process ((mode attributive)))
                                      (participants
                                        ((fset (carrier attribute))
                                         (attribute
                                           ((question-pronoun
                                              ((lex "how")))))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^2 participants attribute})))
                                      (alt verb-be-attributive
                                           (:demo "What verb for ascriptive attributive?")
                                           (((process
                                               ((lex "be")
                                                (subject-clause
                                                  ((alt (infinitive
                                                          present-participle))))
                                                (object-clause none))))
                                            ((process ((lex given)))))))
                                     ((process ((mode equative)))
                                      (participants
                                        ((identifier ((restrictive yes)))))
                                      (oblique
                                        ((fset (1 2))
                                         (2 {^ ^ participants identifier})
                                         (alt agree-in-number?
                                              (((2 ((number given))))
                                               ((2
                                                 ((number {^2 1 number}))))))))
                                      (alt verb-be-equative
                                           (:demo "What verb for ascriptive equative?")
                                           (((process
                                               ((lex "be")
                                                (copula yes)
                                                (subject-clause that)
                                                (object-clause
                                                  present-participle))))
                                            ((process ((lex given))))))))))
                              ((process-type locative)
                               (alt locative-mode
                                    (:index (process mode))
                                    (((process ((mode attributive)))
                                      (alt loc-arity
                                           (:index process-type)
                                           (((process-type
                                               #(under natural-phenom))
                                             (participants none)
                                             (dummy-constituent yes)
                                             (oblique none))
                                            ((process-type
                                               #(under existential))
                                             (participants
                                               ((fset (carrier located))
                                                (located {^ carrier})))
                                             (dummy-constituent yes)
                                             (oblique ((fset (1)))))
                                            ((process-type #(under temporal))
                                             (participants
                                               ((fset (carrier
                                                        attribute
                                                        located
                                                        time))
                                                (located {^ carrier})
                                                (time {^ attribute})))
                                             (alt (((process
                                                      ((circumstance-as
                                                         participant)))
                                                    (participants
                                                      ((time ((question-embedded
                                                                no)
                                                              (relative-embedded
                                                                no)
                                                              (question-pronoun
                                                                ((lex ((alt (given "when"))))))
                                                              (relative-marker
                                                                ((lex ((alt (given "when")))))))))))
                                                   ((process
                                                      ((circumstance-as
                                                         process))))))
                                             (oblique
                                               ((fset (1 4))
                                                (4 {^ ^ participants time}))))
                                            ((process-type locative)
                                             (participants
                                               ((fset (carrier
                                                        attribute
                                                        located
                                                        location))
                                                (located {^ carrier})
                                                (location {^ attribute})))
                                             (alt (((process
                                                      ((circumstance-as
                                                         participant)
                                                       (type #(under
                                                               accompaniment))))
                                                    (participants
                                                      ((location
                                                         ((question-embedded
                                                            yes)
                                                          (relative-embedded
                                                            yes)
                                                          (prep ((lex ((alt (given "with")))))))))))
                                                   ((process
                                                      ((circumstance-as
                                                         participant)
                                                       (type spatial)))
                                                    (participants
                                                      ((location
                                                         ((question-embedded
                                                            no)
                                                          (relative-embedded
                                                            no)
                                                          (question-pronoun
                                                            ((lex ((alt (given "where"))))))
                                                          (relative-marker
                                                            ((lex ((alt (given "where")))))))))))
                                                   ((process
                                                      ((circumstance-as
                                                         process))))))
                                             (oblique
                                               ((fset (1 4))
                                                (4
                                                 {^
                                                 ^
                                                 participants
                                                 location})))))))
                                     ((process ((mode equative)))
                                      (alt (((process-type #(under temporal))
                                             (participants
                                               ((fset (identifier
                                                        identified
                                                        located
                                                        location
                                                        time))
                                                (time {^ location}))))
                                            ((process-type locative)
                                             (participants
                                               ((fset (identifier
                                                        identified
                                                        located
                                                        location)))))))
                                      (participants
                                        ((located {^ identified})
                                         (location {^ identifier})))
                                      (oblique
                                        ((fset (1 2))
                                         (2 {^ ^ participants identifier}))))))
                               (process
                                 ((alt (((lex "be")
                                         (copula yes)
                                         (subject-clause none)
                                         (object-clause none))
                                        ((lex given)))))))
                              ((process-type possessive)
                               (alt possessive-mode
                                    (:index (process mode))
                                    (((process ((mode attributive)))
                                      (participants
                                        ((fset (carrier
                                                 attribute
                                                 possessor
                                                 possessed))
                                         (possessor {^ carrier})
                                         (possessor
                                           ((question-embedded no)
                                            (relative-embedded no)))
                                         (possessed {^ attribute})))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants possessed})))
                                      (alt verb-have-possessive
                                           (:demo "What verb for possessive?")
                                           (((process
                                               ((lex "have")
                                                (subject-clause infinitive)
                                                (object-clause none))))
                                            ((process ((lex given)))))))
                                     ((process ((mode equative)))
                                      (participants
                                        ((fset (identifier
                                                 identified
                                                 possessor
                                                 possessed))
                                         (possessor {^ identified})
                                         (possessed {^ identifier})))
                                      (oblique
                                        ((fset (1 2))
                                         (2 {^ ^ participants possessed})))
                                      (alt verb-own-possessive
                                           (:demo "What verb for possessive?")
                                           (((process
                                               ((lex "own")
                                                (subject-clause none)
                                                (object-clause none))))
                                            ((process
                                               ((lex given))))))))))))))))
                ((process-type composite)
                 (participants ((range none)))
                 (alt composite-process
                      (:index (process agentive))
                      (((process ((agentive yes)))
                        (participants ((agent ((function agent)))))
                        (oblique ((1 {^ ^ participants agent})))
                        (alt composite-effective
                             (:index (process effective))
                             (((process ((effective yes)))
                               (participants
                                 ((agent ((function third-party-agent)))))
                               (alt composite-agentive-effect-type
                                    (:index (process effect-type))
                                    (((process ((effect-type dispositive)))
                                      (oblique
                                        ((2 {^ ^ participants affected})))
                                      (alt ag-disp-relation-type
                                           (:index (process relation-type))
                                           (((process
                                               ((relation-type ascriptive)
                                                (mode attributive)))
                                             (participants
                                               ((attribute
                                                  ((question-pronoun
                                                     ((lex ((alt (given "what"))))))))
                                                (carrier ((function carrier)))
                                                (affected {^ carrier})
                                                (fset (agent affected
                                                             carrier
                                                             attribute))))
                                             (oblique
                                               ((fset (1 2 4))
                                                (4
                                                 {^
                                                 ^
                                                 participants
                                                 attribute})))
                                             (process
                                               ((alt (((lex "make"))
                                                      ((lex given)))))))
                                            ((process
                                               ((relation-type ascriptive)
                                                (mode equative)))
                                             (participants
                                               ((identifier
                                                  ((question-pronoun
                                                     ((lex ((alt (given "what"))))))))
                                                (identified
                                                  ((function identified)))
                                                (affected {^ identified})
                                                (fset (agent affected
                                                             identified
                                                             identifier))))
                                             (oblique
                                               ((fset (1 2 4))
                                                (4
                                                 {^
                                                 ^
                                                 participants
                                                 identifier})))
                                             (process
                                               ((alt (((lex "make"))
                                                      ((lex given)))))))
                                            ((process
                                               ((relation-type possessive)
                                                (mode attributive)))
                                             (participants
                                               ((fset (agent affected
                                                             carrier
                                                             attribute
                                                             possessor
                                                             possessed))
                                                (possessed any)
                                                (carrier ((function carrier)))
                                                (affected {^ carrier})
                                                (possessor {^ carrier})
                                                (possessor
                                                  ((question-embedded yes)
                                                   (relative-embedded yes)
                                                   (prep ((alt (((lex {^4
                                                                      process
                                                                      dative-prep})
                                                                 (lex given))
                                                                ((lex "to"))))))))
                                                (possessed {^ attribute})))
                                             (oblique
                                               ((fset (1 2 3))
                                                (3
                                                 {^
                                                 ^
                                                 participants
                                                 possessed})))
                                             (process
                                               ((alt (((lex "give"))
                                                      ((lex given)))))))
                                            ((process
                                               ((relation-type locative)
                                                (mode attributive)))
                                             (participants
                                               ((location
                                                  ((question-pronoun
                                                     ((lex ((alt (given "where"))))))
                                                   (question-embedded no)
                                                   (relative-embedded no)
                                                   (relative-marker
                                                     ((lex ((alt (given "where"))))))))
                                                (carrier ((function carrier)))
                                                (located {^ carrier})
                                                (location {^ attribute})
                                                (affected {^ carrier})
                                                (fset (agent affected
                                                             carrier
                                                             attribute
                                                             located
                                                             location))))
                                             (oblique
                                               ((fset (1 2 4))
                                                (4
                                                 {^
                                                 ^
                                                 participants
                                                 location})))
                                             (process
                                               ((alt (((lex "move"))
                                                      ((lex given)))))))))
                                      (participants
                                        ((affected any)
                                         (affected ((function affected))))))
                                     ((process ((effect-type creative)))
                                      (process
                                        ((alt (((lex "create")
                                                (object-clause none))
                                               ((lex given))))))
                                      (alt ag-cr-relation
                                           (:index (process relation-type))
                                           (((process
                                               ((relation-type ascriptive)
                                                (mode attributive)))
                                             (participants
                                               ((attribute
                                                  ((question-pronoun
                                                     ((lex ((alt (given "how"))))))))
                                                (fset (agent created
                                                             carrier
                                                             attribute)))))
                                            ((process
                                               ((relation-type locative)
                                                (mode attributive)))
                                             (participants
                                               ((location
                                                  ((question-pronoun
                                                     ((lex ((alt (given "where"))))))
                                                   (relative-marker
                                                     ((lex ((alt (given "where"))))))
                                                   (question-embedded no)
                                                   (relative-embedded no)))
                                                (located {^ carrier})
                                                (attribute {^ location})
                                                (fset (agent created
                                                             carrier
                                                             attribute
                                                             located
                                                             location)))))))
                                      (participants
                                        ((created any)
                                         (carrier {^ created})
                                         (created ((function created)))))
                                      (oblique
                                        ((fset (1 2 4))
                                         (2 {^ ^ participants created})
                                         (4 {^ ^ participants attribute})))))))
                              ((process ((effective no)))
                               (alt composite-agentive-relational
                                    (:index (process relation-type))
                                    (((process
                                        ((relation-type ascriptive)
                                         (mode attributive)))
                                      (participants
                                        ((carrier ((function carrier)))
                                         (carrier {^ agent})
                                         (attribute
                                           ((question-pronoun
                                              ((lex ((alt (given "what"))))))))
                                         (fset (agent carrier attribute))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants attribute})))
                                      (process
                                        ((alt (((lex "become")
                                                (subject-clause none)
                                                (object-clause none)
                                                (change-mode change))
                                               ((lex given)))))))
                                     ((process
                                        ((relation-type ascriptive)
                                         (voice active)
                                         (mode equative)))
                                      (participants
                                        ((identifier
                                           ((question-pronoun
                                              ((lex ((alt (given "what"))))))))
                                         (identified ((function identified)))
                                         (identified {^ agent})
                                         (fset (agent identified identifier))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants identifier})))
                                      (process
                                        ((alt (((lex "become")
                                                (subject-clause none)
                                                (object-clause none)
                                                (change-mode change))
                                               ((lex given)))))))
                                     ((process
                                        ((relation-type possessive)
                                         (mode attributive)))
                                      (participants
                                        ((possessed any)
                                         (carrier ((function carrier)))
                                         (carrier {^ agent})
                                         (attribute {^ possessed})
                                         (possessor {^ carrier})
                                         (fset (agent carrier
                                                      attribute
                                                      possessor
                                                      possessed))))
                                      (oblique
                                        ((fset (1 3))
                                         (3 {^ ^ participants possessed})))
                                      (process
                                        ((alt (((lex "get")) ((lex given)))))))
                                     ((process
                                        ((relation-type locative)
                                         (mode attributive)))
                                      (participants
                                        ((location
                                           ((question-embedded no)
                                            (relative-embedded no)
                                            (question-pronoun
                                              ((lex ((alt (given "where"))))))
                                            (relative-marker
                                              ((lex ((alt (given "where"))))))))
                                         (attribute {^ location})
                                         (carrier {^ located})
                                         (carrier {^ agent})
                                         (carrier ((function carrier)))
                                         (fset (agent carrier
                                                      attribute
                                                      located
                                                      location))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants location})))
                                      (process
                                        ((alt (((lex "go")
                                                (object-clause none))
                                               ((lex given)))))))))))))
                       ((process
                          ((agentive no)
                           (effective yes)
                           (mode attributive)))
                        (participants
                          ((agent none) (carrier ((function carrier)))))
                        (alt composite-non-agentive-effect-type
                             (:index (process effect-type))
                             (((process ((effect-type dispositive)))
                               (participants
                                 ((carrier {^ affected})
                                  (affected any)
                                  (affected ((function affected)))))
                               (oblique ((1 {^ ^ participants affected})))
                               (alt af-relation-type
                                    (:index (process relation-type))
                                    (((process ((relation-type ascriptive)))
                                      (participants
                                        ((attribute
                                           ((question-pronoun
                                              ((lex ((alt (given "how"))))))))
                                         (fset (affected carrier attribute))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants attribute})))
                                      (process
                                        ((alt (((lex "turn"))
                                               ((lex given)))))))
                                     ((process ((relation-type possessive)))
                                      (participants
                                        ((possessed any)
                                         (possessed {^ attribute})
                                         (possessor {^ carrier})
                                         (fset (affected
                                                 carrier
                                                 attribute
                                                 possessor
                                                 possessed))))
                                      (oblique
                                        ((fset (1 3))
                                         (3 {^ ^ participants possessed})))
                                      (process
                                        ((alt (((lex "get")) ((lex given)))))))
                                     ((process
                                        ((relation-type locative)
                                         (voice active)))
                                      (participants
                                        ((location
                                           ((alt location-q-pronouns
                                                 (:index question-embedded)
                                                 (((question-embedded no)
                                                   (question-pronoun
                                                     ((lex ((alt (given "where")))))))
                                                  ((question-embedded yes))))
                                            (alt location-r-pronouns
                                                 (:index relative-embedded)
                                                 (((relative-embedded no)
                                                   (relative-marker
                                                     ((lex ((alt (given "where")))))))
                                                  ((relative-embedded yes))))))
                                         (location {^ attribute})
                                         (located {^ carrier})
                                         (fset (affected
                                                 carrier
                                                 attribute
                                                 located
                                                 location))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants location})))
                                      (process
                                        ((alt (((lex "move")
                                                (subject-clause none))
                                               ((lex given))))))))))
                              ((process ((effect-type creative)))
                               (participants
                                 ((carrier {^ created})
                                  (created any)
                                  (created ((function created)))))
                               (oblique ((1 {^ ^ participants created})))
                               (alt cr-relation
                                    (:index (process relation-type))
                                    (((process ((relation-type ascriptive)))
                                      (participants
                                        ((attribute
                                           ((question-pronoun
                                              ((lex ((alt (given "how"))))))))
                                         (fset (created carrier attribute))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants attribute})))
                                      (process ((lex given))))
                                     ((process
                                        ((relation-type locative)
                                         (voice active)))
                                      (participants
                                        ((location
                                           ((alt location-q-pronouns
                                                 (:index question-embedded)
                                                 (((question-embedded no)
                                                   (question-pronoun
                                                     ((lex ((alt (given "where")))))))
                                                  ((question-embedded yes))))
                                            (alt location-r-pronouns
                                                 (:index relative-embedded)
                                                 (((relative-embedded no)
                                                   (relative-marker
                                                     ((lex ((alt (given "where")))))))
                                                  ((relative-embedded yes))))))
                                         (location {^ attribute})
                                         (located {^ carrier})
                                         (fset (created
                                                 carrier
                                                 attribute
                                                 located
                                                 location))))
                                      (oblique
                                        ((fset (1 4))
                                         (4 {^ ^ participants attribute})))
                                      (process ((lex given)))))))))))))
                ((process-type syntactic))))
          (alt voice
               (:index process-type)
               (((process-type #(under natural-phenom))
                 (process ((voice active)))
                 (cset ((- {^
                           synt-roles
                           object}
                           {^
                           synt-roles
                           subject}
                           {^
                           synt-roles
                           subj-comp}
                           {^
                           synt-roles
                           obj-comp}
                           {^
                           synt-roles
                           iobject}
                           {^
                           synt-roles
                           dative}
                           {^
                           synt-roles
                           by-obj})))
                 (synt-roles
                   ((fset (subject))
                    (subject
                      ((lex "it")
                       (clause-level
                         ((scoped {^4 scoped}) (embedded {^4 embedded})))
                       (synt-funct subject)
                       (number singular)
                       (cat personal-pronoun))))))
                ((process-type #(under existential))
                 (cset ((- {^
                           synt-roles
                           object}
                           {^
                           synt-roles
                           subject}
                           {^
                           synt-roles
                           obj-comp}
                           {^
                           synt-roles
                           iobject}
                           {^
                           synt-roles
                           dative}
                           {^
                           synt-roles
                           by-obj})))
                 (synt-roles
                   ((fset (subject subj-comp))
                    (subject
                      ((lex "there")
                       (clause-level
                         ((scoped {^4 scoped}) (embedded {^4 embedded})))
                       (synt-funct subject)
                       (number {^ ^ ^ oblique 1 number})
                       (cat demonstrative-pronoun)))
                    (subj-comp {^ ^ oblique 1})
                    (subj-comp
                      ((synt-funct subj-comp)
                       (clause-level
                         ((scoped {^4 scoped}) (embedded {^4 embedded}))))))))
                ((process-type #(under ascriptive))
                 (process ((mode equative)))
                 (alt equative-voice
                      (:index (process voice))
                      (((process ((voice active)))
                        (cset ((- {^
                                  synt-roles
                                  object}
                                  {^
                                  synt-roles
                                  obj-comp}
                                  {^
                                  synt-roles
                                  iobject}
                                  {^
                                  synt-roles
                                  dative}
                                  {^
                                  synt-roles
                                  by-obj})))
                        (synt-roles
                          ((fset (subject subj-comp))
                           (subject {^ ^ oblique 1})
                           (subj-comp {^ ^ oblique 2})
                           (subject
                             ((synt-funct subject)
                              (clause-level
                                ((scoped {^4 scoped})
                                 (embedded {^4 embedded})))))
                           (subj-comp
                             ((synt-funct subj-comp)
                              (clause-level
                                ((scoped {^4 scoped})
                                 (embedded {^4 embedded}))))))))
                       ((process ((voice passive)))
                        (alt equative-passive
                             (:index (process voice))
                             (((process ((copula no)))
                               (cset ((- {^
                                         synt-roles
                                         object}
                                         {^
                                         synt-roles
                                         subj-comp}
                                         {^
                                         synt-roles
                                         obj-comp}
                                         {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         dative})))
                               (alt clause-level-at-1
                                    (((oblique ((1 none))))
                                     ((oblique
                                        ((1 given)
                                         (1
                                          ((clause-level
                                             ((scoped {^4 scoped})
                                              (embedded {^4 embedded}))))))))))
                               (synt-roles
                                 ((fset (subject by-obj))
                                  (subject {^ ^ oblique 2})
                                  (subject
                                    ((synt-funct subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))
                                     (question-pronoun
                                       ((restrictive yes))))))))
                              ((process ((copula yes)))
                               (cset ((- {^
                                         synt-roles
                                         object}
                                         {^
                                         synt-roles
                                         obj-comp}
                                         {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         dative}
                                         {^
                                         synt-roles
                                         by-obj})))
                               (synt-roles
                                 ((fset (subject subj-comp))
                                  (subject {^ ^ oblique 2})
                                  (subj-comp {^ ^ oblique 1})
                                  (subject
                                    ((synt-funct subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))
                                     (question-pronoun ((restrictive yes)))))
                                  (subj-comp
                                    ((synt-funct subj-comp)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))
                                     (question-pronoun
                                       ((restrictive no))))))))))))))
                ((process-type #(under syntactic))
                 (alt w-object
                      (((synt-roles ((object given))))
                       ((synt-roles ((object none)))
                        (cset ((- {^ synt-roles object}))))))
                 (alt w-subj-comp
                      (((synt-roles ((subj-comp given))))
                       ((synt-roles ((subj-comp none)))
                        (cset ((- {^ synt-roles subj-comp}))))))
                 (alt w-obj-comp
                      (((synt-roles ((obj-comp given))))
                       ((synt-roles ((obj-comp none)))
                        (cset ((- {^ synt-roles obj-comp}))))))
                 (alt w-iobject
                      (((synt-roles ((iobject given))))
                       ((synt-roles ((iobject none)))
                        (cset ((- {^ synt-roles iobject}))))))
                 (alt w-by-obj
                      (((synt-roles ((by-obj given))))
                       ((synt-roles ((by-obj none)))
                        (cset ((- {^ synt-roles by-obj})))))))
                ((dummy-constituent none)
                 (alt voice-normal
                      (:index (oblique 2))
                      (((oblique none))
                       ((oblique ((2 any) (fset (1 2))))
                        (alt voice-12
                             (:index (process voice))
                             (((process ((voice active)))
                               (cset ((- {^
                                         synt-roles
                                         subj-comp}
                                         {^
                                         synt-roles
                                         obj-comp}
                                         {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         dative}
                                         {^
                                         synt-roles
                                         by-obj})))
                               (synt-roles
                                 ((fset (subject object))
                                  (subject {^ ^ oblique 1})
                                  (subject
                                    ((synt-funct subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (object
                                    ((synt-funct object)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (object {^ ^ oblique 2}))))
                              ((process ((voice passive) (copula no)))
                               (cset ((- {^
                                         synt-roles
                                         object}
                                         {^
                                         synt-roles
                                         subj-comp}
                                         {^
                                         synt-roles
                                         obj-comp}
                                         {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         dative})))
                               (alt clause-level-at-1
                                    (((oblique ((1 none))))
                                     ((oblique
                                        ((1 given)
                                         (1
                                          ((clause-level
                                             ((scoped {^4 scoped})
                                              (embedded {^4 embedded}))))))))))
                               (synt-roles
                                 ((fset (subject by-obj))
                                  (subject
                                    ((synt-funct subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (subject {^ ^ oblique 2})))))))
                       ((oblique ((2 any) (3 any) (fset (1 2 3))))
                        (alt voice-123
                             (:index dative-move)
                             (:bk-class dative-move)
                             (:wait {^ dative-move})
                             (((dative-move yes)
                               (alt voice221
                                    (:index (process voice))
                                    (((process ((voice active)))
                                      (cset ((- {^
                                                synt-roles
                                                subj-comp}
                                                {^
                                                synt-roles
                                                obj-comp}
                                                {^
                                                synt-roles
                                                dative}
                                                {^
                                                synt-roles
                                                by-obj})))
                                      (synt-roles
                                        ((fset (subject object iobject))
                                         (subject {^ ^ oblique 1})
                                         (subject
                                           ((synt-funct subject)
                                            (clause-level
                                              ((scoped {^4 scoped})
                                               (embedded {^4 embedded})))))
                                         (iobject {^ ^ oblique 2})
                                         (iobject
                                           ((synt-funct iobject)
                                            (clause-level
                                              ((scoped {^4 scoped})
                                               (embedded {^4 embedded})))))
                                         (object
                                           ((synt-funct object)
                                            (clause-level
                                              ((scoped {^4 scoped})
                                               (embedded {^4 embedded})))))
                                         (object {^ ^ oblique 3}))))
                                     ((process ((voice passive) (copula no)))
                                      (cset ((- {^
                                                synt-roles
                                                subj-comp}
                                                {^
                                                synt-roles
                                                obj-comp}
                                                {^
                                                synt-roles
                                                iobject}
                                                {^
                                                synt-roles
                                                dative})))
                                      (alt clause-level-at-1
                                           (((oblique ((1 none))))
                                            ((oblique
                                               ((1 given)
                                                (1
                                                 ((clause-level
                                                    ((scoped {^4 scoped})
                                                     (embedded
                                                       {^4
                                                       embedded}))))))))))
                                      (synt-roles
                                        ((fset (subject object by-obj))
                                         (subject {^ ^ oblique 2})
                                         (subject
                                           ((synt-funct subject)
                                            (clause-level
                                              ((scoped {^4 scoped})
                                               (embedded {^4 embedded})))))
                                         (object
                                           ((synt-funct object)
                                            (clause-level
                                              ((scoped {^4 scoped})
                                               (embedded {^4 embedded})))))
                                         (object {^ ^ oblique 3})))))))
                              ((dative-move no)
                               (synt-roles
                                 ((subject
                                    ((synt-funct subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (dative
                                    ((synt-funct dative)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))
                                     (question-embedded yes)
                                     (relative-embedded yes)))))
                               (alt voice222
                                    (:index (process voice))
                                    (((process ((voice active)))
                                      (cset ((- {^
                                                synt-roles
                                                subj-comp}
                                                {^
                                                synt-roles
                                                obj-comp}
                                                {^
                                                synt-roles
                                                iobject}
                                                {^
                                                synt-roles
                                                by-obj})))
                                      (synt-roles
                                        ((fset (subject object dative))
                                         (subject {^2 oblique 1})
                                         (dative
                                           ((np {^3 oblique 2})
                                            (np ((clause-level {^4})))))
                                         (object
                                           ((synt-funct object)
                                            (clause-level
                                              ((scoped {^4 scoped})
                                               (embedded {^4 embedded})))))
                                         (object {^2 oblique 3})))
                                      (oblique
                                        ((2
                                          ((cset ((- realization)))
                                           (realization
                                             {^3
                                             synt-roles
                                             dative}))))))
                                     ((process ((voice passive) (copula no)))
                                      (alt clause-level-at-1
                                           (((oblique ((1 none))))
                                            ((oblique
                                               ((1 given)
                                                (1
                                                 ((clause-level
                                                    ((scoped {^4 scoped})
                                                     (embedded
                                                       {^4
                                                       embedded}))))))))))
                                      (cset ((- {^
                                                synt-roles
                                                object}
                                                {^
                                                synt-roles
                                                subj-comp}
                                                {^
                                                synt-roles
                                                obj-comp}
                                                {^
                                                synt-roles
                                                iobject})))
                                      (synt-roles
                                        ((fset (subject dative by-obj))
                                         (subject {^ ^ oblique 3})
                                         (dative ((np {^ ^ ^ oblique 2})))))
                                      (oblique
                                        ((2
                                          ((cset ((- realization)))
                                           (realization
                                             {^3
                                             synt-roles
                                             dative}))))))))))))
                       ((oblique ((2 any) (4 any) (fset (1 2 4))))
                        (alt voice-124
                             (:index (process voice))
                             (((process ((voice active)))
                               (cset ((- {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         subj-comp}
                                         {^
                                         synt-roles
                                         dative}
                                         {^
                                         synt-roles
                                         by-obj})))
                               (synt-roles
                                 ((fset (subject object obj-comp))
                                  (subject
                                    ((synt-roles subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (object
                                    ((synt-roles object)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (obj-comp
                                    ((synt-roles obj-comp)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (subject {^ ^ oblique 1})
                                  (object {^ ^ oblique 2})
                                  (obj-comp {^ ^ oblique 4}))))
                              ((process ((voice passive) (copula no)))
                               (cset ((- {^
                                         synt-roles
                                         object}
                                         {^
                                         synt-roles
                                         obj-comp}
                                         {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         dative})))
                               (alt clause-level-at-1
                                    (((oblique ((1 none))))
                                     ((oblique
                                        ((1 given)
                                         (1
                                          ((clause-level
                                             ((scoped {^4 scoped})
                                              (embedded {^4 embedded}))))))))))
                               (synt-roles
                                 ((fset (subject by-obj subj-comp))
                                  (subject {^ ^ oblique 2})
                                  (subject
                                    ((synt-roles subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (subj-comp
                                    ((synt-roles subj-comp)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (subj-comp {^ ^ oblique 4})))))))
                       ((oblique ((2 none) (4 any) (fset (1 4))))
                        (process ((voice active)))
                        (cset ((- {^
                                  synt-roles
                                  object}
                                  {^
                                  synt-roles
                                  obj-comp}
                                  {^
                                  synt-roles
                                  iobject}
                                  {^
                                  synt-roles
                                  dative}
                                  {^
                                  synt-roles
                                  by-obj})))
                        (synt-roles
                          ((fset (subject subj-comp))
                           (subject {^ ^ oblique 1})
                           (subj-comp {^ ^ oblique 4})
                           (subject
                             ((synt-funct subject)
                              (clause-level
                                ((scoped {^4 scoped})
                                 (embedded {^4 embedded})))))
                           (subj-comp
                             ((synt-funct subj-comp)
                              (clause-level
                                ((scoped {^4 scoped})
                                 (embedded {^4 embedded}))))))))
                       ((oblique ((2 none) (fset (1))))
                        (cset ((- {^
                                  synt-roles
                                  object}
                                  {^
                                  synt-roles
                                  subj-comp}
                                  {^
                                  synt-roles
                                  obj-comp}
                                  {^
                                  synt-roles
                                  iobject}
                                  {^
                                  synt-roles
                                  dative}
                                  {^
                                  synt-roles
                                  by-obj})))
                        (synt-roles
                          ((fset (subject))
                           (subject {^ ^ oblique 1})
                           (subject
                             ((synt-funct subject)
                              (clause-level
                                ((scoped {^4 scoped})
                                 (embedded {^4 embedded}))))))))
                       ((oblique ((2 none) (3 any) (fset (1 3))))
                        (alt voice-13
                             (:index (process voice))
                             (((process ((voice active)))
                               (cset ((- {^
                                         synt-roles
                                         subj-comp}
                                         {^
                                         synt-roles
                                         obj-comp}
                                         {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         dative}
                                         {^
                                         synt-roles
                                         by-obj})))
                               (synt-roles
                                 ((fset (subject object))
                                  (subject {^ ^ oblique 1})
                                  (subject
                                    ((synt-funct subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded})))))
                                  (object {^ ^ oblique 3})
                                  (object
                                    ((synt-funct object)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded}))))))))
                              ((process ((voice passive) (copula no)))
                               (cset ((- {^
                                         synt-roles
                                         object}
                                         {^
                                         synt-roles
                                         subj-comp}
                                         {^
                                         synt-roles
                                         obj-comp}
                                         {^
                                         synt-roles
                                         iobject}
                                         {^
                                         synt-roles
                                         dative})))
                               (alt clause-level-at-1
                                    (((oblique ((1 none))))
                                     ((oblique
                                        ((1 given)
                                         (1
                                          ((clause-level
                                             ((scoped {^4 scoped})
                                              (embedded {^4 embedded}))))))))))
                               (synt-roles
                                 ((fset (subject by-obj))
                                  (subject {^ ^ oblique 3})
                                  (subject
                                    ((synt-funct subject)
                                     (clause-level
                                       ((scoped {^4 scoped})
                                        (embedded {^4 embedded}))))))))))))))))
          (alt old-circum
               (((circum none))
                ((circum given)
                 (alt from-loc
                      (:demo "Is there a from-loc role (old input formalism)?")
                      (((circum ((from-loc none))))
                       ((circum ((from-loc given)))
                        (pred-modif
                          ((origin ((cat pp) (np {^3 circum from-loc})))))
                        (cset ((- {^ circum from-loc}))))))
                 (alt to-loc
                      (:demo "Is there a to-loc role (old input formalism)?")
                      (((circum ((to-loc none))))
                       ((circum ((to-loc given)))
                        (pred-modif
                          ((destination ((cat pp) (np {^3 circum to-loc})))))
                        (cset ((- {^ circum to-loc}))))))
                 (alt on-loc
                      (:demo "Is there a on-loc role (old input formalism)?")
                      (((circum ((on-loc none))))
                       ((circum
                          ((on-loc given)
                           (location
                             ((cat pp) (prep ((lex "on"))) (np {^2 on-loc})))))
                        (cset ((- {^ circum on-loc}))))))
                 (alt in-loc
                      (:demo "Is there a in-loc role (old input formalism)?")
                      (((circum ((in-loc none))))
                       ((circum
                          ((in-loc given)
                           (location
                             ((cat pp) (prep ((lex "in"))) (np {^2 in-loc})))))
                        (cset ((- {^ circum in-loc}))))))
                 (alt at-loc
                      (:demo "Is there a at-loc role (old input formalism)?")
                      (((circum ((at-loc none))))
                       ((circum ((at-loc given)))
                        (alt (((circum
                                 ((at-loc
                                    ((cat #(under pp))
                                     (prep ((lex ((alt ("at" given))))))))
                                  (location {^ at-loc}))))
                              ((circum
                                 ((location
                                    ((cat pp)
                                     (prep ((lex "at")))
                                     (np {^2 at-loc})))))
                               (cset ((- {^ circum at-loc}))))))))))))
          (alt predicate-modifiers
               (:index pred-modif)
               (((pred-modif none))
                ((pred-modif given)
                 (pred-modif
                   ((fset (score manner
                                 means
                                 instrument
                                 comparison
                                 matter
                                 direction
                                 distance
                                 location
                                 path
                                 origin
                                 destination
                                 duration))))
                 (alt score
                      (:demo "Is there a score role?")
                      (((pred-modif ((score none))))
                       ((pred-modif ((score ((cat #(under score))))))
                        (end-adverbial-1 {^ pred-modif score}))))
                 (alt manner-pred-modif
                      (:demo "Is there a manner predicate-modifier?")
                      (((pred-modif ((manner none))))
                       ((pred-modif
                          ((manner given)
                           (manner
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun ((lex ((alt (given "how"))))))
                              (relative-marker ((lex ((alt (given none))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct pred-adjunct)
                              (alt cat-manner-pred-adjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "with")))))))
                                    ((cat adv))))))))
                        (alt map-manner-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif manner}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif manner}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif manner}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif manner}))
                              ((end-adverbial-1 {^ pred-modif manner})))))))
                 (alt means-pred-modif
                      (:demo "Is there a means predicate-modifier?")
                      (((pred-modif ((means none))))
                       ((pred-modif
                          ((means given)
                           (means ((question-prep ((lex ((alt (given none))))))
                                   (question-pronoun
                                     ((lex ((alt (given "how"))))))
                                   (relative-marker
                                     ((lex ((alt (given none))))))
                                   (question-embedded ((alt (given no))))
                                   (relative-embedded ((alt (given no))))
                                   (synt-funct pred-adjunct)
                                   (alt cat-means-pred-adjunct
                                        (:index cat)
                                        (((cat adv))
                                         ((cat pp)
                                          (np ((determiner none)))
                                          (prep ((lex ((alt (given "by")))))))))))))
                        (alt map-means-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif means}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif means}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif means}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif means}))
                              ((end-adverbial-1 {^ pred-modif means})))))))
                 (alt instrument-pred-modif
                      (:demo "Is there a instrument predicate-modifier?")
                      (((pred-modif ((instrument none))))
                       ((pred-modif
                          ((instrument given)
                           (instrument
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun ((lex ((alt (given "how"))))))
                              (relative-marker
                                ((lex ((alt (given "with which"))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct pred-adjunct)
                              (alt cat-instrument-pred-adjunct
                                   (((cat pp)
                                     (alt instrument-polarity
                                          (((instr-polarity +)
                                            (prep ((lex ((alt (given "with")))))))
                                           ((instr-polarity -)
                                            (prep ((lex ((alt (given "without"))))))))))))))))
                        (alt map-instrument-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif instrument}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif instrument}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif instrument}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif instrument}))
                              ((end-adverbial-1
                                 {^ pred-modif instrument})))))))
                 (alt comparison-pred-modif
                      (:demo "Is there a comparison predicate-modifier?")
                      (((pred-modif ((comparison none))))
                       ((pred-modif
                          ((comparison given)
                           (comparison
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun ((lex ((alt (given "how"))))))
                              (relative-marker ((lex ((alt (given none))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct pred-adjunct)
                              (alt cat-comparison-pred-adjunct
                                   (:index cat)
                                   (((cat clause)
                                     (mood ((alt (bound-adverbial
                                                   present-participle
                                                   past-participle
                                                   to-infinitive
                                                   verbless))))
                                     (binder
                                       ((lex ((alt (given "as if")))))))))))))
                        (alt map-comparison-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif comparison}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif comparison}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif comparison}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif comparison}))
                              ((end-adverbial-1
                                 {^ pred-modif comparison})))))))
                 (alt matter-pred-modif
                      (:demo "Is there a matter predicate-modifier?")
                      (((pred-modif ((matter none))))
                       ((pred-modif
                          ((matter given)
                           (matter
                             ((question-prep ((lex ((alt (given "about"))))))
                              (question-pronoun ((lex ((alt (given "what"))))))
                              (relative-marker
                                ((lex ((alt (given "about which"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct pred-adjunct)
                              (alt cat-matter-pred-adjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "about")))))))))))))
                        (alt map-matter-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif matter}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif matter}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif matter}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif matter}))
                              ((end-adverbial-1 {^ pred-modif matter})))))))
                 (alt direction-pred-modif
                      (:demo "Is there a direction predicate-modifier?")
                      (((pred-modif ((direction none))))
                       ((pred-modif
                          ((direction given)
                           (direction
                             ((question-prep ((lex ((alt (given "towards"))))))
                              (question-pronoun
                                ((lex ((alt (given "where"))))))
                              (relative-marker ((lex ((alt (given "which"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct pred-adjunct)
                              (alt cat-direction-pred-adjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "towards")))))))
                                    ((cat adv))
                                    ((cat common))))))))
                        (alt map-direction-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif direction}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif direction}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif direction}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif direction}))
                              ((end-adverbial-1 {^ pred-modif direction})))))))
                 (alt distance-pred-modif
                      (:demo "Is there a distance predicate-modifier?")
                      (((pred-modif ((distance none))))
                       ((pred-modif
                          ((distance given)
                           (distance
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun
                                ((lex ((alt (given "how far"))))))
                              (relative-marker ((lex ((alt (given none))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct pred-adjunct)
                              (alt cat-distance-pred-adjunct
                                   (((cat ((alt (measure common)))))))))))
                        (alt map-distance-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif distance}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif distance}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif distance}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif distance}))
                              ((end-adverbial-1 {^ pred-modif distance})))))))
                 (alt location-pred-modif
                      (:demo "Is there a location predicate-modifier?")
                      (((pred-modif ((location none))))
                       ((pred-modif
                          ((location given)
                           (location
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun
                                ((lex ((alt (given "where"))))))
                              (relative-marker ((lex ((alt (given "where"))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct pred-adjunct)
                              (alt cat-location-pred-adjunct
                                   (:index cat)
                                   (((cat pp)
                                     (alt (((prep ((lex given))))
                                           ((distinct
                                              ((car ((prep ((lex given)))))))))))
                                    ((cat adv))
                                    ((cat clause)
                                     (mood ((alt location-mood
                                                 (bound-adverbial verbless))))
                                     (binder
                                       ((lex ((alt (given "where")))))))))))))
                        (alt map-location-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif location}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif location}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif location}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif location}))
                              ((end-adverbial-1 {^ pred-modif location})))))))
                 (alt path-pred-modif
                      (:demo "Is there a path predicate-modifier?")
                      (((pred-modif ((path none))))
                       ((pred-modif
                          ((path given)
                           (path ((question-prep
                                    ((lex ((alt (given "towards"))))))
                                  (question-pronoun
                                    ((lex ((alt (given "where"))))))
                                  (relative-marker
                                    ((lex ((alt (given "which"))))))
                                  (question-embedded ((alt (given yes))))
                                  (relative-embedded ((alt (given yes))))
                                  (synt-funct pred-adjunct)
                                  (alt cat-path-pred-adjunct
                                       (((cat pp)
                                         (prep ((lex ((alt (given "via")))))))))))))
                        (alt map-path-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif path}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif path}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif path}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif path}))
                              ((end-adverbial-1 {^ pred-modif path})))))))
                 (alt origin-pred-modif
                      (:demo "Is there a origin predicate-modifier?")
                      (((pred-modif ((origin none))))
                       ((pred-modif
                          ((origin given)
                           (origin
                             ((question-prep ((lex ((alt (given "from"))))))
                              (question-pronoun
                                ((lex ((alt (given "where"))))))
                              (relative-marker ((lex ((alt (given "which"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct pred-adjunct)
                              (alt cat-origin-pred-adjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "from")))))))))))))
                        (alt map-origin-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif origin}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif origin}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif origin}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif origin}))
                              ((end-adverbial-1 {^ pred-modif origin})))))))
                 (alt destination-pred-modif
                      (:demo "Is there a destination predicate-modifier?")
                      (((pred-modif ((destination none))))
                       ((pred-modif
                          ((destination given)
                           (destination
                             ((question-prep ((lex ((alt (given "to"))))))
                              (question-pronoun
                                ((lex ((alt (given "where"))))))
                              (relative-marker ((lex ((alt (given "which"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct pred-adjunct)
                              (alt cat-destination-pred-adjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "to")))))))
                                    ((cat adv))
                                    ((cat clause)
                                     (mood bound-adverbial)
                                     (binder
                                       ((lex ((alt (given "where")))))))))))))
                        (alt map-destination-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif destination}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif destination}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif destination}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif destination}))
                              ((end-adverbial-1
                                 {^ pred-modif destination})))))))
                 (alt duration-pred-modif
                      (:demo "Is there a duration predicate-modifier?")
                      (((pred-modif ((duration none))))
                       ((pred-modif
                          ((duration given)
                           (duration
                             ((question-prep ((lex ((alt (given "for"))))))
                              (question-pronoun
                                ((lex ((alt (given "how long"))))))
                              (relative-marker
                                ((lex ((alt (given "during which"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct pred-adjunct)
                              (alt cat-duration-pred-adjunct
                                   (:index cat)
                                   (((cat common))
                                    ((cat measure))
                                    ((cat adv))))))))
                        (alt map-duration-pred-adjunct
                             (((end-adverbial-4 given)
                               (end-adverbial-5 {^ pred-modif duration}))
                              ((end-adverbial-3 given)
                               (end-adverbial-4 {^ pred-modif duration}))
                              ((end-adverbial-2 given)
                               (end-adverbial-3 {^ pred-modif duration}))
                              ((end-adverbial-1 given)
                               (end-adverbial-2 {^ pred-modif duration}))
                              ((end-adverbial-1
                                 {^ pred-modif duration}))))))))))
          (alt circumstantials
               (:index circum)
               (((circum none))
                ((circum given)
                 (circum
                   ((fset (location
                            distance
                            origin
                            time
                            duration
                            frequency
                            co-event
                            reason
                            result
                            purpose
                            behalf
                            condition
                            concessive-condition
                            concession
                            contrast
                            exception
                            inclusion
                            substitution
                            addition
                            accompaniment
                            opposition
                            manner
                            means
                            comparison
                            matter
                            standard
                            perspective
                            to-loc
                            from-loc
                            at-loc
                            on-loc
                            in-loc))))
                 (alt manner-circum
                      (:demo "Is there a manner circumstantial?")
                      (((circum ((manner none))))
                       ((circum
                          ((manner given)
                           (manner
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun ((lex ((alt (given "how"))))))
                              (relative-marker ((lex ((alt (given none))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct sent-adjunct)
                              (alt cat-manner-sent-adjunct
                                   (((cat adv))
                                    ((cat pp)
                                     (prep ((lex ((alt (given "with")))))))))))))
                        (alt map-manner-sent-adjunct
                             (((circum ((manner ((position given)))))
                               (alt circum-position-given
                                    (:index (circum manner position))
                                    (((circum
                                        ((manner
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum manner}))
                                            ((front-adverbial-1
                                               {^ circum manner})))))
                                     ((circum
                                        ((manner
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum manner}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum manner}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum manner}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum manner}))
                                            ((end-adverbial-1
                                               {^ circum manner})))))
                                     ((circum
                                        ((manner
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum manner})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum manner}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum manner})
                                      (opt ((circum
                                              ((manner
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum manner})
                                      (opt ((circum
                                              ((manner
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum manner})
                                      (opt ((circum
                                              ((manner
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((manner
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum manner}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum manner})
                                      (opt ((circum
                                              ((manner
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((manner
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum manner}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum manner})
                                      (opt ((circum
                                              ((manner
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((manner
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum manner}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum manner})
                                      (opt ((circum
                                              ((manner
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum manner})
                                      (opt ((circum
                                              ((manner
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt accompaniment-circum
                      (:demo "Is there a accompaniment circumstantial?")
                      (((circum ((accompaniment none))))
                       ((circum
                          ((accompaniment given)
                           (accompaniment
                             ((question-prep ((lex ((alt (given "with"))))))
                              (question-pronoun ((lex ((alt (given "who"))))))
                              (relative-marker ((lex ((alt (given "whom"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct sent-adjunct)
                              (alt cat-accompaniment-sent-adjunct
                                   (((cat pp)
                                     (alt accompaniment-polarity
                                          (((accomp-polarity +)
                                            (prep ((lex ((alt with
                                                              (given "with")))))))
                                           ((accomp-polarity -)
                                            (prep ((lex ((alt without
                                                              (given "without")))))))))
                                     (np ((case objective))))))))))
                        (alt map-accompaniment-sent-adjunct
                             (((circum ((accompaniment ((position given)))))
                               (alt circum-position-given
                                    (:index (circum accompaniment position))
                                    (((circum
                                        ((accompaniment
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum accompaniment}))
                                            ((front-adverbial-1
                                               {^ circum accompaniment})))))
                                     ((circum
                                        ((accompaniment
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum accompaniment}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum accompaniment}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum accompaniment}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum accompaniment}))
                                            ((end-adverbial-1
                                               {^ circum accompaniment})))))
                                     ((circum
                                        ((accompaniment
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum accompaniment})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum accompaniment}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2
                                        {^ circum accompaniment})
                                      (opt ((circum
                                              ((accompaniment
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5
                                        {^ circum accompaniment})
                                      (opt ((circum
                                              ((accompaniment
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1
                                        {^ circum accompaniment})
                                      (opt ((circum
                                              ((accompaniment
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((accompaniment
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4
                                        {^ circum accompaniment}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1
                                        {^ circum accompaniment})
                                      (opt ((circum
                                              ((accompaniment
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((accompaniment
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3
                                        {^ circum accompaniment}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1
                                        {^ circum accompaniment})
                                      (opt ((circum
                                              ((accompaniment
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((accompaniment
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2
                                        {^ circum accompaniment}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1
                                        {^ circum accompaniment})
                                      (opt ((circum
                                              ((accompaniment
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1
                                        {^ circum accompaniment})
                                      (opt ((circum
                                              ((accompaniment
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt opposition-circum
                      (:demo "Is there a opposition circumstantial?")
                      (((circum ((opposition none))))
                       ((circum
                          ((opposition given)
                           (opposition
                             ((question-prep ((lex ((alt (given "against"))))))
                              (question-pronoun ((lex ((alt (given "who"))))))
                              (relative-marker ((lex ((alt (given "whom"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct sent-adjunct)
                              (alt cat-opposition-sent-adjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "against")))))))))))))
                        (alt map-opposition-sent-adjunct
                             (((circum ((opposition ((position given)))))
                               (alt circum-position-given
                                    (:index (circum opposition position))
                                    (((circum
                                        ((opposition
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum opposition}))
                                            ((front-adverbial-1
                                               {^ circum opposition})))))
                                     ((circum
                                        ((opposition
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum opposition}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum opposition}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum opposition}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum opposition}))
                                            ((end-adverbial-1
                                               {^ circum opposition})))))
                                     ((circum
                                        ((opposition
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum opposition})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum opposition}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum opposition})
                                      (opt ((circum
                                              ((opposition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum opposition})
                                      (opt ((circum
                                              ((opposition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum opposition})
                                      (opt ((circum
                                              ((opposition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((opposition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum opposition}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum opposition})
                                      (opt ((circum
                                              ((opposition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((opposition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum opposition}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum opposition})
                                      (opt ((circum
                                              ((opposition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((opposition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum opposition}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum opposition})
                                      (opt ((circum
                                              ((opposition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum opposition})
                                      (opt ((circum
                                              ((opposition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt matter-circum
                      (:demo "Is there a matter circumstantial?")
                      (((circum ((matter none))))
                       ((circum
                          ((matter given)
                           (matter
                             ((synt-funct disjunct)
                              (alt cat-matter-disjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "concerning")))))))))))))
                        (alt map-matter-disjunct
                             (((circum ((matter ((position given)))))
                               (alt circum-position-given
                                    (:index (circum matter position))
                                    (((circum
                                        ((matter
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum matter}))
                                            ((front-adverbial-1
                                               {^ circum matter})))))
                                     ((circum
                                        ((matter
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum matter}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum matter}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum matter}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum matter}))
                                            ((end-adverbial-1
                                               {^ circum matter})))))
                                     ((circum
                                        ((matter
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum matter})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum matter}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum matter})
                                      (opt ((circum
                                              ((matter
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum matter})
                                      (opt ((circum
                                              ((matter
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum matter})
                                      (opt ((circum
                                              ((matter
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((matter
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum matter}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum matter})
                                      (opt ((circum
                                              ((matter
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((matter
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum matter}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum matter})
                                      (opt ((circum
                                              ((matter
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((matter
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum matter}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum matter})
                                      (opt ((circum
                                              ((matter
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum matter})
                                      (opt ((circum
                                              ((matter
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt standard-circum
                      (:demo "Is there a standard circumstantial?")
                      (((circum ((standard none))))
                       ((circum
                          ((standard given)
                           (standard
                             ((synt-funct disjunct)
                              (alt cat-standard-disjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "for")))))))))))))
                        (alt map-standard-disjunct
                             (((circum ((standard ((position given)))))
                               (alt circum-position-given
                                    (:index (circum standard position))
                                    (((circum
                                        ((standard
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum standard}))
                                            ((front-adverbial-1
                                               {^ circum standard})))))
                                     ((circum
                                        ((standard
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum standard}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum standard}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum standard}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum standard}))
                                            ((end-adverbial-1
                                               {^ circum standard})))))
                                     ((circum
                                        ((standard
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum standard})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum standard}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum standard})
                                      (opt ((circum
                                              ((standard
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum standard})
                                      (opt ((circum
                                              ((standard
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum standard})
                                      (opt ((circum
                                              ((standard
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((standard
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum standard}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum standard})
                                      (opt ((circum
                                              ((standard
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((standard
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum standard}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum standard})
                                      (opt ((circum
                                              ((standard
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((standard
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum standard}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum standard})
                                      (opt ((circum
                                              ((standard
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum standard})
                                      (opt ((circum
                                              ((standard
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt perspective-circum
                      (:demo "Is there a perspective circumstantial?")
                      (((circum ((perspective none))))
                       ((circum
                          ((perspective given)
                           (perspective
                             ((synt-funct disjunct)
                              (alt cat-perspective-disjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "as")))))))))))))
                        (alt map-perspective-disjunct
                             (((circum ((perspective ((position given)))))
                               (alt circum-position-given
                                    (:index (circum perspective position))
                                    (((circum
                                        ((perspective
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum perspective}))
                                            ((front-adverbial-1
                                               {^ circum perspective})))))
                                     ((circum
                                        ((perspective
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum perspective}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum perspective}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum perspective}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum perspective}))
                                            ((end-adverbial-1
                                               {^ circum perspective})))))
                                     ((circum
                                        ((perspective
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum perspective})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum perspective}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2
                                        {^ circum perspective})
                                      (opt ((circum
                                              ((perspective
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum perspective})
                                      (opt ((circum
                                              ((perspective
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1
                                        {^ circum perspective})
                                      (opt ((circum
                                              ((perspective
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((perspective
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum perspective}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1
                                        {^ circum perspective})
                                      (opt ((circum
                                              ((perspective
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((perspective
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum perspective}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1
                                        {^ circum perspective})
                                      (opt ((circum
                                              ((perspective
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((perspective
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum perspective}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1
                                        {^ circum perspective})
                                      (opt ((circum
                                              ((perspective
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum perspective})
                                      (opt ((circum
                                              ((perspective
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt behalf-circum
                      (:demo "Is there a behalf circumstantial?")
                      (((circum ((behalf none))))
                       ((circum
                          ((behalf given)
                           (behalf
                             ((question-prep ((lex ((alt (given "for"))))))
                              (question-pronoun ((lex ((alt (given "who"))))))
                              (relative-marker ((lex ((alt (given "whom"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct sent-adjunct)
                              (alt cat-behalf-sent-adjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "for")))))))))))))
                        (alt map-behalf-sent-adjunct
                             (((circum ((behalf ((position given)))))
                               (alt circum-position-given
                                    (:index (circum behalf position))
                                    (((circum
                                        ((behalf
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum behalf}))
                                            ((front-adverbial-1
                                               {^ circum behalf})))))
                                     ((circum
                                        ((behalf
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum behalf}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum behalf}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum behalf}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum behalf}))
                                            ((end-adverbial-1
                                               {^ circum behalf})))))
                                     ((circum
                                        ((behalf
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum behalf})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum behalf}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum behalf})
                                      (opt ((circum
                                              ((behalf
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum behalf})
                                      (opt ((circum
                                              ((behalf
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum behalf})
                                      (opt ((circum
                                              ((behalf
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((behalf
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum behalf}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum behalf})
                                      (opt ((circum
                                              ((behalf
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((behalf
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum behalf}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum behalf})
                                      (opt ((circum
                                              ((behalf
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((behalf
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum behalf}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum behalf})
                                      (opt ((circum
                                              ((behalf
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum behalf})
                                      (opt ((circum
                                              ((behalf
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt distance-circum
                      (:demo "Is there a distance circumstantial?")
                      (((circum ((distance none))))
                       ((circum
                          ((distance given)
                           (distance
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun
                                ((lex ((alt (given "how far"))))))
                              (relative-marker ((lex ((alt (given none))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct sent-adjunct)
                              (alt cat-distance-sent-adjunct
                                   (((cat pp)
                                     (prep ((lex ((alt (given "for"))))))
                                     (np ((cat ((alt (common
                                                       measure)))))))))))))
                        (alt map-distance-sent-adjunct
                             (((circum ((distance ((position given)))))
                               (alt circum-position-given
                                    (:index (circum distance position))
                                    (((circum
                                        ((distance
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum distance}))
                                            ((front-adverbial-1
                                               {^ circum distance})))))
                                     ((circum
                                        ((distance
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum distance}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum distance}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum distance}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum distance}))
                                            ((end-adverbial-1
                                               {^ circum distance})))))
                                     ((circum
                                        ((distance
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum distance})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum distance}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum distance})
                                      (opt ((circum
                                              ((distance
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum distance})
                                      (opt ((circum
                                              ((distance
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum distance})
                                      (opt ((circum
                                              ((distance
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((distance
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum distance}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum distance})
                                      (opt ((circum
                                              ((distance
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((distance
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum distance}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum distance})
                                      (opt ((circum
                                              ((distance
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((distance
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum distance}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum distance})
                                      (opt ((circum
                                              ((distance
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum distance})
                                      (opt ((circum
                                              ((distance
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt location-circum
                      (:demo "Is there a location circumstantial?")
                      (((circum ((location none))))
                       ((circum
                          ((location given)
                           (location
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun
                                ((lex ((alt (given "where"))))))
                              (relative-marker ((lex ((alt (given "where"))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct sent-adjunct)
                              (alt cat-location-sent-adjunct
                                   (:index cat)
                                   (((cat pp)
                                     (alt (((prep ((lex given))))
                                           ((distinct
                                              ((car ((prep ((lex given)))))))))))
                                    ((cat adv))
                                    ((cat address))))))))
                        (alt map-location-sent-adjunct
                             (((circum ((location ((position given)))))
                               (alt circum-position-given
                                    (:index (circum location position))
                                    (((circum
                                        ((location
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum location}))
                                            ((front-adverbial-1
                                               {^ circum location})))))
                                     ((circum
                                        ((location
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum location}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum location}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum location}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum location}))
                                            ((end-adverbial-1
                                               {^ circum location})))))
                                     ((circum
                                        ((location
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum location})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum location}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum location})
                                      (opt ((circum
                                              ((location
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum location})
                                      (opt ((circum
                                              ((location
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum location})
                                      (opt ((circum
                                              ((location
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((location
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum location}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum location})
                                      (opt ((circum
                                              ((location
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((location
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum location}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum location})
                                      (opt ((circum
                                              ((location
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((location
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum location}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum location})
                                      (opt ((circum
                                              ((location
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum location})
                                      (opt ((circum
                                              ((location
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt duration-circum
                      (:demo "Is there a duration circumstantial?")
                      (((circum ((duration none))))
                       ((circum
                          ((duration given)
                           (duration
                             ((question-prep ((lex ((alt (given "for"))))))
                              (question-pronoun
                                ((lex ((alt (given "how long"))))))
                              (relative-marker
                                ((lex ((alt (given "during which"))))))
                              (question-embedded ((alt (given yes))))
                              (relative-embedded ((alt (given yes))))
                              (synt-funct sent-adjunct)
                              (alt cat-duration-sent-adjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "for"))))))
                                     (np ((cat ((alt (common measure)))))))
                                    ((cat clause)
                                     (mood ((alt duration-mood
                                                 (bound-adverbial
                                                   present-participle
                                                   past-participle
                                                   verbless))))
                                     (binder ((lex given))))))))))
                        (alt map-duration-sent-adjunct
                             (((circum ((duration ((position given)))))
                               (alt circum-position-given
                                    (:index (circum duration position))
                                    (((circum
                                        ((duration
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum duration}))
                                            ((front-adverbial-1
                                               {^ circum duration})))))
                                     ((circum
                                        ((duration
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum duration}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum duration}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum duration}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum duration}))
                                            ((end-adverbial-1
                                               {^ circum duration})))))
                                     ((circum
                                        ((duration
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum duration})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum duration}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum duration})
                                      (opt ((circum
                                              ((duration
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum duration})
                                      (opt ((circum
                                              ((duration
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum duration})
                                      (opt ((circum
                                              ((duration
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((duration
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum duration}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum duration})
                                      (opt ((circum
                                              ((duration
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((duration
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum duration}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum duration})
                                      (opt ((circum
                                              ((duration
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((duration
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum duration}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum duration})
                                      (opt ((circum
                                              ((duration
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum duration})
                                      (opt ((circum
                                              ((duration
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt frequency-circum
                      (:demo "Is there a frequency circumstantial?")
                      (((circum ((frequency none))))
                       ((circum
                          ((frequency given)
                           (frequency
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun
                                ((lex ((alt (given "how often"))))))
                              (relative-marker
                                ((lex ((alt (given "at which"))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct sent-adjunct)
                              (alt cat-frequency-sent-adjunct
                                   (:index cat)
                                   (((cat pp) (prep ((lex given))))
                                    ((cat np))
                                    ((cat adv))))))))
                        (alt map-frequency-sent-adjunct
                             (((circum ((frequency ((position given)))))
                               (alt circum-position-given
                                    (:index (circum frequency position))
                                    (((circum
                                        ((frequency
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum frequency}))
                                            ((front-adverbial-1
                                               {^ circum frequency})))))
                                     ((circum
                                        ((frequency
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum frequency}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum frequency}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum frequency}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum frequency}))
                                            ((end-adverbial-1
                                               {^ circum frequency})))))
                                     ((circum
                                        ((frequency
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum frequency})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum frequency}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum frequency})
                                      (opt ((circum
                                              ((frequency
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum frequency})
                                      (opt ((circum
                                              ((frequency
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum frequency})
                                      (opt ((circum
                                              ((frequency
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((frequency
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum frequency}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum frequency})
                                      (opt ((circum
                                              ((frequency
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((frequency
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum frequency}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum frequency})
                                      (opt ((circum
                                              ((frequency
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((frequency
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum frequency}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum frequency})
                                      (opt ((circum
                                              ((frequency
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum frequency})
                                      (opt ((circum
                                              ((frequency
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt time-circum
                      (:demo "Is there a time circumstantial?")
                      (((circum ((time none))))
                       ((circum
                          ((time given)
                           (time ((question-prep ((lex ((alt (given none))))))
                                  (question-pronoun
                                    ((lex ((alt (given "when"))))))
                                  (relative-marker
                                    ((lex ((alt (given "when"))))))
                                  (question-embedded ((alt (given no))))
                                  (relative-embedded ((alt (given no))))
                                  (synt-funct sent-adjunct)
                                  (alt cat-time-sent-adjunct
                                       (:index cat)
                                       (((cat pp) (prep ((lex given))))
                                        ((cat np))
                                        ((cat adv))
                                        ((cat date))
                                        ((cat clause)
                                         (mood ((alt time-mood
                                                     (bound-adverbial
                                                       present-participle
                                                       past-participle
                                                       verbless))))
                                         (binder
                                           ((lex ((alt (given "when")))))))
                                        ((cat list))))))))
                        (alt map-time-sent-adjunct
                             (((circum ((time ((position given)))))
                               (alt circum-position-given
                                    (:index (circum time position))
                                    (((circum
                                        ((time ((position front)
                                                (opt ((punctuation
                                                        ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum time}))
                                            ((front-adverbial-1
                                               {^ circum time})))))
                                     ((circum
                                        ((time ((position end)
                                                (opt ((synt-funct
                                                        #(under disjunct))
                                                      (punctuation
                                                        ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5 {^ circum time}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4 {^ circum time}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3 {^ circum time}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2 {^ circum time}))
                                            ((end-adverbial-1
                                               {^ circum time})))))
                                     ((circum
                                        ((time ((position header)
                                                (cat ((alt header-cat
                                                           (address
                                                             date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum time})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1 {^ ^ circum time}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum time})
                                      (opt ((circum
                                              ((time ((punctuation
                                                        ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum time})
                                      (opt ((circum
                                              ((time ((synt-funct
                                                        #(under disjunct))
                                                      (punctuation
                                                        ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum time})
                                      (opt ((circum
                                              ((time ((punctuation
                                                        ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((time ((synt-funct
                                                        #(under disjunct))
                                                      (punctuation
                                                        ((before ",")))))))))
                                      (end-adverbial-4 {^ circum time}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum time})
                                      (opt ((circum
                                              ((time ((punctuation
                                                        ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((time ((synt-funct
                                                        #(under disjunct))
                                                      (punctuation
                                                        ((before ",")))))))))
                                      (end-adverbial-3 {^ circum time}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum time})
                                      (opt ((circum
                                              ((time ((punctuation
                                                        ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((time ((synt-funct
                                                        #(under disjunct))
                                                      (punctuation
                                                        ((before ",")))))))))
                                      (end-adverbial-2 {^ circum time}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum time})
                                      (opt ((circum
                                              ((time ((punctuation
                                                        ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum time})
                                      (opt ((circum
                                              ((time ((synt-funct
                                                        #(under disjunct))
                                                      (punctuation
                                                        ((before
                                                           ","))))))))))))))))))
                 (alt means-circum
                      (:demo "Is there a means circumstantial?")
                      (((circum ((means none))))
                       ((circum
                          ((means given)
                           (means ((question-prep ((lex ((alt (given none))))))
                                   (question-pronoun
                                     ((lex ((alt (given "how"))))))
                                   (relative-marker
                                     ((lex ((alt (given none))))))
                                   (question-embedded ((alt (given no))))
                                   (relative-embedded ((alt (given no))))
                                   (synt-funct sent-adjunct)
                                   (alt cat-means-sent-adjunct
                                        (((cat clause)
                                          (mood ((alt means-mood
                                                      (present-participle
                                                        past-participle))))
                                          (binder
                                            ((lex ((alt (given "by")))))))
                                         ((cat pp)
                                          (np ((determiner none)))
                                          (prep ((lex ((alt (given "by")))))))))))))
                        (alt map-means-sent-adjunct
                             (((circum ((means ((position given)))))
                               (alt circum-position-given
                                    (:index (circum means position))
                                    (((circum
                                        ((means ((position front)
                                                 (opt ((punctuation
                                                         ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum means}))
                                            ((front-adverbial-1
                                               {^ circum means})))))
                                     ((circum
                                        ((means ((position end)
                                                 (opt ((synt-funct
                                                         #(under disjunct))
                                                       (punctuation
                                                         ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum means}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum means}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum means}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum means}))
                                            ((end-adverbial-1
                                               {^ circum means})))))
                                     ((circum
                                        ((means ((position header)
                                                 (cat ((alt header-cat
                                                            (address
                                                              date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum means})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1 {^ ^ circum means}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum means})
                                      (opt ((circum
                                              ((means ((punctuation
                                                         ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum means})
                                      (opt ((circum
                                              ((means ((synt-funct
                                                         #(under disjunct))
                                                       (punctuation
                                                         ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum means})
                                      (opt ((circum
                                              ((means ((punctuation
                                                         ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((means ((synt-funct
                                                         #(under disjunct))
                                                       (punctuation
                                                         ((before ",")))))))))
                                      (end-adverbial-4 {^ circum means}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum means})
                                      (opt ((circum
                                              ((means ((punctuation
                                                         ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((means ((synt-funct
                                                         #(under disjunct))
                                                       (punctuation
                                                         ((before ",")))))))))
                                      (end-adverbial-3 {^ circum means}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum means})
                                      (opt ((circum
                                              ((means ((punctuation
                                                         ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((means ((synt-funct
                                                         #(under disjunct))
                                                       (punctuation
                                                         ((before ",")))))))))
                                      (end-adverbial-2 {^ circum means}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum means})
                                      (opt ((circum
                                              ((means ((punctuation
                                                         ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum means})
                                      (opt ((circum
                                              ((means ((synt-funct
                                                         #(under disjunct))
                                                       (punctuation
                                                         ((before
                                                            ","))))))))))))))))))
                 (alt reason-circum
                      (:demo "Is there a reason adverbial?")
                      (((circum ((reason none))))
                       ((circum ((reason given)))
                        (alt since-because
                             (((circum
                                 ((reason
                                    ((question-prep
                                       ((lex ((alt (given none))))))
                                     (question-pronoun
                                       ((lex ((alt (given "why"))))))
                                     (relative-marker
                                       ((lex ((alt (given "why"))))))
                                     (question-embedded ((alt (given no))))
                                     (relative-embedded ((alt (given no))))))
                                  (reason
                                    ((alt because-cat
                                          (((cat clause)
                                            (mood bound-adverbial)
                                            (binder
                                              ((lex ((alt (given "because")))))))
                                           ((cat pp)
                                            (prep ((lex ((alt (given "because of")))))))))))))
                               (alt map-reason-sent-adjunct
                                    (((circum ((reason ((position given)))))
                                      (alt circum-position-given
                                           (:index (circum reason position))
                                           (((circum
                                               ((reason
                                                  ((position front)
                                                   (opt ((punctuation
                                                           ((after ",")))))))))
                                             (alt front-circum
                                                  (((front-adverbial-1 given)
                                                    (front-adverbial-2
                                                      {^ circum reason}))
                                                   ((front-adverbial-1
                                                      {^ circum reason})))))
                                            ((circum
                                               ((reason
                                                  ((position end)
                                                   (opt ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (alt end-circum
                                                  (((end-adverbial-4 given)
                                                    (end-adverbial-5
                                                      {^ circum reason}))
                                                   ((end-adverbial-3 given)
                                                    (end-adverbial-4
                                                      {^ circum reason}))
                                                   ((end-adverbial-2 given)
                                                    (end-adverbial-3
                                                      {^ circum reason}))
                                                   ((end-adverbial-1 given)
                                                    (end-adverbial-2
                                                      {^ circum reason}))
                                                   ((end-adverbial-1
                                                      {^ circum reason})))))
                                            ((circum
                                               ((reason
                                                  ((position header)
                                                   (cat ((alt header-cat
                                                              (address
                                                                date))))))))
                                             (alt header-circum
                                                  (((headers ((1 given)))
                                                    (headers
                                                      ((2 {^ ^ circum reason})
                                                       (2
                                                        ((punctuation
                                                           ((before ","))))))))
                                                   ((headers
                                                      ((1
                                                        {^ ^ circum reason}))))))))))
                                     ((alt circum-position-unspecified
                                           (((end-adverbial-5 given)
                                             (front-adverbial-2
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1 given)
                                             (end-adverbial-5
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-4
                                               {^ circum reason}))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-3
                                               {^ circum reason}))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-2
                                               {^ circum reason}))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ","))))))))))))))))
                              ((circum
                                 ((reason
                                    ((cat clause)
                                     (mood bound-adverbial)
                                     (binder
                                       ((cat #(under conj))
                                        (lex #(under since))))))))
                               (alt map-reason-disjunct
                                    (((circum ((reason ((position given)))))
                                      (alt circum-position-given
                                           (:index (circum reason position))
                                           (((circum
                                               ((reason
                                                  ((position front)
                                                   (opt ((punctuation
                                                           ((after ",")))))))))
                                             (alt front-circum
                                                  (((front-adverbial-1 given)
                                                    (front-adverbial-2
                                                      {^ circum reason}))
                                                   ((front-adverbial-1
                                                      {^ circum reason})))))
                                            ((circum
                                               ((reason
                                                  ((position end)
                                                   (opt ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (alt end-circum
                                                  (((end-adverbial-4 given)
                                                    (end-adverbial-5
                                                      {^ circum reason}))
                                                   ((end-adverbial-3 given)
                                                    (end-adverbial-4
                                                      {^ circum reason}))
                                                   ((end-adverbial-2 given)
                                                    (end-adverbial-3
                                                      {^ circum reason}))
                                                   ((end-adverbial-1 given)
                                                    (end-adverbial-2
                                                      {^ circum reason}))
                                                   ((end-adverbial-1
                                                      {^ circum reason})))))
                                            ((circum
                                               ((reason
                                                  ((position header)
                                                   (cat ((alt header-cat
                                                              (address
                                                                date))))))))
                                             (alt header-circum
                                                  (((headers ((1 given)))
                                                    (headers
                                                      ((2 {^ ^ circum reason})
                                                       (2
                                                        ((punctuation
                                                           ((before ","))))))))
                                                   ((headers
                                                      ((1
                                                        {^ ^ circum reason}))))))))))
                                     ((alt circum-position-unspecified
                                           (((end-adverbial-5 given)
                                             (front-adverbial-2
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1 given)
                                             (end-adverbial-5
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-4
                                               {^ circum reason}))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-3
                                               {^ circum reason}))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-2
                                               {^ circum reason}))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1
                                               {^ circum reason})
                                             (opt ((circum
                                                     ((reason
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))))))))))))))
                 (alt purpose-circum
                      (:demo "Is there a purpose circumstantial?")
                      (((circum ((purpose none))))
                       ((circum
                          ((purpose given)
                           (purpose
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun ((lex ((alt (given "why"))))))
                              (relative-marker ((lex ((alt (given none))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct sent-adjunct)
                              (alt cat-purpose-sent-adjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "for")))))))
                                    ((cat clause)
                                     (mood bound-adverbial)
                                     (binder ((lex ((alt (given "so")))))))
                                    ((cat clause)
                                     (mood ((alt (to-infinitive
                                                   for-to-infinitive))))
                                     (binder
                                       ((lex ((alt (given "in order"
                                                          none)))))))))))))
                        (alt map-purpose-sent-adjunct
                             (((circum ((purpose ((position given)))))
                               (alt circum-position-given
                                    (:index (circum purpose position))
                                    (((circum
                                        ((purpose
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum purpose}))
                                            ((front-adverbial-1
                                               {^ circum purpose})))))
                                     ((circum
                                        ((purpose
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum purpose}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum purpose}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum purpose}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum purpose}))
                                            ((end-adverbial-1
                                               {^ circum purpose})))))
                                     ((circum
                                        ((purpose
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum purpose})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum purpose}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum purpose})
                                      (opt ((circum
                                              ((purpose
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum purpose})
                                      (opt ((circum
                                              ((purpose
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum purpose})
                                      (opt ((circum
                                              ((purpose
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((purpose
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum purpose}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum purpose})
                                      (opt ((circum
                                              ((purpose
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((purpose
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum purpose}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum purpose})
                                      (opt ((circum
                                              ((purpose
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((purpose
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum purpose}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum purpose})
                                      (opt ((circum
                                              ((purpose
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum purpose})
                                      (opt ((circum
                                              ((purpose
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt addition-circum
                      (:demo "Is there a addition adverbial?")
                      (((circum ((addition none))))
                       ((circum ((addition given)))
                        (alt addition-cat
                             (((circum
                                 ((addition
                                    ((cat clause)
                                     (mood present-participle)
                                     (binder
                                       ((lex ((alt (given "in addition to"))))))
                                     (question-prep
                                       ((lex ((alt (given "in addition to"))))))
                                     (question-pronoun
                                       ((lex ((alt (given "what"))))))
                                     (relative-marker
                                       ((lex ((alt (given "which"))))))
                                     (question-embedded ((alt (given yes))))
                                     (relative-embedded
                                       ((alt (given yes))))))))
                               (alt map-addition-sent-adjunct
                                    (((circum ((addition ((position given)))))
                                      (alt circum-position-given
                                           (:index (circum addition position))
                                           (((circum
                                               ((addition
                                                  ((position front)
                                                   (opt ((punctuation
                                                           ((after ",")))))))))
                                             (alt front-circum
                                                  (((front-adverbial-1 given)
                                                    (front-adverbial-2
                                                      {^ circum addition}))
                                                   ((front-adverbial-1
                                                      {^ circum addition})))))
                                            ((circum
                                               ((addition
                                                  ((position end)
                                                   (opt ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (alt end-circum
                                                  (((end-adverbial-4 given)
                                                    (end-adverbial-5
                                                      {^ circum addition}))
                                                   ((end-adverbial-3 given)
                                                    (end-adverbial-4
                                                      {^ circum addition}))
                                                   ((end-adverbial-2 given)
                                                    (end-adverbial-3
                                                      {^ circum addition}))
                                                   ((end-adverbial-1 given)
                                                    (end-adverbial-2
                                                      {^ circum addition}))
                                                   ((end-adverbial-1
                                                      {^ circum addition})))))
                                            ((circum
                                               ((addition
                                                  ((position header)
                                                   (cat ((alt header-cat
                                                              (address
                                                                date))))))))
                                             (alt header-circum
                                                  (((headers ((1 given)))
                                                    (headers
                                                      ((2
                                                        {^ ^ circum addition})
                                                       (2
                                                        ((punctuation
                                                           ((before ","))))))))
                                                   ((headers
                                                      ((1
                                                        {^ ^ circum addition}))))))))))
                                     ((alt circum-position-unspecified
                                           (((end-adverbial-5 given)
                                             (front-adverbial-2
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1 given)
                                             (end-adverbial-5
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-4
                                               {^ circum addition}))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-3
                                               {^ circum addition}))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-2
                                               {^ circum addition}))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ","))))))))))))))))
                              ((circum ((addition ((cat pp)))))
                               (alt map-addition-disjunct
                                    (((circum ((addition ((position given)))))
                                      (alt circum-position-given
                                           (:index (circum addition position))
                                           (((circum
                                               ((addition
                                                  ((position front)
                                                   (opt ((punctuation
                                                           ((after ",")))))))))
                                             (alt front-circum
                                                  (((front-adverbial-1 given)
                                                    (front-adverbial-2
                                                      {^ circum addition}))
                                                   ((front-adverbial-1
                                                      {^ circum addition})))))
                                            ((circum
                                               ((addition
                                                  ((position end)
                                                   (opt ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (alt end-circum
                                                  (((end-adverbial-4 given)
                                                    (end-adverbial-5
                                                      {^ circum addition}))
                                                   ((end-adverbial-3 given)
                                                    (end-adverbial-4
                                                      {^ circum addition}))
                                                   ((end-adverbial-2 given)
                                                    (end-adverbial-3
                                                      {^ circum addition}))
                                                   ((end-adverbial-1 given)
                                                    (end-adverbial-2
                                                      {^ circum addition}))
                                                   ((end-adverbial-1
                                                      {^ circum addition})))))
                                            ((circum
                                               ((addition
                                                  ((position header)
                                                   (cat ((alt header-cat
                                                              (address
                                                                date))))))))
                                             (alt header-circum
                                                  (((headers ((1 given)))
                                                    (headers
                                                      ((2
                                                        {^ ^ circum addition})
                                                       (2
                                                        ((punctuation
                                                           ((before ","))))))))
                                                   ((headers
                                                      ((1
                                                        {^ ^ circum addition}))))))))))
                                     ((alt circum-position-unspecified
                                           (((end-adverbial-5 given)
                                             (front-adverbial-2
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1 given)
                                             (end-adverbial-5
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ","))))))))))
                                            ((end-adverbial-4 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-4
                                               {^ circum addition}))
                                            ((end-adverbial-3 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-3
                                               {^ circum addition}))
                                            ((end-adverbial-2 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1 given)
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))
                                             (end-adverbial-2
                                               {^ circum addition}))
                                            ((end-adverbial-1 given)
                                             (front-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((punctuation
                                                           ((after ","))))))))))
                                            ((end-adverbial-1
                                               {^ circum addition})
                                             (opt ((circum
                                                     ((addition
                                                        ((synt-funct
                                                           #(under disjunct))
                                                         (punctuation
                                                           ((before
                                                              ",")))))))))))))))))))))
                 (alt comparison-circum
                      (:demo "Is there a comparison circumstantial?")
                      (((circum ((comparison none))))
                       ((circum
                          ((comparison given)
                           (comparison
                             ((question-prep ((lex ((alt (given none))))))
                              (question-pronoun ((lex ((alt (given "how"))))))
                              (relative-marker ((lex ((alt (given none))))))
                              (question-embedded ((alt (given no))))
                              (relative-embedded ((alt (given no))))
                              (synt-funct sent-adjunct)
                              (alt cat-comparison-sent-adjunct
                                   (:index cat)
                                   (((cat pp)
                                     (alt compar-polarity
                                          (((comp-polarity +)
                                            (prep ((lex ((alt compar-prep+
                                                              (given "like")))))))
                                           ((comp-polarity -)
                                            (prep ((lex ((alt compar-prep-
                                                              (given "unlike"))))))))))))))))
                        (alt map-comparison-sent-adjunct
                             (((circum ((comparison ((position given)))))
                               (alt circum-position-given
                                    (:index (circum comparison position))
                                    (((circum
                                        ((comparison
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum comparison}))
                                            ((front-adverbial-1
                                               {^ circum comparison})))))
                                     ((circum
                                        ((comparison
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum comparison}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum comparison}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum comparison}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum comparison}))
                                            ((end-adverbial-1
                                               {^ circum comparison})))))
                                     ((circum
                                        ((comparison
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum comparison})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum comparison}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum comparison})
                                      (opt ((circum
                                              ((comparison
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum comparison})
                                      (opt ((circum
                                              ((comparison
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum comparison})
                                      (opt ((circum
                                              ((comparison
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((comparison
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum comparison}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum comparison})
                                      (opt ((circum
                                              ((comparison
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((comparison
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum comparison}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum comparison})
                                      (opt ((circum
                                              ((comparison
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((comparison
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum comparison}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum comparison})
                                      (opt ((circum
                                              ((comparison
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum comparison})
                                      (opt ((circum
                                              ((comparison
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt concession-circum
                      (:demo "Is there a concession circumstantial?")
                      (((circum ((concession none))))
                       ((circum
                          ((concession given)
                           (concession
                             ((synt-funct disjunct)
                              (alt cat-concession-disjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "in spite of")))))))
                                    ((cat clause)
                                     (mood ((alt concession-mood
                                                 (bound-adverbial
                                                   present-participle
                                                   past-participle
                                                   verbless))))
                                     (binder
                                       ((lex ((alt (given "although")))))))))))))
                        (alt map-concession-disjunct
                             (((circum ((concession ((position given)))))
                               (alt circum-position-given
                                    (:index (circum concession position))
                                    (((circum
                                        ((concession
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum concession}))
                                            ((front-adverbial-1
                                               {^ circum concession})))))
                                     ((circum
                                        ((concession
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum concession}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum concession}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum concession}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum concession}))
                                            ((end-adverbial-1
                                               {^ circum concession})))))
                                     ((circum
                                        ((concession
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum concession})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum concession}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum concession})
                                      (opt ((circum
                                              ((concession
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum concession})
                                      (opt ((circum
                                              ((concession
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum concession})
                                      (opt ((circum
                                              ((concession
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((concession
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum concession}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum concession})
                                      (opt ((circum
                                              ((concession
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((concession
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum concession}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum concession})
                                      (opt ((circum
                                              ((concession
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((concession
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum concession}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum concession})
                                      (opt ((circum
                                              ((concession
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum concession})
                                      (opt ((circum
                                              ((concession
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt contrast-circum
                      (:demo "Is there a contrast circumstantial?")
                      (((circum ((contrast none))))
                       ((circum
                          ((contrast given)
                           (contrast
                             ((synt-funct disjunct)
                              (alt cat-contrast-disjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "in contrast to")))))))
                                    ((cat clause)
                                     (mood bound-adverbial)
                                     (binder
                                       ((lex ((alt (given "whereas")))))))))))))
                        (alt map-contrast-disjunct
                             (((circum ((contrast ((position given)))))
                               (alt circum-position-given
                                    (:index (circum contrast position))
                                    (((circum
                                        ((contrast
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum contrast}))
                                            ((front-adverbial-1
                                               {^ circum contrast})))))
                                     ((circum
                                        ((contrast
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum contrast}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum contrast}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum contrast}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum contrast}))
                                            ((end-adverbial-1
                                               {^ circum contrast})))))
                                     ((circum
                                        ((contrast
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum contrast})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum contrast}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum contrast})
                                      (opt ((circum
                                              ((contrast
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum contrast})
                                      (opt ((circum
                                              ((contrast
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum contrast})
                                      (opt ((circum
                                              ((contrast
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((contrast
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum contrast}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum contrast})
                                      (opt ((circum
                                              ((contrast
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((contrast
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum contrast}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum contrast})
                                      (opt ((circum
                                              ((contrast
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((contrast
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum contrast}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum contrast})
                                      (opt ((circum
                                              ((contrast
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum contrast})
                                      (opt ((circum
                                              ((contrast
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt exception-circum
                      (:demo "Is there a exception circumstantial?")
                      (((circum ((exception none))))
                       ((circum
                          ((exception given)
                           (exception
                             ((synt-funct disjunct)
                              (alt cat-exception-disjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "except")))))))
                                    ((cat clause)
                                     (mood present-participle)
                                     (binder
                                       ((lex ((alt (given "except")))))))))))))
                        (alt map-exception-disjunct
                             (((circum ((exception ((position given)))))
                               (alt circum-position-given
                                    (:index (circum exception position))
                                    (((circum
                                        ((exception
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum exception}))
                                            ((front-adverbial-1
                                               {^ circum exception})))))
                                     ((circum
                                        ((exception
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum exception}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum exception}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum exception}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum exception}))
                                            ((end-adverbial-1
                                               {^ circum exception})))))
                                     ((circum
                                        ((exception
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum exception})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum exception}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum exception})
                                      (opt ((circum
                                              ((exception
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum exception})
                                      (opt ((circum
                                              ((exception
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum exception})
                                      (opt ((circum
                                              ((exception
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((exception
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum exception}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum exception})
                                      (opt ((circum
                                              ((exception
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((exception
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum exception}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum exception})
                                      (opt ((circum
                                              ((exception
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((exception
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum exception}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum exception})
                                      (opt ((circum
                                              ((exception
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum exception})
                                      (opt ((circum
                                              ((exception
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt substitution-circum
                      (:demo "Is there a substitution circumstantial?")
                      (((circum ((substitution none))))
                       ((circum
                          ((substitution given)
                           (substitution
                             ((synt-funct disjunct)
                              (alt cat-substitution-disjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "instead of")))))))
                                    ((cat clause)
                                     (mood ((alt (present-participle
                                                   bare-infinitive))))
                                     (binder
                                       ((lex ((alt (given "rather than")))))))))))))
                        (alt map-substitution-disjunct
                             (((circum ((substitution ((position given)))))
                               (alt circum-position-given
                                    (:index (circum substitution position))
                                    (((circum
                                        ((substitution
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum substitution}))
                                            ((front-adverbial-1
                                               {^ circum substitution})))))
                                     ((circum
                                        ((substitution
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum substitution}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum substitution}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum substitution}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum substitution}))
                                            ((end-adverbial-1
                                               {^ circum substitution})))))
                                     ((circum
                                        ((substitution
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum substitution})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum substitution}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2
                                        {^ circum substitution})
                                      (opt ((circum
                                              ((substitution
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum substitution})
                                      (opt ((circum
                                              ((substitution
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1
                                        {^ circum substitution})
                                      (opt ((circum
                                              ((substitution
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((substitution
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4
                                        {^ circum substitution}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1
                                        {^ circum substitution})
                                      (opt ((circum
                                              ((substitution
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((substitution
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3
                                        {^ circum substitution}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1
                                        {^ circum substitution})
                                      (opt ((circum
                                              ((substitution
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((substitution
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2
                                        {^ circum substitution}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1
                                        {^ circum substitution})
                                      (opt ((circum
                                              ((substitution
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum substitution})
                                      (opt ((circum
                                              ((substitution
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt condition-circum
                      (:demo "Is there a condition circumstantial?")
                      (((circum ((condition none))))
                       ((circum
                          ((condition given)
                           (condition
                             ((synt-funct disjunct)
                              (alt cat-condition-disjunct
                                   (((cat clause)
                                     (mood ((alt condition-mood
                                                 (bound-adverbial
                                                   past-participle
                                                   verbless))))
                                     (alt cond-polarity
                                          (:index polarity)
                                          (((cond-polarity +)
                                            (binder
                                              ((lex ((alt (given "if")))))))
                                           ((cond-polarity -)
                                            (binder
                                              ((lex ((alt (given "unless"))))))))))))))))
                        (alt map-condition-disjunct
                             (((circum ((condition ((position given)))))
                               (alt circum-position-given
                                    (:index (circum condition position))
                                    (((circum
                                        ((condition
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum condition}))
                                            ((front-adverbial-1
                                               {^ circum condition})))))
                                     ((circum
                                        ((condition
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum condition}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum condition}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum condition}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum condition}))
                                            ((end-adverbial-1
                                               {^ circum condition})))))
                                     ((circum
                                        ((condition
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum condition})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum condition}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum condition})
                                      (opt ((circum
                                              ((condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum condition})
                                      (opt ((circum
                                              ((condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum condition})
                                      (opt ((circum
                                              ((condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum condition}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum condition})
                                      (opt ((circum
                                              ((condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum condition}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum condition})
                                      (opt ((circum
                                              ((condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum condition}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum condition})
                                      (opt ((circum
                                              ((condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum condition})
                                      (opt ((circum
                                              ((condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt concessive-condition-circum
                      (:demo "Is there a concessive-condition circumstantial?")
                      (((circum ((concessive-condition none))))
                       ((circum
                          ((concessive-condition given)
                           (concessive-condition
                             ((synt-funct disjunct)
                              (alt cat-concessive-condition-disjunct
                                   (((cat clause)
                                     (mood ((alt concessive-condition-mood
                                                 (bound-adverbial
                                                   past-participle
                                                   present-participle
                                                   verbless))))
                                     (binder
                                       ((lex ((alt (given "even if")))))))))))))
                        (alt map-concessive-condition-disjunct
                             (((circum
                                 ((concessive-condition ((position given)))))
                               (alt circum-position-given
                                    (:index
                                      (circum concessive-condition position))
                                    (((circum
                                        ((concessive-condition
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum concessive-condition}))
                                            ((front-adverbial-1
                                               {^ circum concessive-condition})))))
                                     ((circum
                                        ((concessive-condition
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum concessive-condition}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum concessive-condition}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum concessive-condition}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum concessive-condition}))
                                            ((end-adverbial-1
                                               {^ circum concessive-condition})))))
                                     ((circum
                                        ((concessive-condition
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2
                                                 {^ ^ circum concessive-condition})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum concessive-condition}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2
                                        {^ circum concessive-condition})
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5
                                        {^ circum concessive-condition})
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1
                                        {^ circum concessive-condition})
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4
                                        {^ circum concessive-condition}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1
                                        {^ circum concessive-condition})
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3
                                        {^ circum concessive-condition}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1
                                        {^ circum concessive-condition})
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2
                                        {^ circum concessive-condition}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1
                                        {^ circum concessive-condition})
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1
                                        {^ circum concessive-condition})
                                      (opt ((circum
                                              ((concessive-condition
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt inclusion-circum
                      (:demo "Is there a inclusion circumstantial?")
                      (((circum ((inclusion none))))
                       ((circum
                          ((inclusion given)
                           (inclusion
                             ((synt-funct disjunct)
                              (alt cat-inclusion-disjunct
                                   (:index cat)
                                   (((cat pp)
                                     (prep ((lex ((alt (given "including")))))))
                                    ((cat clause)
                                     (binder
                                       ((lex ((alt (given "including"))))))
                                     (mood present-participle))
                                    ((cat clause)
                                     (binder
                                       ((lex ((alt (given "including"))))))
                                     (mood verbless))))))))
                        (alt map-inclusion-disjunct
                             (((circum ((inclusion ((position given)))))
                               (alt circum-position-given
                                    (:index (circum inclusion position))
                                    (((circum
                                        ((inclusion
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum inclusion}))
                                            ((front-adverbial-1
                                               {^ circum inclusion})))))
                                     ((circum
                                        ((inclusion
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum inclusion}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum inclusion}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum inclusion}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum inclusion}))
                                            ((end-adverbial-1
                                               {^ circum inclusion})))))
                                     ((circum
                                        ((inclusion
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum inclusion})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum inclusion}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum inclusion})
                                      (opt ((circum
                                              ((inclusion
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum inclusion})
                                      (opt ((circum
                                              ((inclusion
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum inclusion})
                                      (opt ((circum
                                              ((inclusion
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((inclusion
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum inclusion}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum inclusion})
                                      (opt ((circum
                                              ((inclusion
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((inclusion
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum inclusion}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum inclusion})
                                      (opt ((circum
                                              ((inclusion
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((inclusion
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum inclusion}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum inclusion})
                                      (opt ((circum
                                              ((inclusion
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum inclusion})
                                      (opt ((circum
                                              ((inclusion
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt co-event-circum
                      (:demo "Is there a co-event circumstantial?")
                      (((circum ((co-event none))))
                       ((circum
                          ((co-event given)
                           (co-event
                             ((synt-funct disjunct)
                              (alt cat-co-event-disjunct
                                   (((cat clause)
                                     (alt co-event-habitual
                                          (:index habitual)
                                          (((habitual none)
                                            (mood ((alt co-event-mood
                                                        (present-participle
                                                          past-participle
                                                          verbless))))
                                            (binder
                                              ((alt co-event-binder
                                                    (none ((lex given)))))))
                                           ((habitual #(under yes))
                                            (mood ((alt co-event-habitual-mood
                                                        (bound-adverbial
                                                          verbless))))
                                            (binder
                                              ((lex ((alt (given "whenever"))))))))))))))))
                        (alt map-co-event-disjunct
                             (((circum ((co-event ((position given)))))
                               (alt circum-position-given
                                    (:index (circum co-event position))
                                    (((circum
                                        ((co-event
                                           ((position front)
                                            (opt ((punctuation
                                                    ((after ",")))))))))
                                      (alt front-circum
                                           (((front-adverbial-1 given)
                                             (front-adverbial-2
                                               {^ circum co-event}))
                                            ((front-adverbial-1
                                               {^ circum co-event})))))
                                     ((circum
                                        ((co-event
                                           ((position end)
                                            (opt ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (alt end-circum
                                           (((end-adverbial-4 given)
                                             (end-adverbial-5
                                               {^ circum co-event}))
                                            ((end-adverbial-3 given)
                                             (end-adverbial-4
                                               {^ circum co-event}))
                                            ((end-adverbial-2 given)
                                             (end-adverbial-3
                                               {^ circum co-event}))
                                            ((end-adverbial-1 given)
                                             (end-adverbial-2
                                               {^ circum co-event}))
                                            ((end-adverbial-1
                                               {^ circum co-event})))))
                                     ((circum
                                        ((co-event
                                           ((position header)
                                            (cat ((alt header-cat
                                                       (address date))))))))
                                      (alt header-circum
                                           (((headers ((1 given)))
                                             (headers
                                               ((2 {^ ^ circum co-event})
                                                (2
                                                 ((punctuation
                                                    ((before ","))))))))
                                            ((headers
                                               ((1
                                                 {^ ^ circum co-event}))))))))))
                              ((alt circum-position-unspecified
                                    (((end-adverbial-5 given)
                                      (front-adverbial-2 {^ circum co-event})
                                      (opt ((circum
                                              ((co-event
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 given)
                                      (end-adverbial-5 {^ circum co-event})
                                      (opt ((circum
                                              ((co-event
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ","))))))))))
                                     ((end-adverbial-4 given)
                                      (front-adverbial-1 {^ circum co-event})
                                      (opt ((circum
                                              ((co-event
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((co-event
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-4 {^ circum co-event}))
                                     ((end-adverbial-3 given)
                                      (front-adverbial-1 {^ circum co-event})
                                      (opt ((circum
                                              ((co-event
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((co-event
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-3 {^ circum co-event}))
                                     ((end-adverbial-2 given)
                                      (front-adverbial-1 {^ circum co-event})
                                      (opt ((circum
                                              ((co-event
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 given)
                                      (opt ((circum
                                              ((co-event
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before ",")))))))))
                                      (end-adverbial-2 {^ circum co-event}))
                                     ((end-adverbial-1 given)
                                      (front-adverbial-1 {^ circum co-event})
                                      (opt ((circum
                                              ((co-event
                                                 ((punctuation
                                                    ((after ","))))))))))
                                     ((end-adverbial-1 {^ circum co-event})
                                      (opt ((circum
                                              ((co-event
                                                 ((synt-funct
                                                    #(under disjunct))
                                                  (punctuation
                                                    ((before
                                                       ","))))))))))))))))))
                 (alt result-circum
                      (:demo "Is there a result circumstantial?")
                      (((circum ((result none))))
                       ((circum
                          ((result given)
                           (result
                             ((synt-funct disjunct)
                              (opt ((punctuation ((before ",")))))
                              (alt cat-result-disjunct
                                   (((cat clause)
                                     (alt result-mood
                                          (((mood bound-adverbial)
                                            (binder
                                              ((lex ((alt (given "so")))))))
                                           ((mood to-infinitive)
                                            (binder none)))))))))))
                        (final-adverbial {^ circum result}))))
                 (alt header
                      (:index headers)
                      (((headers none))
                       ((headers given)
                        (headers ((fset (1 2))))
                        (alt last-header
                             (((headers ((2 given)))
                               (headers ((2 ((punctuation ((after "--"))))))))
                              ((headers ((1 given)))
                               (headers
                                 ((1 ((punctuation ((after "--"))))))))))
                        (alt next-to-header
                             (((front-adverbial-1 given)
                               (front-adverbial-1
                                 ((punctuation ((capitalize yes))))))
                              ((complex none)
                               (synt-roles
                                 ((subject given)
                                  (subject
                                    ((punctuation ((capitalize yes))))))))
                              ((complex given)
                               (alt complex-next-to-header
                                    (:wait {^ distinct car synt-roles})
                                    (((distinct
                                        ((car ((synt-roles
                                                 ((subject given)
                                                  (subject
                                                    ((punctuation
                                                       ((capitalize
                                                          yes))))))))))))
                                     ((distinct
                                        ((car ((distinct
                                                 ((car ((synt-roles
                                                          ((subject given)
                                                           (subject
                                                             ((punctuation
                                                                ((capitalize
                                                                   yes)))))))))))))))))))))))))))
          (relaters ((fset (time cond))))
          (alt time-relater
               (:demo "Is there a time-relater?")
               (((relaters ((time none))))
                ((relaters ((time given)))
                 (front-adverbial-1 {^ relaters time})
                 (relaters
                   ((time ((cat adv)
                           (synt-funct conjunct)
                           (punctuation ((after ","))))))))))
          (alt cond-relater
               (:demo "Is there a cond-relater?")
               (((relaters ((cond none))))
                ((relaters ((cond given)))
                 (front-adverbial-2 {^ relaters cond})
                 (relaters
                   ((cond ((cat adv) (synt-funct conjunct))))))))
          (pattern
            (dots stop-header
                  dots
                  front-adverbial-1
                  front-adverbial-2
                  dots
                  start
                  dots
                  stop-kernel
                  end-adverbial-1
                  end-adverbial-2
                  end-adverbial-3
                  end-adverbial-4
                  end-adverbial-5))
          (cset ((- stop-header start stop-kernel)))
          (pattern
            (dots stop-kernel dots (* {^ final-adverbial})))
          (alt adverb
               (:index adverb)
               (((adverb none))
                ((adverb given) (adverb ((cat adv))))))
          (alt scoped-determination
               (:index scope)
               (((scope none))
                ((scope given)
                 (scope ((clause-level ((scoped yes))))))))
          (alt embedded-determination
               (:wait synt-funct)
               (((synt-funct main-clause) (embedded no))
                ((control
                   (not (equal? @{^ synt-funct} 'main-clause)))
                 (embedded yes))))
          (alt agentless
               (:index (process voice))
               (((process ((voice active))))
                ((process
                   ((voice passive) (agentless {^2 agentless})))
                 (alt agentless2
                      (:index agentless)
                      (((agentless yes)
                        (scoped no)
                        (cset ((- {^ synt-roles by-obj})))
                        (synt-roles ((by-obj none))))
                       ((agentless no)
                        (oblique
                          ((1 given)
                           (1
                            ((realization {^3 synt-roles by-obj})
                             (cset ((- realization)))))))
                        (synt-roles
                          ((by-obj
                             ((np {^3 oblique 1})
                              (relative-embedded yes)
                              (question-embedded yes)
                              (synt-funct by-obj)))))
                        (alt passive-prep
                             (((process ((passive-prep given)))
                               (synt-roles
                                 ((by-obj
                                    ((prep {^3 process passive-prep}))))))
                              ((synt-roles
                                 ((by-obj ((prep ((lex "by"))))))))))))))))
          (alt displaced-constituent
               (:index mood)
               (:wait {^ scope synt-funct})
               (((mood yes-no)
                 (pattern
                   (stop-header
                     dots
                     fronted-aux
                     fronted-not
                     start
                     dots)))
                ((mood wh)
                 (alt (((scope ((synt-funct given))) (scoper {^ scope}))
                       ((scope ((realization head))) (scoper {^ scope}))
                       ((scoper {^ scope realization}))))
                 (scoper
                   ((gap yes)
                    (clause-level ((scoped yes)))
                    (question-pronoun {^2 scope question-pronoun})
                    (question-embedded {^2 scope question-embedded})))
                 (alt question-embedded
                      (:index (scope question-embedded))
                      (((scope ((question-embedded no)))
                        (question {^ scoper question-pronoun})
                        (question
                          ((cat question-pronoun)
                           (restrictive {^2 scope restrictive})
                           (animate {^2 scope animate})
                           (possessive {^2 scope possessive})
                           (syntax {^2 scoper syntax})
                           (semantics ((index {^3 scoper semantics index})))))
                        (alt (((question ((lex given))) (cset ((- question))))
                              ((cset ((+ question)))))))
                       ((scope ((question-embedded yes)))
                        (cset ((+ question)))
                        (question
                          ((cat pp)
                           (alt (((prep {^2 scope question-prep}) (prep given))
                                 ((prep {^2 scope prep}) (prep given))
                                 ((prep {^2 scoper prep}) (prep given))
                                 ((prep ((lex "of"))))))
                           (np {^2 scoper question-pronoun})
                           (np ((cat question-pronoun)
                                (restrictive {^3 restrictive})
                                (restrictive {^3 scope restrictive})
                                (animate {^3 scope animate})
                                (possessive {^3 scope possessive})
                                (syntax ((case objective)))
                                (semantics {^3 scoper np semantics})))
                           (alt (((np ((lex given))) (cset ((- np prep))))
                                 ((cset ((+ np) (- prep)))))))))))
                 (pattern
                   (stop-header
                     dots
                     question
                     fronted-adverb
                     fronted-aux
                     fronted-not
                     start
                     dots)))
                ((mood relative)
                 (alt (((scope ((synt-funct given))) (scoper {^ scope}))
                       ((scope ((realization head))) (scoper {^ scope}))
                       ((scoper {^ scope realization}))))
                 (scoper
                   ((gap yes)
                    (clause-level ((scoped yes)))
                    (relative-marker {^2 scope relative-marker})
                    (relative-embedded {^2 scope relative-embedded})))
                 (pattern
                   (stop-header relative-marker dots start dots))
                 (alt relative
                      (:index (scoper relative-embedded))
                      (:demo "Is the relative clause simple or embedded in a PP?")
                      (:wait (({^ scope cat} #(under lexical-cat))))
                      (((mood simple-relative)
                        (scoper
                          ((gap yes)
                           (relative-embedded no)
                           (cat simple-np)
                           (lex {^3 head lex})
                           (semantics ((index {^4 semantics index})))))
                        (relative-marker {^ scoper relative-marker})
                        (relative-marker
                          ((cat relative-pronoun)
                           (restrictive {^2 scope restrictive})
                           (animate {^2 scope animate})
                           (possessive {^2 scope possessive})
                           (restrictive {^2 restrictive})
                           (syntax {^2 scoper syntax})
                           (semantics {^2 scoper semantics})))
                        (alt (((relative-marker ((lex given)))
                               (cset ((- relative-marker))))
                              ((relative-marker
                                 ((restrictive #(under yes))
                                  (animate no)
                                  (lex "that")))
                               (cset ((- relative-marker))))
                              ((cset ((+ relative-marker)))))))
                       ((mood possessive-relative)
                        (alt (((scoper ((cat #(under partitive))))
                               (relative-marker
                                 ((cat partitive)
                                  (part {^2 scoper part})
                                  (part-of {^2 scoper part-of})
                                  (part-of
                                    ((possessor ((cat relative-pronoun)))))
                                  (all {^2 scoper all})
                                  (prep {^2 scoper prep}))))
                              ((scoper ((cat np)))
                               (cset ((+ scoper relative-marker)))
                               (relative-marker
                                 ((cat np)
                                  (lex {^2 scoper lex})
                                  (head {^2 scoper head})
                                  (possessor ((cat relative-pronoun)))
                                  (cardinal {^2 scoper cardinal})
                                  (ordinal {^2 scoper ordinal})
                                  (reference {^2 scoper reference})
                                  (semantics {^2 scoper semantics})
                                  (syntax {^2 scoper syntax})
                                  (describer {^2 scoper describer})
                                  (classifier {^2 scoper classifier})
                                  (qualifier {^2 scoper qualifier})))))))
                       ((mood embedded-relative)
                        (scoper ((relative-embedded yes)))
                        (scoper
                          ((np ((semantics ((index {^5 semantics index})))))))
                        (relative-marker
                          ((cat pp)
                           (pattern (prep np))
                           (prep {^2 scoper prep})
                           (np {^2 scoper relative-marker})
                           (np ((cat relative-pronoun)
                                (syntax ((case objective)))
                                (restrictive {^3 scope restrictive})
                                (animate {^3 scope animate})
                                (possessive {^3 scope possessive})
                                (semantics {^3 scoper np semantics})))))
                        (alt (((relative-marker ((np ((lex given)))))
                               (cset ((- relative-marker))))
                              ((cset ((+ relative-marker))))))))))
                ((mood declarative))
                ((mood bound))
                ((mood non-finite))))
          (process ((dative-move {^2 dative-move})))
          (alt dative-move-default
               (:bk-class dative-move)
               (((dative-move yes)
                 (oblique
                   ((3 given) (3 ((cat ((alt (common proper)))))))))
                ((process-type lexical) (dative-move yes))
                ((dative-move no))))
          (process ((subcat {^2 oblique})))
          (alt subject-mood
               (:demo "Is a subject required or does it need a special treatment?")
               (((mood ((alt (declarative yes-no bound relative))))
                 (synt-roles ((subject given))))
                ((mood wh)
                 (alt scoped-subject
                      (((synt-roles ((subject given))))
                       ((scope {^ synt-roles subject})))))
                ((mood ((alt (past-participle verbless))))
                 (alt controlled-subject
                      (((synt-roles ((subject given)))
                        (controlled none))
                       ((controlled given)
                        (controlled ((gap yes)))
                        (controlled {^ synt-roles subject})))))
                ((mood present-participle)
                 (alt present-participle-subject
                      (((synt-roles ((subject given)))
                        (controlled none)
                        (synt-funct #(under synt-role))
                        (synt-roles
                          ((subject
                             ((cat np)
                              (gap none)
                              (syntax
                                ((case ((alt (possessive objective)))))))))))
                       ((synt-roles ((subject given)))
                        (controlled none))
                       ((controlled given)
                        (controlled ((gap yes)))
                        (controlled {^ synt-roles subject})))))
                ((mood to-infinitive)
                 (alt to-infinitive-controlled-subject
                      (((synt-roles ((subject given)))
                        (synt-roles ((subject ((gap yes)))))
                        (controlled {^ synt-roles subject}))
                       ((synt-roles ((subject none)))))))
                ((mood bare-infinitive)
                 (alt bare-infinitive-controlled-subject
                      (((synt-roles ((subject given)))
                        (synt-roles ((subject ((gap yes)))))
                        (controlled {^ synt-roles subject}))
                       ((synt-roles ((subject none)))))))
                ((mood for-to-infinitive)
                 (synt-roles
                   ((subject given)
                    (subject ((gap none) (case objective))))))
                ((mood imperative)
                 (synt-roles
                   ((alt imperative-subject
                         (((subject none)) ((subject ((gap yes)))))))))))
          (alt subject-subcat
               (((synt-roles ((subject none))))
                ((alt subject-subcat2
                      (:index (synt-roles subject cat))
                      (:wait (({^ synt-roles
                                  subject
                                  cat}
                                  #(under lexical-cat))))
                      (((synt-roles ((subject none))))
                       ((synt-roles ((subject ((cat np))))))
                       ((synt-roles ((subject ((cat #(under clause))))))
                        (alt subject-clause
                             (:index (process subject-clause))
                             (:demo "For clausal subjects, what type of clause ~
                     must be used?")
                             (((process ((subject-clause infinitive)))
                               (synt-roles
                                 ((subject
                                    ((mood {^3 process subject-clause}))))))
                              ((process ((subject-clause present-participle)))
                               (synt-roles
                                 ((subject
                                    ((mood {^3 process subject-clause}))))))
                              ((process ((subject-clause that)))
                               (synt-roles
                                 ((subject ((mood bound-nominal)))))))))
                       ((synt-roles ((subject ((cat #(under list)))))))))
                 (opt ((synt-roles ((subject ((synt-funct subject))))))))))
          (alt object-subcat
               (((synt-roles ((object none))))
                ((alt object-subcat1
                      (:index (synt-roles object cat))
                      (:wait (({^ synt-roles
                                  object
                                  cat}
                                  #(under lexical-cat))))
                      (((synt-roles ((object none))))
                       ((synt-roles ((object ((cat np))))))
                       ((synt-roles ((object ((cat pp))))))
                       ((synt-roles ((object ((cat #(under clause))))))
                        (alt object-clause
                             (:index (process object-clause))
                             (:demo "For clausal objects, what type of clause ~
                    must be used?")
                             (((process ((object-clause infinitive)))
                               (synt-roles ((object ((mood infinitive))))))
                              ((process
                                 ((object-clause #(under present-participle))))
                               (synt-roles
                                 ((object ((mood present-participle))))))
                              ((process ((object-clause that)))
                               (synt-roles ((object ((mood bound-nominal))))))
                              ((process ((object-clause wh)))
                               (synt-roles ((object ((mood wh)))))))))
                       ((synt-roles ((object ((cat #(under list)))))))))
                 (opt ((synt-roles ((object ((synt-funct object))))))))))
          (synt-roles
            ((subj-comp
               ((alt subj-comp-cat1
                     (:index cat)
                     (:wait (({^ cat} #(under lexical-cat))))
                     (none ((cat ap))
                           ((cat #(under np)))
                           ((cat #(under pp)))
                           ((cat #(under list)))
                           ((cat #(under verb))
                            (ending
                              ((alt (#(under past-participle)
                                     #(under present-participle))))))
                           ((cat #(under address)))
                           ((cat #(under date)))
                           ((cat #(under phrase)))
                           ((cat #(under adv)))))
                (opt ((synt-funct subj-comp)))))))
          (synt-roles
            ((obj-comp
               ((alt obj-comp-cat1
                     (:index cat)
                     (:wait (({^ cat} #(under lexical-cat))))
                     (none ((cat ap))
                           ((cat #(under np)))
                           ((cat #(under pp)))
                           ((cat #(under list)))
                           ((cat #(under verb))
                            (ending
                              ((alt (#(under past-participle)
                                     #(under present-participle))))))
                           ((cat #(under address)))
                           ((cat #(under date)))
                           ((cat #(under phrase)))
                           ((cat #(under adv)))))
                (opt ((synt-funct obj-comp)))))))
          (alt by-obj-cat
               (((synt-roles ((by-obj none))))
                ((synt-roles
                   ((alt by-obj-cat1
                         (:index (by-obj cat))
                         (((by-obj none))
                          ((by-obj given)
                           (by-obj
                             ((cat pp)
                              (synt-funct by-obj)
                              (np ((cat np)
                                   (syntax ((case objective)))))))))))))))
          (synt-roles
            ((alt dative-cat
                  (((dative none))
                   ((dative given)
                    (dative
                      ((cat pp)
                       ({^ ^ process dative-prep} given)
                       (prep ((lex {^4 process dative-prep})))
                       (np ((cat np) (syntax ((case objective))))))))
                   ((dative
                      ((cat pp)
                       (prep ((lex "to")))
                       (synt-funct dative)
                       (np ((cat np) (syntax ((case objective))))))))))))
          (alt focus
               (((focus none))
                ((focus given)
                 (alt focus-given
                      (((focus ((synt-funct given)))
                        (focus {^ synt-roles subject}))
                       ((focus ((realization head)))
                        (focus {^ synt-roles subject}))
                       ((focus ((synt-funct none)
                                (realization {^2 synt-roles subject})))))))))
          (verb ((cat verb-group)
                 (modality {^ ^ modality})
                 (adverb {^ ^ adverb})
                 (epistemic-modality {^ ^ epistemic-modality})
                 (deontic-modality {^ ^ deontic-modality})
                 (tense {^ ^ tense})
                 (polarity {^ ^ polarity})
                 (insistence {^ ^ insistence})
                 (person {^ ^ synt-roles subject person})
                 (number {^ ^ synt-roles subject number})))
          (cset ((- particle)))
          (alt particle
               (:demo "Does the verb have a particle?")
               (:wait {^ verb particle})
               (((verb ((particle none))))
                ((verb ((particle given)))
                 (particle ((cat adv) (lex {^ ^ verb particle}))))))
          (pattern
            (dots start
                  {^
                  synt-roles
                  subject}
                  dots
                  process
                  dots
                  {^
                  synt-roles
                  iobject}
                  dots
                  {^
                  synt-roles
                  object}
                  dots
                  particle
                  dots
                  {^
                  synt-roles
                  subj-comp}
                  {^
                  synt-roles
                  obj-comp}
                  dots
                  {^
                  synt-roles
                  by-obj}
                  {^
                  synt-roles
                  dative}
                  stop-kernel
                  dots))
          (alt synt-role-case
               (((synt-roles none))
                ((synt-roles given)
                 (synt-roles
                   ((alt (:wait {^ subject syntax case})
                         (((subject ((syntax ((case subjective))))))
                          ((subject ((syntax ((case given))))))))
                    (opt ((object ((syntax ((case objective)))))))
                    (opt ((iobject ((syntax ((case objective)))))))))))))
         ((cat simple-verb-group)
          (generic-cat verb-group)
          (complex none)
          (interrogative
            ((alt (none #(under yes-no) #(under wh)))))
          (insistence ((alt (no #(under yes)))))
          (alt verb-lexicalization
               (:demo "Lexicalization of verb")
               (((concept given)
                 (lexical-verb
                   ((concept {^ ^ concept})
                    (subcat {^ ^ subcat})
                    (lex {^ ^ lex})
                    (cat lex-verb))))
                ((lex given))))
          (alt verb-polarity
               (:index polarity)
               (((polarity positive) (notf none))
                ((polarity #(under negative))
                 (notf ((lex "not") (cat adv))))))
          (tensed-feature
            ((person {^ ^ person})
             (number {^ ^ number})
             (ending {^ ^ ending})))
          (event ((cat verb) (lex {^ ^ lex})))
          (alt only-one-modal
               (((epistemic-modality none)
                 (deontic-modality none)
                 (modality none))
                ((epistemic-modality given)
                 (deontic-modality none)
                 (modality epistemic))
                ((deontic-modality given)
                 (epistemic-modality none)
                 (modality deontic))))
          (alt tense-selection
               (:index tense)
               (:demo "what is the tense?")
               (((tense present)
                 (tpattern
                   ((:st :equals :rt0)
                    (:st :none :rt1)
                    (:et :none :rt1)
                    (:rt0 :none :rt1)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (time-frame present)
                 (alt (((simple yes) (modality none)) ((simple no))))
                 (verb-aspect root)
                 (tensed-feature ((tense present))))
                ((tense past)
                 (tpattern
                   ((:rt0 :precedes :st)
                    (:st :none :rt1)
                    (:et :none :rt1)
                    (:rt0 :none :rt1)))
                 (alt (((simple yes) (modality none)) ((simple no))))
                 (time-frame past)
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (tensed-feature ((tense past))))
                ((tense future)
                 (tpattern
                   ((:st :precedes :rt0)
                    (:st :none :rt1)
                    (:et :none :rt1)
                    (:rt0 :none :rt1)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (simple no)
                 (time-frame future)
                 (verb-aspect root))
                ((tense past-perfect)
                 (time-frame past)
                 (simple no)
                 (tpattern
                   ((:rt1 :precedes :st)
                    (:rt0 :precedes :rt1)
                    (:st :none :rt2)
                    (:rt1 :none :rt2)
                    (:rt0 :none :rt2)
                    (:et :none :rt2)))
                 (first-verb {^ have-1})
                 (tensed-feature ((tense past)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect past-participle))
                ((tense present-perfect)
                 (time-frame present)
                 (simple no)
                 (tpattern
                   ((:rt0 :precedes :rt1)
                    (:rt1 :equals :st)
                    (:st :none :rt2)
                    (:rt1 :none :rt2)
                    (:et :none :rt2)
                    (:rt0 :none :rt2)))
                 (first-verb {^ have-1})
                 (tensed-feature ((tense present)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect past-participle))
                ((tense future-perfect)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt0)
                    (:rt0 :precedes :rt1)
                    (:st :none :rt2)
                    (:rt1 :none :rt2)
                    (:et :none :rt2)
                    (:rt0 :none :rt2)))
                 (aux ((lex "will") (cat modal)))
                 (tensed-feature {^ aux})
                 (first-verb {^ aux})
                 (have-1 ((ending root)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect past-participle))
                ((tense past-progressive)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt0 :precedes :st)
                    (:rt0 :includes :et)
                    (:st :none :rt1)
                    (:et :none :rt1)
                    (:rt0 :none :rt1)))
                 (aspect ((alt aspect-7 (event process))))
                 (be-1 ((tense past)))
                 (be-1 {^ tensed-feature})
                 (verb-aspect present-participle))
                ((tense present-progressive)
                 (simple no)
                 (time-frame present)
                 (tpattern
                   ((:rt0 :precedes :st)
                    (:rt0 :includes :et)
                    (:st :none :rt1)
                    (:et :none :rt1)
                    (:rt0 :none :rt1)))
                 (aspect ((alt aspect-8 (event process))))
                 (be-1 ((tense present)))
                 (be-1 {^ tensed-feature})
                 (verb-aspect present-participle))
                ((tense future-progressive)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt0)
                    (:rt0 :includes :et)
                    (:st :none :rt1)
                    (:et :none :rt1)
                    (:rt0 :none :rt1)))
                 (aspect ((alt aspect-9 (event process))))
                 (aux ((lex "will") (cat modal)))
                 (be-1 ((ending root)))
                 (verb-aspect present-participle))
                ((tense tense-10)
                 (time-frame past)
                 (tpattern
                   ((:rt1 :precedes :st)
                    (:rt1 :precedes :rt0)
                    (:rt1 :none :rt2)
                    (:st :none :rt2)
                    (:et :none :rt2)))
                 (simple no)
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect root)
                 (beg ((tense past)))
                 (beg {^ tensed-feature}))
                ((tense tense-11)
                 (time-frame present)
                 (tpattern
                   ((:st :equals :rt1)
                    (:rt1 :precedes :rt0)
                    (:st :none :rt2)
                    (:et :none :rt2)
                    (:rt1 :none :rt2)
                    (:rt0 :none :rt2)))
                 (simple no)
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect root)
                 (beg ((tense present)))
                 (beg {^ tensed-feature}))
                ((tense tense-12)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt1)
                    (:rt1 :precedes :rt0)
                    (:st :none :rt2)
                    (:et :none :rt2)
                    (:rt1 :none :rt2)
                    (:rt0 :none :rt2)))
                 (simple no)
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect root)
                 (beg ((ending root)))
                 (aux ((lex "will") (cat modal))))
                ((tense tense-13)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt1 :precedes :st)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt2)
                    (:st :none :rt3)
                    (:rt0 :none :rt3)
                    (:rt1 :none :rt3)
                    (:rt2 :none :rt3)
                    (:et :none :rt3)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (beg ((tense past)))
                 (beg {^ tensed-feature})
                 (have-2 ((ending root)))
                 (verb-aspect past-participle))
                ((tense tense-14)
                 (simple no)
                 (time-frame present)
                 (tpattern
                   ((:st :equals :rt1)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt2)
                    (:st :none :rt3)
                    (:rt0 :none :rt3)
                    (:rt1 :none :rt3)
                    (:rt2 :none :rt3)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (beg ((tense present)))
                 (beg {^ tensed-feature})
                 (have-2 ((ending root)))
                 (verb-aspect past-participle))
                ((tense tense-15)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt1)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt2)
                    (:st :none :rt3)
                    (:rt0 :none :rt3)
                    (:rt1 :none :rt3)
                    (:rt2 :none :rt3)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (aux ((lex "will") (cat modal)))
                 (beg ((ending root)))
                 (have-2 ((ending root)))
                 (verb-aspect past-participle))
                ((tense tense-16)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt1 :precedes :st)
                    (:rt0 :precedes :rt1)
                    (:rt0 :during :et)
                    (:st :none :rt2)
                    (:rt0 :none :rt2)
                    (:rt1 :none :rt2)))
                 (aspect ((alt (process event))))
                 (have-1 ((tense past)))
                 (have-1 {^ tensed-feature})
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-17)
                 (time-frame present)
                 (simple no)
                 (tpattern
                   ((:rt1 :equals :st)
                    (:rt0 :precedes :rt1)
                    (:rt0 :during :et)
                    (:st :none :rt2)
                    (:rt0 :none :rt2)
                    (:rt1 :none :rt2)))
                 (aspect ((alt (process event))))
                 (have-1 ((tense present)))
                 (have-1 {^ tensed-feature})
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-18)
                 (time-frame future)
                 (simple no)
                 (tpattern
                   ((:rt1 :precedes :st)
                    (:rt0 :precedes :rt1)
                    (:rt0 :during :et)
                    (:st :none :rt2)
                    (:rt0 :none :rt2)
                    (:rt1 :none :rt2)))
                 (aspect ((alt (process event))))
                 (aux ((lex "will") (cat modal)))
                 (have-1 ((ending root)))
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-19)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt1 :precedes :st)
                    (:rt1 :precedes :rt0)
                    (:rt0 :during :et)
                    (:st :none :rt2)
                    (:rt0 :none :rt2)
                    (:rt1 :none :rt2)
                    (:et :none :rt2)))
                 (aspect ((alt aspect-19 (process event))))
                 (beg ((tense past)))
                 (beg {^ tensed-feature})
                 (be-1 ((ending root)))
                 (verb-aspect present-participle))
                ((tense tense-20)
                 (time-frame present)
                 (simple no)
                 (tpattern
                   ((:rt1 :equals :st)
                    (:rt1 :precedes :rt0)
                    (:rt0 :during :et)
                    (:st :none :rt2)
                    (:rt0 :none :rt2)
                    (:rt1 :none :rt2)
                    (:et :none :rt2)))
                 (aspect ((alt aspect-20 (process event))))
                 (beg ((tense present)))
                 (beg {^ tensed-feature})
                 (be-1 ((ending root)))
                 (verb-aspect present-participle))
                ((tense tense-21)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt1)
                    (:rt1 :precedes :rt0)
                    (:rt0 :during :et)
                    (:st :none :rt2)
                    (:rt0 :none :rt2)
                    (:rt1 :none :rt2)
                    (:et :none :rt2)))
                 (aspect ((alt aspect-21 (process event))))
                 (aux ((lex "will") (cat modal)))
                 (beg ((ending root)))
                 (be-1 ((ending root)))
                 (verb-aspect present-participle))
                ((tense tense-22)
                 (simple no)
                 (time-frame past)
                 (have-1 ((tense past)))
                 (have-1 {^ tensed-feature})
                 (beg ((ending past-participle)))
                 (verb-aspect root))
                ((tense tense-23)
                 (simple no)
                 (time-frame present)
                 (have-1 ((tense present)))
                 (have-1 {^ tensed-feature})
                 (beg ((ending past-participle)))
                 (verb-aspect root))
                ((tense tense-24)
                 (simple no)
                 (time-frame future)
                 (aux ((lex "will") (cat modal)))
                 (have-1 ((ending root)))
                 (beg ((ending past-participle)))
                 (verb-aspect root))
                ((tense tense-25)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt2 :precedes :st)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt3)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect past-participle)
                 (have-1 ((tense past)))
                 (have-1 {^ tensed-feature})
                 (beg ((ending past-participle)))
                 (have-2 ((ending root))))
                ((tense tense-26)
                 (simple no)
                 (time-frame present)
                 (tpattern
                   ((:rt2 :equals :st)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt3)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect past-participle)
                 (have-1 ((tense present)))
                 (have-1 {^ tensed-feature})
                 (beg ((ending past-participle)))
                 (have-2 ((ending root))))
                ((tense tense-27)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt2)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt3)))
                 (alt aspect-choice
                      (((aspect event) (tpattern ((:rt0 :equals :et))))
                       ((aspect given)
                        (aspect ((alt (stative process))))
                        (tpattern ((:rt0 :during :et))))))
                 (verb-aspect past-participle)
                 (aux ((lex "will") (cat modal)))
                 (have-1 ((ending root)))
                 (beg ((ending past-participle)))
                 (have-2 ((ending root))))
                ((tense tense-28)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt1 :precedes :st)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt2)
                    (:rt0 :during :et)))
                 (aspect ((alt aspect-28 (event process))))
                 (tensed-feature {^ beg})
                 (tensed-feature ((tense past)))
                 (have-2 ((ending root)))
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-29)
                 (simple no)
                 (time-frame present)
                 (tpattern
                   ((:rt1 :equals :st)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt2)
                    (:rt0 :during :et)))
                 (aspect ((alt aspect-29 (event process))))
                 (beg ((tense present)))
                 (beg {^ tensed-feature})
                 (have-2 ((ending root)))
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-30)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt1)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt2)
                    (:rt0 :during :et)))
                 (aspect ((alt aspect-30 (event process))))
                 (aux ((lex "will") (cat modal)))
                 (beg ((ending root)))
                 (have-2 ((ending root)))
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-31)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt2 :precedes :st)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :during :et)
                    (:st :none :rt3)
                    (:rt0 :none :rt3)
                    (:rt1 :none :rt3)
                    (:rt2 :none :rt3)
                    (:et :none :rt3)))
                 (aspect ((alt (process event))))
                 (have-1 ((tense past)))
                 (have-1 {^ tensed-feature})
                 (beg ((ending past-participle)))
                 (be-1 ((ending root)))
                 (verb-aspect present-participle))
                ((tense tense-32)
                 (simple no)
                 (time-frame present)
                 (tpattern
                   ((:rt2 :equals :st)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :during :et)
                    (:st :none :rt3)
                    (:rt0 :none :rt3)
                    (:rt1 :none :rt3)
                    (:rt2 :none :rt3)
                    (:et :none :rt3)))
                 (aspect ((alt (process event))))
                 (have-1 ((tense present)))
                 (have-1 {^ tensed-feature})
                 (beg ((ending past-participle)))
                 (be-1 ((ending root)))
                 (verb-aspect present-participle))
                ((tense tense-33)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt1)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :during :et)
                    (:st :none :rt3)
                    (:rt0 :none :rt3)
                    (:rt1 :none :rt3)
                    (:rt2 :none :rt3)
                    (:et :none :rt3)))
                 (aspect ((alt (process event))))
                 (aux ((lex "will") (cat modal)))
                 (have-1 ((ending root)))
                 (beg ((ending past-participle)))
                 (be-1 ((ending root)))
                 (verb-aspect present-participle))
                ((tense tense-34)
                 (simple no)
                 (time-frame past)
                 (tpattern
                   ((:rt2 :precedes :st)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt3)
                    (:rt0 :during :et)))
                 (aspect ((alt (process event))))
                 (have-1 ((tense past)))
                 (have-1 {^ tensed-feature})
                 (have-2 ((ending root)))
                 (beg ((ending past-participle)))
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-35)
                 (simple no)
                 (time-frame present)
                 (tpattern
                   ((:st :equals :rt2)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt3)
                    (:rt0 :during :et)))
                 (aspect ((alt (process event))))
                 (have-1 ((tense present)))
                 (have-1 {^ tensed-feature})
                 (have-2 ((ending root)))
                 (beg ((ending past-participle)))
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))
                ((tense tense-36)
                 (simple no)
                 (time-frame future)
                 (tpattern
                   ((:st :precedes :rt1)
                    (:rt1 :precedes :rt2)
                    (:rt1 :precedes :rt0)
                    (:rt0 :precedes :rt3)
                    (:rt0 :during :et)))
                 (aspect ((alt (process event))))
                 (aux ((lex "will") (cat modal)))
                 (have-1 ((ending root)))
                 (have-2 ((ending root)))
                 (beg ((ending past-participle)))
                 (be-1 ((ending past-participle)))
                 (verb-aspect present-participle))))
          (alt modality
               (:demo "what modality is used w/ this verb?")
               (((modality none)
                 %trace-off%
                 (control
                   (control-demo "No modality in this clause."))
                 %trace-on%
                 (tensed-feature {^ first-verb})
                 (alt time-frame
                      (:index time-frame)
                      (((time-frame present))
                       ((time-frame past))
                       ((time-frame future)
                        (aux ((lex "will") (cat modal)))))))
                ((epistemic-modality fact)
                 (tensed-feature {^ first-verb})
                 (alt (:index time-frame)
                      (((time-frame present))
                       ((time-frame past))
                       ((time-frame future)
                        (aux ((lex "will") (cat modal)))))))
                ((epistemic-modality inference)
                 (first-verb ((ending root)))
                 (alt (:index time-frame)
                      (((time-frame present)
                        (aux ((lex "must") (cat modal))))
                       ((time-frame future))
                       ((time-frame past)
                        (aux ((lex "must've") (cat modal)))))))
                ((epistemic-modality possible)
                 (first-verb ((ending root)))
                 (alt (:index time-frame)
                      (((time-frame present)
                        (aux ((lex "can") (cat modal))))
                       ((time-frame future)
                        (aux ((lex "can") (cat modal))))
                       ((time-frame past) (aux ((lex "could have")))))))
                ((epistemic-modality given)
                 (first-verb ((ending root)))
                 (aux ((cat modal) (lex {^ ^ epistemic-modality}))))
                ((deontic-modality duty)
                 (first-verb ((ending root)))
                 (alt (:index time-frame)
                      (((time-frame present)
                        (aux ((lex "must") (cat modal))))
                       ((time-frame future)
                        (aux ((lex "must") (cat modal))))
                       ((time-frame past)
                        (aux ((lex "must've") (cat modal)))))))
                ((deontic-modality given)
                 (first-verb ((ending root)))
                 (aux ((cat modal) (lex {^ ^ deontic-modality}))))
                ((modality given)
                 (first-verb ((ending root)))
                 (aux ((cat modal) (lex {^ ^ modality}))))))
          (alt voice-verb-group
               (:index voice)
               (:wait {^ event lex})
               (((event ((lex "be")))
                 (alt simple-be
                      (:index simple)
                      (((simple yes) (event {^ tensed-feature}))
                       ((simple no)
                        (event ((ending {^ ^ verb-aspect})))))))
                ((alt (((voice active)) ((copula #(under yes)))))
                 (alt simple-do
                      (:index simple)
                      (((simple yes)
                        (alt simple-polarity
                             (:index polarity)
                             (((polarity negative)
                               (aux ((lex "do") (cat verb)))
                               (aux {^ tensed-feature})
                               (event ((ending root))))
                              ((polarity positive)
                               (alt simple-interrogative
                                    (:index interrogative)
                                    (((interrogative wh)
                                      ({^ scope}
                                          ((synt-funct #(under subject))
                                           (clause-level ((embedded no)))))
                                      (aux none)
                                      (event {^ tensed-feature}))
                                     ((interrogative interrogative)
                                      (aux ((lex "do") (cat verb)))
                                      (aux {^ tensed-feature})
                                      (event ((ending root))))
                                     ((alt simple-insistence
                                           (:index insistence)
                                           (((insistence no)
                                             (aux none)
                                             (event {^ tensed-feature}))
                                            ((insistence yes)
                                             (aux ((lex "do") (cat verb)))
                                             (aux {^ tensed-feature})
                                             (event ((ending root)))))))))))))
                       ((simple no)
                        (event ((ending {^ ^ verb-aspect})))))))
                ((voice passive)
                 (copula no)
                 (alt passive-simple
                      (:index simple)
                      (((simple yes)
                        (event ((ending past-participle)))
                        (be-2 {^ tensed-feature}))
                       ((simple no)
                        (event ((ending past-participle)))
                        (be-2 ((ending {^ ^ verb-aspect})))))))))
          (alt notf-adverb-placement
               (:index polarity)
               (((polarity positive) (adverb none))
                ((alt aux-notf
                      (:index aux)
                      (((aux given)
                        (pattern (dots aux notf adverb dots)))
                       ((aux none)
                        (alt have-1-notf
                             (:index have-1)
                             (((have-1 given)
                               (pattern (dots have-1 notf adverb dots)))
                              ((have-1 none)
                               (alt beg-notf
                                    (:index beg)
                                    (((beg given)
                                      (pattern (dots beg notf adverb dots)))
                                     ((beg none)
                                      (alt have-2-notf
                                           (:index have-2)
                                           (((have-2 given)
                                             (pattern
                                               (dots have-2 notf adverb dots)))
                                            ((have-2 none)
                                             (alt be-1-notf
                                                  (:index be-1)
                                                  (((be-1 given)
                                                    (pattern
                                                      (dots be-1
                                                            notf
                                                            adverb
                                                            dots)))
                                                   ((be-1 none)
                                                    (alt be-2-notf
                                                         (:index be-2)
                                                         (((be-2 given)
                                                           (pattern
                                                             (dots be-2
                                                                   notf
                                                                   adverb
                                                                   dots)))
                                                          ((be-2 none)
                                                           (pattern
                                                             (dots adverb
                                                                   event
                                                                   notf
                                                                   dots)))))))))))))))))))))))
          (alt (((be-1 none) (cset ((- be-1))))
                ((be-1 given) (be-1 ((lex "be") (cat verb))))))
          (alt (((be-2 none) (cset ((- be-2))))
                ((be-2 given) (be-2 ((lex "be") (cat verb))))))
          (alt (((have-1 none) (cset ((- have-1))))
                ((have-1 given)
                 (have-1 ((lex "have") (cat verb))))))
          (alt (((have-2 none) (cset ((- have-2))))
                ((have-2 given)
                 (have-2 ((lex "have") (cat verb))))))
          (alt (((beg none) (cset ((- beg going-to))))
                ((beg given)
                 (beg ((lex "be") (cat verb)))
                 (going-to ((lex "going to") (cat modal))))))
          (opt ((aux none) (cset ((- aux)))))
          (alt pattern-interrogative
               (:index interrogative)
               (((interrogative none)
                 (pattern
                   (aux dots
                        have-1
                        dots
                        beg
                        dots
                        going-to
                        dots
                        have-2
                        dots
                        be-1
                        dots
                        be-2
                        dots
                        event
                        dots)))
                ((interrogative interrogative)
                 (tensed-feature ((gap yes)))
                 (alt aux-or-tensed
                      (:wait {^ tensed-feature lex})
                      (((tensed-feature ((lex given))))
                       ((tensed-feature {^ aux}))))
                 (alt notf-interrogative
                      (((notf none))
                       ((notf ((gap yes)
                               (lex {^ ^ ^ fronted-not lex})
                               (cat {^ ^ ^ fronted-not cat}))))))
                 (alt adverb-interrogative
                      (((adverb none))
                       ((aux given))
                       ((aux none)
                        (adverb
                          ((gap yes)
                           (lex {^ ^ ^ fronted-adverb lex})
                           (cat {^ ^ ^ fronted-adverb cat}))))))
                 (pattern
                   (aux dots
                        have-1
                        dots
                        beg
                        dots
                        going-to
                        dots
                        have-2
                        dots
                        be-1
                        dots
                        be-2
                        dots
                        event
                        dots))))))
         ((cat #(under np))
          (alt np-gap
               (:ignore-when gap)
               (((gap none)
                 (alt type-of-np
                      (:index cat)
                      (((cat #(under partitive))
                        (pattern (all part prep part-of))
                        (alt all-partitive
                             (:index all)
                             (((all none) (total none))
                              ((total +) (all ((cat phrase) (lex "all"))))))
                        (prep ((cat prep) (opt ((lex "of")))))
                        (part ((alt part-cat
                                    (:index cat)
                                    (((cat cardinal))
                                     ((cat compound-cardinal))
                                     ((cat ordinal))
                                     ((cat compound-ordinal))
                                     ((cat common)
                                      (alt (((head given))
                                            ((lex given))
                                            ((head ((lex {^3 part-of head lex})
                                                    (gap yes)))))))
                                     ((cat measure))
                                     ((cat fraction))))))
                        (part-of
                          ((alt part-of-cat
                                (:index cat)
                                (((cat common)) ((cat measure))))))
                        (synt-funct
                          ((alt np-functions
                                (head #(under subject)
                                      #(under object)
                                      #(under subj-comp)
                                      #(under iobject)
                                      #(under dative)
                                      #(under obj-comp)
                                      #(under by-obj)
                                      #(under pred-adjunct)
                                      #(under sent-adjunct)
                                      #(under disjunct)))))
                        (opt ((total #(under +))
                              (part ((value given)
                                     (control
                                       (and (number? @{^ value})
                                            (not (= @{^ value} 1))))))
                              (part-of
                                ((cat ((alt (#(under common)
                                             #(under measure)))))
                                 (number plural))))))
                       ((cat #(under trivial-proper))
                        (pattern (head))
                        (head ((lex {^2 lex}) (cat noun))))
                       ((cat #(under measure))
                        (quantity
                          ((alt quantity-type
                                (((cat cardinal))
                                 ((cat ordinal))
                                 ((cat compound-cardinal))
                                 ((cat compound-ordinal))
                                 ((cat fraction))))))
                        (unit ((alt (((cat noun)) ((cat noun-compound))))))
                        (alt (((qualifier none) (pattern (quantity unit dots)))
                              ((qualifier ((cat pp) (synt-funct qualifier)))
                               (pattern (quantity unit dots qualifier)))))
                        (opt ((alt (((quantity
                                       ((cat cardinal)
                                        (value given)
                                        (control
                                          (and (number? @{^ value})
                                               (not (= @{^ value} 1))))))
                                     (number plural))
                                    ((quantity
                                       ((cat compound-cardinal)
                                        (numeral ((value given)))
                                        (control
                                          (and (number? @{^ numeral value})
                                               (not (= @{^
                                                       numeral
                                                       value}
                                                       1))))))
                                     (number plural))))))
                        (alt measure-unit-number
                             (((synt-funct
                                 ((alt np-functions
                                       (head #(under subject)
                                             #(under object)
                                             #(under subj-comp)
                                             #(under iobject)
                                             #(under dative)
                                             #(under obj-comp)
                                             #(under by-obj)
                                             #(under pred-adjunct)
                                             #(under sent-adjunct)
                                             #(under disjunct)))))
                               (unit ((number {^2 number}))))
                              ((synt-funct #(under classifier))
                               (unit ((number singular)))))))
                       ((cat #(under date))
                        (alt day-num
                             (((day-num none)
                               (alt day-num-none
                                    (((day-name none)
                                      (day-part none)
                                      (pattern (month year))
                                      (opt ((month ((lex given)
                                                    (cat phrase)))))
                                      (opt ((year ((value given)
                                                   (cat cardinal))))))
                                     ((year none)
                                      (month none)
                                      (day-name ((lex given) (cat phrase)))
                                      (pattern (day-name day-part))
                                      (opt ((day-part
                                              ((lex given) (cat phrase)))))))))
                              ((day-num ((value given)))
                               (alt day-num-given
                                    (((alt day-num-month-realz
                                           (((month none)
                                             (day-num ((cat ordinal)))
                                             (pattern
                                               (dots day-name
                                                     the
                                                     day-num
                                                     dots))
                                             (the ((cat phrase) (lex "the"))))
                                            ((pattern
                                               (day-name
                                                 month
                                                 day-num
                                                 year
                                                 dots))
                                             (day-num
                                               ((value given)
                                                (cat cardinal)
                                                (digit yes)
                                                (punctuation ((before "/")))))
                                             (month ((value given)
                                                     (cat cardinal)
                                                     (digit yes)))
                                             (opt ((year ((value given)
                                                          (cat cardinal)
                                                          (punctuation
                                                            ((before
                                                               "/"))))))))
                                            ((month ((lex given) (cat phrase)))
                                             (alt month-day-num-order
                                                  (((pattern
                                                      (dots day-name
                                                            month
                                                            day-num
                                                            year
                                                            dots))
                                                    (day-num
                                                      ((cat ordinal)
                                                       (digit yes)))
                                                    (month-before-day-num yes))
                                                   ((pattern
                                                      (day-name
                                                        the
                                                        day-num
                                                        of
                                                        month
                                                        year
                                                        dots))
                                                    (day-num ((cat ordinal)))
                                                    (month-before-day-num no)
                                                    (the ((cat phrase)
                                                          (lex "the")))
                                                    (of ((cat phrase)
                                                         (lex "of")))))))))
                                      (alt day-part-realz
                                           (((day-part none))
                                            ((pattern (the day-part of dots))
                                             (day-part
                                               ((lex given) (cat phrase)))
                                             (the ((cat phrase) (lex "the")))
                                             (of ((cat phrase) (lex "of"))))
                                            ((pattern (dots prep day-part))
                                             (day-part
                                               ((lex given) (cat phrase)))
                                             (alt prep-choice
                                                  (((day-part
                                                      ((lex #(under night))))
                                                    (prep ((cat prep)
                                                           (lex "at")
                                                           (punctuation
                                                             ((before ","))))))
                                                   ((prep ((cat phrase)
                                                           (lex "in the")
                                                           (punctuation
                                                             ((before
                                                                ","))))))))))))))
                               (opt ((year ((value given) (cat cardinal)))))
                               (opt ((day-name
                                       ((lex given) (cat phrase)))))))))
                       ((cat #(under address))
                        (pattern
                          (num side
                               st-name
                               st-type
                               bldg-name
                               bldg-type
                               apt
                               apt-num
                               hood
                               quadrant
                               po-box
                               po-box-num
                               city
                               state
                               zip
                               country))
                        (alt st-name
                             (((num none)
                               (st-name none)
                               (st-type none)
                               (cset ((- num st-name st-type))))
                              ((st-name given)
                               (alt (((st-name ((lex given) (cat phrase))))
                                     ((st-name ((value given) (cat ordinal))))
                                     ((st-name ((cat person-name))))
                                     ((st-name ((cat date))))))
                               (st-type ((lex given) (cat phrase)))
                               (opt ((num ((value given) (cat cardinal))))))))
                        (alt hood-side-quadrant
                             (((hood none)
                               (quadrant none)
                               (cset ((- hood quadrant)))
                               (opt ((side ((lex given) (cat phrase))))))
                              ((hood ((lex given) (cat phrase)))
                               (alt (((apt-num none) (st-name none))
                                     ((apt-num given)
                                      (hood ((punctuation ((before ","))))))
                                     ((apt-num none)
                                      (st-name given)
                                      (hood ((punctuation ((before ","))))))))
                               (quadrant none)
                               (cset ((- quadrant)))
                               (opt ((side ((lex given) (cat phrase))))))
                              ((quadrant ((lex given) (cat phrase)))
                               (alt (((apt-num none) (st-name none))
                                     ((apt-num given)
                                      (quadrant
                                        ((punctuation ((before ","))))))
                                     ((apt-num none)
                                      (st-name given)
                                      (quadrant
                                        ((punctuation ((before ","))))))))
                               (hood none)
                               (side none)
                               (cset ((- hood side))))))
                        (opt bldg
                             ((bldg-name ((lex given) (cat phrase)))
                              (alt bldg-type
                                   (((bldg-type ((lex given) (cat phrase))))
                                    ((bldg-type ((lex "Bldg") (cat phrase))))
                                    ((bldg-type
                                       ((lex "Building") (cat phrase))))))))
                        (opt ((apt-num ((lex given) (cat phrase)))
                              (apt ((alt apt
                                         (((cat phrase)
                                           (lex "#")
                                           (punctuation ((before ","))))
                                          ((cat phrase)
                                           (lex "apt.")
                                           (punctuation ((before ","))))
                                          ((cat phrase)
                                           (lex "room")
                                           (punctuation ((before ","))))))))))
                        (alt zip-pobox
                             (((zip none)
                               (po-box-num none)
                               (cset ((- zip po-box po-box-num))))
                              ((zip ((value given)
                                     (cat cardinal)
                                     (punctuation ((before ",")))))
                               (city given)
                               (alt (((state given)) ((country given))))
                               (po-box none)
                               (po-box-num none)
                               (cset ((- po-box-num po-box))))
                              ((po-box-num ((value given) (cat cardinal)))
                               (po-box
                                 ((cat phrase)
                                  (lex "P.O. Box")
                                  (punctuation ((before ",")))))
                               (city given)
                               (alt (((state given)) ((country given))))
                               (zip none)
                               (cset ((- zip))))))
                        (opt ((city ((lex given) (cat phrase)))
                              (alt city
                                   (((quadrant given))
                                    ((po-box-num given)
                                     (city ((punctuation ((before ","))))))
                                    ((hood given)
                                     (city ((punctuation ((before ","))))))
                                    ((apt-num given)
                                     (city ((punctuation ((before ","))))))
                                    ((st-name given)
                                     (city ((punctuation ((before ","))))))
                                    ((quadrant none)
                                     (po-box-num none)
                                     (hood none)
                                     (apt-num none)
                                     (st-name none))))))
                        (opt ((state ((lex given) (cat phrase)))
                              (alt (((city given)
                                     (state ((punctuation ((before ","))))))
                                    ((po-box-num given)
                                     (state ((punctuation ((before ","))))))
                                    ((hood given)
                                     (state ((punctuation ((before ","))))))
                                    ((apt-num given)
                                     (state ((punctuation ((before ","))))))
                                    ((st-name given)
                                     (state ((punctuation ((before ","))))))
                                    ((city none)
                                     (po-box-num none)
                                     (hood none)
                                     (apt-num none)
                                     (cset ((- city
                                               po-box-num
                                               hood
                                               apt-num
                                               apt
                                               po-box
                                               st-name
                                               st-type
                                               num)))
                                     (st-name none))))))
                        (opt ((country ((lex given) (cat phrase)))
                              (alt (((zip given))
                                    ((city given)
                                     (country ((punctuation ((before ","))))))
                                    ((state given)
                                     (country ((punctuation ((before ","))))))
                                    ((po-box-num given)
                                     (country ((punctuation ((before ","))))))
                                    ((hood given)
                                     (country ((punctuation ((before ","))))))
                                    ((apt-num given)
                                     (country ((punctuation ((before ","))))))
                                    ((st-name given)
                                     (country ((punctuation ((before ","))))))
                                    ((city none)
                                     (state none)
                                     (po-box-num none)
                                     (hood none)
                                     (apt-num none)
                                     (st-name none)
                                     (cset ((- city
                                               state
                                               po-box-num
                                               hood
                                               apt-num
                                               apt
                                               po-box
                                               st-name
                                               st-type
                                               num)))))))))
                       ((cat #(under np))
                        (complex none)
                        (pattern (dots head dots))
                        (generic-cat np)
                        (syntax
                          ((fset (animate
                                   gender
                                   case
                                   definite
                                   person
                                   partitive
                                   number
                                   a-an
                                   distance
                                   countable))
                           (animate {^2 animate})
                           (number {^2 number})
                           (gender {^2 gender})
                           (case {^2 case})
                           (person {^2 person})
                           (definite {^2 definite})
                           (a-an {^2 a-an})
                           (partitive {^2 partitive})
                           (distance {^2 distance})
                           (countable {^2 countable})))
                        (index ((fset (concept
                                        animate
                                        gender
                                        person
                                        number
                                        reference-number
                                        denotation
                                        countable))
                                (concept {^2 concept})
                                (animate {^2 animate})
                                (number {^2 number})
                                (gender {^2 gender})
                                (person {^2 person})
                                (denotation {^2 denotation})
                                (reference-number {^2 reference-number})
                                (countable {^2 countable})))
                        (semantics
                          ((fset (index describer qualifier classifier))
                           (index ((fset (concept
                                           animate
                                           gender
                                           person
                                           number
                                           reference-number
                                           denotation
                                           countable))
                                   (concept {^3 concept})
                                   (animate {^3 animate})
                                   (number {^3 number})
                                   (gender {^3 gender})
                                   (person {^3 person})
                                   (denotation {^3 denotation})
                                   (reference-number {^3 reference-number})
                                   (countable {^3 countable})))
                           (describer {^2 describer})
                           (qualifier {^2 qualifier})
                           (classifier {^2 classifier})))
                        (reference
                          ((fset (type total
                                       selective
                                       possessive
                                       interrogative
                                       distance
                                       quantitative
                                       exact
                                       orientation
                                       evaluative
                                       status
                                       degree
                                       comparative
                                       superlative
                                       evaluation))
                           (type {^2 reference-type})
                           (status {^2 status})
                           (degree {^2 degree})
                           (total {^2 total})
                           (selective {^2 selective})
                           (possessive {^2 possessive})
                           (interrogative {^2 interrogative})
                           (distance {^2 distance})
                           (quantitative {^2 quantitative})
                           (exact {^2 exact})
                           (comparative {^2 comparative})
                           (superlative {^2 superlative})
                           (evaluation {^2 evaluation})
                           (orientation {^2 orientation})
                           (evaluative {^2 evaluative})))
                        (head ((lex {^2 lex})))
                        (alt np-determiner
                             (((determiner ((lex given)))
                               (cset ((- determiner))))
                              ((determiner
                                 ((cat det)
                                  (definite {^2 syntax definite})
                                  (countable {^2 syntax countable})
                                  (number {^2 syntax number})
                                  (quantitative {^2 reference quantitative})
                                  (status {^2 reference status})
                                  (degree {^2 reference degree})
                                  (exact {^2 reference exact})
                                  (comparative {^2 reference comparative})
                                  (superlative {^2 reference superlative})
                                  (evaluative {^2 reference evaluative})
                                  (evaluation {^2 reference evaluation})
                                  (total {^2 reference total})
                                  (selective {^2 reference selective})
                                  (possessive {^2 reference possessive})
                                  (interrogative {^2 reference interrogative})
                                  (orientation {^2 reference orientation})
                                  (head-denotation
                                    {^2
                                    semantics
                                    index
                                    denotation})
                                  (reference-number
                                    {^2
                                    semantics
                                    index
                                    reference-number})
                                  (partitive {^2 partitive}))))
                              ((determiner none))))
                        (alt np-type
                             (:index cat)
                             (:demo "Is this a common noun, a pronoun or a proper noun?")
                             (((cat common)
                               (np-type common)
                               (alt common-determiner
                                    (((determiner ((head-cat common)))
                                      (determiner ((cat det)))
                                      (pattern (determiner dots)))
                                     ((determiner none))))
                               (head ((cat np-head)
                                      (synt-funct head)
                                      (a-an {^2 syntax a-an})
                                      (alt common-head
                                           (:index cat)
                                           (((lex given)
                                             (cat noun)
                                             (number {^2 syntax number}))
                                            ((gap given))
                                            ((cat #(under measure))
                                             ({^} ((alt measure-head-det
                                                        (:demo "Does an NP with a measure as head take a det?")
                                                        (((classifier given)
                                                          (determiner
                                                            ((head-cat
                                                               common))))
                                                         ((classifier none)
                                                          (possessor given)
                                                          (determiner
                                                            ((head-cat
                                                               common))))
                                                         ((classifier none)
                                                          (possessor none)
                                                          (determiner
                                                            none)))))))
                                            ((cat #(under partitive)))
                                            ((cat #(under noun-compound))
                                             (number {^2 syntax number}))
                                            ((complex given)
                                             (cat np-head)
                                             (number {^2 syntax number})
                                             (common ((cat noun))))))))
                               (person third)
                               (alt definite
                                    (:wait definite)
                                    (((definite no) (selective #(under yes)))
                                     ((total given))
                                     ((definite yes))
                                     ((definite #(under no)))))
                               (countable ((alt (yes #(under no))))))
                              ((cat pronoun)
                               (np-type pronoun)
                               (semantics ((classifier none)))
                               (alt pronoun-determiner
                                    (((determiner ((head-cat pronoun)))
                                      (pattern (determiner head dots)))
                                     ((determiner none)
                                      (pattern (head dots)))))
                               (cset ((- head)))
                               (head ((cat pronoun)
                                      (gender {^2 syntax gender})
                                      (number {^2 syntax number})
                                      (animate {^2 syntax animate})
                                      (pronoun-type {^2 pronoun-type})
                                      (distance {^2 syntax distance})
                                      (person {^2 syntax person})
                                      (restrictive {^2 restrictive})))
                               (pattern (determiner head dots))
                               (alt pronoun-type
                                    (:index cat)
                                    (:demo "Is this a personal, demonstrative, question or quantified pronoun?")
                                    (((cat personal-pronoun)
                                      (np-type personal-pronoun)
                                      (head ((pronoun-type personal)))
                                      (syntax
                                        ((alt (:index person)
                                              (:wait person)
                                              (((person third))
                                               ((person #(under first))
                                                (animate yes))
                                               ((person #(under second))
                                                (animate yes))))
                                         (alt gender
                                              (:index gender)
                                              (((gender neuter) (animate no))
                                               ((gender masculine)
                                                (animate yes))
                                               ((gender #(under feminine))
                                                (animate yes))))))
                                      (semantics ((describer none))))
                                     ((cat demonstrative-pronoun)
                                      (np-type demonstrative-pronoun)
                                      (head ((pronoun-type demonstrative)))
                                      (determiner ((distance none)))
                                      (syntax
                                        ((definite yes)
                                         (person third)
                                         (distance
                                           ((alt (far #(under near)))))))
                                      (semantics ((describer none))))
                                     ((cat relative-pronoun)
                                      (np-type relative-pronoun)
                                      (determiner ((distance none)))
                                      (head ((pronoun-type relative)))
                                      (syntax ((person third))))
                                     ((cat question-pronoun)
                                      (np-type question-pronoun)
                                      (determiner ((distance none)))
                                      (head ((pronoun-type question)))
                                      (syntax ((person third)))
                                      (semantics ((describer none))))
                                     ((cat quantified-pronoun)
                                      (np-type quantified-pronoun)
                                      (head ((pronoun-type quantified)))
                                      (syntax ((person third) (definite no)))
                                      (alt (((semantics ((describer none))))
                                            ((semantics ((describer given)))
                                             (pattern
                                               (head describer dots))))))))
                               (syntax
                                 ((alt pronoun-case
                                       (:demo "Is the pronoun subject, object, possessive ~
                            or reflexive?")
                                       (((case subjective))
                                        ((case given)
                                         (case ((alt (objective
                                                       possessive
                                                       reflexive)))))))))
                               (syntax
                                 ((alt partitive-case
                                       (:index partitive)
                                       (:wait partitive)
                                       (((partitive no) (case {^2 head case}))
                                        ((partitive yes)
                                         ({^ head case} objective)))))))
                              ((cat proper)
                               (np-type proper)
                               (syntax ((person third) (definite yes)))
                               (alt proper-type
                                    (:index cat)
                                    (((cat basic-proper)
                                      (describer none)
                                      (qualifier none)
                                      (classifier none)
                                      (alt basic-proper-determiner
                                           (((determiner none)
                                             (pattern (head)))
                                            ((determiner ((head-cat proper)))
                                             (pattern (determiner head)))))
                                      (head ((cat noun)
                                             (lex given)
                                             (number {^2 syntax number})
                                             (a-an {^2 syntax a-an}))))
                                     ((cat compound-proper)
                                      (classifier none)
                                      (head ((alt compound-proper-cat
                                                  (((cat #(under person-name)))
                                                   ((cat #(under team-name)))))
                                             (number {^2 number})))
                                      (animate yes)
                                      (alt compound-proper-determiner
                                           (((determiner
                                               ((head-cat proper)
                                                (alt compound-proper-head-premod
                                                     ((({^ describer} none)
                                                       (head-describer no))
                                                      ((head-describer
                                                         yes))))))
                                             (pattern
                                               (determiner
                                                 describer
                                                 head
                                                 qualifier)))
                                            ((determiner none)
                                             (pattern
                                               (describer head qualifier)))))
                                      (alt (((qualifier given)
                                             (qualifier
                                               ((cat clause)
                                                (synt-funct qualifier)
                                                (restrictive
                                                  ((alt (no #(under yes))))))))
                                            ((qualifier none))))))))))
                        (opt ((cardinal given)
                              (determiner any)
                              (determiner ((cardinal {^2 cardinal})))))
                        (opt ((ordinal given)
                              (determiner any)
                              (determiner ((ordinal {^2 ordinal})))))
                        (alt cardinal-number
                             (((cardinal ((value given)))
                               (control
                                 (and (number? @{^ cardinal value})
                                      (= @{^ cardinal value} 1)))
                               (syntax ((number singular))))
                              ((cardinal ((numeral ((value given)))))
                               (control
                                 (and (number? @{^ cardinal numeral value})
                                      (= @{^ cardinal numeral value} 1)))
                               (syntax ((number singular))))
                              ((cardinal ((value given)))
                               (control (number? @{^ cardinal value}))
                               (syntax ((number plural))))
                              ((cardinal ((numeral ((value given)))))
                               (control (number? @{^ cardinal numeral value}))
                               (syntax ((number plural))))
                              ((syntax ((number singular))))
                              ((syntax ((number #(under dual)))))
                              ((syntax ((number #(under plural)))))))
                        (alt fraction
                             (:index fraction)
                             (((fraction none))
                              ((fraction given)
                               (determiner
                                 ((pre-det ((type fraction)))
                                  (pre-det {^2 fraction}))))))
                        (alt multiplier
                             (:index multiplier)
                             (((multiplier none))
                              ((multiplier given)
                               (determiner
                                 ((pre-det ((type multiplier)))
                                  (pre-det {^2 multiplier}))))))
                        (opt det-distance
                             ((determiner ((distance {^2 syntax distance})))))
                        (alt possessor
                             (:index possessor)
                             (((possessor given)
                               (possessive yes)
                               (possessor ((syntax ((case possessive)))))
                               (opt ((determiner
                                       ((possessor {^2 possessor})
                                        (possessive yes))))))
                              ((possessor none) (possessive no))
                              ((possessor nil)
                               (cset ((- possessor)))
                               (possessive #(under yes)))))
                        (semantics
                          ((alt describer
                                (:demo "Are there describers?")
                                (((describer none))
                                 ((describer given)
                                  ({^ pattern} (dots describer dots head dots))
                                  (describer
                                    ((alt describer-cat
                                          (:index cat)
                                          (((cat adj))
                                           ((cat ap)
                                            (describer none)
                                            (qualifier none))
                                           ((cat list))
                                           ((cat verb)
                                            (ending past-participle)
                                            (modifier-type objective))
                                           ((cat verb)
                                            (ending present-participle)
                                            (modifier-type
                                              subjective)))))))))))
                        (semantics
                          ((alt classifier
                                (:demo "Is there a classifier?")
                                (((classifier none))
                                 ((classifier given)
                                  (classifier ((synt-funct classifier)))
                                  ({^ pattern} (dots classifier head dots))
                                  (classifier
                                    ((alt classifier-cat
                                          (:index cat)
                                          (((cat np-head))
                                           ((cat adj))
                                           ((cat ap))
                                           ((cat trivial-proper))
                                           ((cat np))
                                           ((cat score))
                                           ((cat #(under list)))
                                           ((cat #(under verb))
                                            (ending present-participle)
                                            (modifier-type
                                              subjective)))))))))))
                        (semantics
                          ((alt qualifier
                                (:demo "Is there a qualifier? Is it a PP or a clause?")
                                (((qualifier none))
                                 ((qualifier given)
                                  ({^ pattern} (dots head dots qualifier))
                                  (qualifier
                                    ((synt-funct qualifier)
                                     (alt qualifier-cat
                                          (:index cat)
                                          (((cat pp)
                                            (restrictive yes)
                                            (opt ((prep ((lex "of")))))
                                            (np ((syntax {^2 syntax})
                                                 (semantics {^2 semantics})
                                                 (lex {^2 lex}))))
                                           ((cat #(under list)))
                                           ((cat #(under ap)))
                                           ((cat #(under clause))
                                            (alt clausal-qualifier
                                                 (:index mood)
                                                 (((mood relative))
                                                  ((mood past-participle)
                                                   (subject none)
                                                   (binder none))
                                                  ((mood present-participle)
                                                   (subject none)
                                                   (binder none))
                                                  ((mood to-infinitive)
                                                   (binder none))
                                                  ((cat #(under clause))
                                                   (mood for-to-infinitive)
                                                   (binder none)))))))
                                     (alt qualifier-restrictive
                                          (:index restrictive)
                                          (((restrictive yes)
                                            (punctuation ((before none))))
                                           ((restrictive no)
                                            (punctuation
                                              ((before ",")
                                               (after ",")))))))))))))
                        (alt np-case
                             (:index (syntax case))
                             (:demo "Is this a possessive NP?")
                             (((syntax ((case subjective))))
                              ((syntax ((case given)))
                               (syntax ((case ((alt (objective reflexive)))))))
                              ((syntax ((case #(under possessive))))
                               (feature possessive))))))))
                ((gap #(under yes))
                 (alt type-of-np-gap
                      (:index cat)
                      (((cat #(under partitive)))
                       ((cat #(under trivial-proper)))
                       ((cat #(under measure)))
                       ((cat #(under date)))
                       ((cat #(under address)))
                       ((cat #(under np))
                        (syntax
                          ((fset (animate
                                   gender
                                   case
                                   definite
                                   person
                                   partitive
                                   number
                                   a-an
                                   distance
                                   countable))
                           (animate {^2 animate})
                           (number {^2 number})
                           (gender {^2 gender})
                           (case {^2 case})
                           (person {^2 person})
                           (definite {^2 definite})
                           (a-an {^2 a-an})
                           (partitive {^2 partitive})
                           (distance {^2 distance})
                           (countable {^2 countable})))
                        (index ((fset (concept
                                        animate
                                        gender
                                        person
                                        number
                                        reference-number
                                        denotation
                                        countable))
                                (concept {^2 concept})
                                (animate {^2 animate})
                                (number {^2 number})
                                (gender {^2 gender})
                                (person {^2 person})
                                (denotation {^2 denotation})
                                (reference-number {^2 reference-number})
                                (countable {^2 countable})))
                        (semantics
                          ((fset (index describer qualifier classifier))
                           (index ((fset (concept
                                           animate
                                           gender
                                           person
                                           number
                                           reference-number
                                           denotation
                                           countable))
                                   (concept {^3 concept})
                                   (animate {^3 animate})
                                   (number {^3 number})
                                   (gender {^3 gender})
                                   (person {^3 person})
                                   (denotation {^3 denotation})
                                   (reference-number {^3 reference-number})
                                   (countable {^3 countable})))
                           (describer {^2 describer})
                           (qualifier {^2 qualifier})
                           (classifier {^2 classifier})))
                        (reference
                          ((fset (type total
                                       selective
                                       possessive
                                       interrogative
                                       distance
                                       quantitative
                                       exact
                                       orientation
                                       evaluative
                                       status
                                       degree
                                       comparative
                                       superlative
                                       evaluation))
                           (type {^2 reference-type})
                           (status {^2 status})
                           (degree {^2 degree})
                           (total {^2 total})
                           (selective {^2 selective})
                           (possessive {^2 possessive})
                           (interrogative {^2 interrogative})
                           (distance {^2 distance})
                           (quantitative {^2 quantitative})
                           (exact {^2 exact})
                           (comparative {^2 comparative})
                           (superlative {^2 superlative})
                           (evaluation {^2 evaluation})
                           (orientation {^2 orientation})
                           (evaluative {^2 evaluative})))
                        (head ((lex {^2 lex})))
                        (determiner none)
                        (alt np-type
                             (:index cat)
                             (:demo "Is this a common noun, a pronoun or a proper noun?")
                             (((cat common)
                               (np-type common)
                               (alt common-determiner
                                    (((determiner ((head-cat common)))
                                      (determiner ((cat det)))
                                      (pattern (determiner dots)))
                                     ((determiner none))))
                               (head ((cat np-head)
                                      (synt-funct head)
                                      (a-an {^2 syntax a-an})
                                      (alt common-head
                                           (:index cat)
                                           (((lex given)
                                             (cat noun)
                                             (number {^2 syntax number}))
                                            ((gap given))
                                            ((cat #(under measure))
                                             ({^} ((alt measure-head-det
                                                        (:demo "Does an NP with a measure as head take a det?")
                                                        (((classifier given)
                                                          (determiner
                                                            ((head-cat
                                                               common))))
                                                         ((classifier none)
                                                          (possessor given)
                                                          (determiner
                                                            ((head-cat
                                                               common))))
                                                         ((classifier none)
                                                          (possessor none)
                                                          (determiner
                                                            none)))))))
                                            ((cat #(under partitive)))
                                            ((cat #(under noun-compound))
                                             (number {^2 syntax number}))
                                            ((complex given)
                                             (cat np-head)
                                             (number {^2 syntax number})
                                             (common ((cat noun))))))))
                               (person third)
                               (alt definite
                                    (:wait definite)
                                    (((definite no) (selective #(under yes)))
                                     ((total given))
                                     ((definite yes))
                                     ((definite #(under no)))))
                               (countable ((alt (yes #(under no))))))
                              ((cat pronoun)
                               (np-type pronoun)
                               (semantics ((classifier none)))
                               (alt pronoun-determiner
                                    (((determiner ((head-cat pronoun)))
                                      (pattern (determiner head dots)))
                                     ((determiner none)
                                      (pattern (head dots)))))
                               (cset ((- head)))
                               (head ((cat pronoun)
                                      (gender {^2 syntax gender})
                                      (number {^2 syntax number})
                                      (animate {^2 syntax animate})
                                      (pronoun-type {^2 pronoun-type})
                                      (distance {^2 syntax distance})
                                      (person {^2 syntax person})
                                      (restrictive {^2 restrictive})))
                               (pattern (determiner head dots))
                               (alt pronoun-type
                                    (:index cat)
                                    (:demo "Is this a personal, demonstrative, question or quantified pronoun?")
                                    (((cat personal-pronoun)
                                      (np-type personal-pronoun)
                                      (head ((pronoun-type personal)))
                                      (syntax
                                        ((alt (:index person)
                                              (:wait person)
                                              (((person third))
                                               ((person #(under first))
                                                (animate yes))
                                               ((person #(under second))
                                                (animate yes))))
                                         (alt gender
                                              (:index gender)
                                              (((gender neuter) (animate no))
                                               ((gender masculine)
                                                (animate yes))
                                               ((gender #(under feminine))
                                                (animate yes))))))
                                      (semantics ((describer none))))
                                     ((cat demonstrative-pronoun)
                                      (np-type demonstrative-pronoun)
                                      (head ((pronoun-type demonstrative)))
                                      (determiner ((distance none)))
                                      (syntax
                                        ((definite yes)
                                         (person third)
                                         (distance
                                           ((alt (far #(under near)))))))
                                      (semantics ((describer none))))
                                     ((cat relative-pronoun)
                                      (np-type relative-pronoun)
                                      (determiner ((distance none)))
                                      (head ((pronoun-type relative)))
                                      (syntax ((person third))))
                                     ((cat question-pronoun)
                                      (np-type question-pronoun)
                                      (determiner ((distance none)))
                                      (head ((pronoun-type question)))
                                      (syntax ((person third)))
                                      (semantics ((describer none))))
                                     ((cat quantified-pronoun)
                                      (np-type quantified-pronoun)
                                      (head ((pronoun-type quantified)))
                                      (syntax ((person third) (definite no)))
                                      (alt (((semantics ((describer none))))
                                            ((semantics ((describer given)))
                                             (pattern
                                               (head describer dots))))))))
                               (syntax
                                 ((alt pronoun-case
                                       (:demo "Is the pronoun subject, object, possessive ~
                            or reflexive?")
                                       (((case subjective))
                                        ((case given)
                                         (case ((alt (objective
                                                       possessive
                                                       reflexive)))))))))
                               (syntax
                                 ((alt partitive-case
                                       (:index partitive)
                                       (:wait partitive)
                                       (((partitive no) (case {^2 head case}))
                                        ((partitive yes)
                                         ({^ head case} objective)))))))
                              ((cat proper)
                               (np-type proper)
                               (syntax ((person third) (definite yes)))
                               (alt proper-type
                                    (:index cat)
                                    (((cat basic-proper)
                                      (describer none)
                                      (qualifier none)
                                      (classifier none)
                                      (alt basic-proper-determiner
                                           (((determiner none)
                                             (pattern (head)))
                                            ((determiner ((head-cat proper)))
                                             (pattern (determiner head)))))
                                      (head ((cat noun)
                                             (lex given)
                                             (number {^2 syntax number})
                                             (a-an {^2 syntax a-an}))))
                                     ((cat compound-proper)
                                      (classifier none)
                                      (head ((alt compound-proper-cat
                                                  (((cat #(under person-name)))
                                                   ((cat #(under team-name)))))
                                             (number {^2 number})))
                                      (animate yes)
                                      (alt compound-proper-determiner
                                           (((determiner
                                               ((head-cat proper)
                                                (alt compound-proper-head-premod
                                                     ((({^ describer} none)
                                                       (head-describer no))
                                                      ((head-describer
                                                         yes))))))
                                             (pattern
                                               (determiner
                                                 describer
                                                 head
                                                 qualifier)))
                                            ((determiner none)
                                             (pattern
                                               (describer head qualifier)))))
                                      (alt (((qualifier given)
                                             (qualifier
                                               ((cat clause)
                                                (synt-funct qualifier)
                                                (restrictive
                                                  ((alt (no #(under yes))))))))
                                            ((qualifier none))))))))))
                        (opt ((cardinal given)
                              (determiner any)
                              (determiner ((cardinal {^2 cardinal})))))
                        (opt ((ordinal given)
                              (determiner any)
                              (determiner ((ordinal {^2 ordinal})))))
                        (alt cardinal-number
                             (((cardinal ((value given)))
                               (control
                                 (and (number? @{^ cardinal value})
                                      (= @{^ cardinal value} 1)))
                               (syntax ((number singular))))
                              ((cardinal ((numeral ((value given)))))
                               (control
                                 (and (number? @{^ cardinal numeral value})
                                      (= @{^ cardinal numeral value} 1)))
                               (syntax ((number singular))))
                              ((cardinal ((value given)))
                               (control (number? @{^ cardinal value}))
                               (syntax ((number plural))))
                              ((cardinal ((numeral ((value given)))))
                               (control (number? @{^ cardinal numeral value}))
                               (syntax ((number plural))))
                              ((syntax ((number singular))))
                              ((syntax ((number #(under dual)))))
                              ((syntax ((number #(under plural))))))))))))))
         ((cat np-head)
          (complex none)
          (alt np-head
               (((cat noun) (generic-cat noun))
                ((cat #(under noun-compound))
                 (pattern (classifier head))
                 (classifier
                   ((synt-funct classifier)
                    (alt (((cat noun))
                          ((cat verb)
                           (ending
                             ((alt (present-participle past-participle)))))
                          ((cat adj))
                          ((cat ap))
                          ((cat measure))
                          ((cat list))
                          ((cat noun-compound))))))
                 (head ((alt (((cat noun) (number {^2 number}))
                              ((cat noun-compound) (number {^2 number})))))))
                ((cat #(under measure))
                 (quantity
                   ((alt quantity-type
                         (((cat cardinal))
                          ((cat ordinal))
                          ((cat compound-cardinal))
                          ((cat compound-ordinal))
                          ((cat fraction))))))
                 (unit ((alt (((cat noun)) ((cat noun-compound))))))
                 (alt (((qualifier none) (pattern (quantity unit dots)))
                       ((qualifier ((cat pp) (synt-funct qualifier)))
                        (pattern (quantity unit dots qualifier)))))
                 (opt ((alt (((quantity
                                ((cat cardinal)
                                 (value given)
                                 (control
                                   (and (number? @{^ value})
                                        (not (= @{^ value} 1))))))
                              (number plural))
                             ((quantity
                                ((cat compound-cardinal)
                                 (numeral ((value given)))
                                 (control
                                   (and (number? @{^ numeral value})
                                        (not (= @{^ numeral value} 1))))))
                              (number plural))))))
                 (alt measure-unit-number
                      (((synt-funct
                          ((alt np-functions
                                (head #(under subject)
                                      #(under object)
                                      #(under subj-comp)
                                      #(under iobject)
                                      #(under dative)
                                      #(under obj-comp)
                                      #(under by-obj)
                                      #(under pred-adjunct)
                                      #(under sent-adjunct)
                                      #(under disjunct)))))
                        (unit ((number {^2 number}))))
                       ((synt-funct #(under classifier))
                        (unit ((number singular)))))))
                ((cat #(under partitive))
                 (pattern (all part prep part-of))
                 (alt all-partitive
                      (:index all)
                      (((all none) (total none))
                       ((total +) (all ((cat phrase) (lex "all"))))))
                 (prep ((cat prep) (opt ((lex "of")))))
                 (part ((alt part-cat
                             (:index cat)
                             (((cat cardinal))
                              ((cat compound-cardinal))
                              ((cat ordinal))
                              ((cat compound-ordinal))
                              ((cat common)
                               (alt (((head given))
                                     ((lex given))
                                     ((head ((lex {^3 part-of head lex})
                                             (gap yes)))))))
                              ((cat measure))
                              ((cat fraction))))))
                 (part-of
                   ((alt part-of-cat
                         (:index cat)
                         (((cat common)) ((cat measure))))))
                 (synt-funct
                   ((alt np-functions
                         (head #(under subject)
                               #(under object)
                               #(under subj-comp)
                               #(under iobject)
                               #(under dative)
                               #(under obj-comp)
                               #(under by-obj)
                               #(under pred-adjunct)
                               #(under sent-adjunct)
                               #(under disjunct)))))
                 (opt ((total #(under +))
                       (part ((value given)
                              (control
                                (and (number? @{^ value})
                                     (not (= @{^ value} 1))))))
                       (part-of
                         ((cat ((alt (#(under common) #(under measure)))))
                          (number plural))))))
                ((cat #(under person-name))
                 (pattern
                   (title first-name
                          middle-name
                          nickname
                          last-name
                          dynasty))
                 (alt person-name-synt-funct
                      (((synt-funct #(under head)))
                       ((synt-funct none))))
                 (alt person-name-dynasty
                      (((dynasty given)
                        (dynasty ((feature {^2 feature})))
                        (dynasty
                          ((alt (((cat #(under ordinal)) (digit roman))
                                 ((father no) (cat phrase) (lex "Jr."))
                                 ((father yes) (cat phrase) (lex "Sr.")))))))
                       ((dynasty none))))
                 (alt person-name-pattern
                      (((nickname none)
                        (middle-name none)
                        (opt ((title ((alt (((lex given) (cat phrase))
                                            ((cat #(under list)))))))))
                        (alt (((last-name
                                 ((lex given)
                                  (cat noun)
                                  (feature {^2 feature})))
                               (opt ((first-name ((lex given) (cat noun))))))
                              ((last-name ((gap yes)))
                               (opt ((first-name ((lex given) (cat noun))))))
                              ((first-name
                                 ((lex given)
                                  (cat noun)
                                  (feature {^2 feature})))))))
                       ((nickname ((lex given) (cat noun)))
                        (middle-name none)
                        (dynasty none)
                        (title none)
                        (opt ((first-name ((lex given) (cat noun)))))
                        (alt (((last-name
                                 ((lex given)
                                  (cat noun)
                                  (feature {^2 feature}))))
                              ((last-name ((gap yes))))
                              ((first-name none)
                               (nickname ((feature {^2 feature})))))))
                       ((middle-name ((lex given) (cat noun)))
                        (first-name ((lex given) (cat noun)))
                        (last-name
                          ((lex given) (cat noun) (feature {^2 feature})))
                        (nickname none)
                        (opt ((title ((alt (((lex given) (cat phrase))
                                            ((cat #(under list))
                                             (common ((cat phrase))))))))))))))
                ((cat #(under team-name))
                 (pattern (home franchise))
                 (alt (((synt-funct #(under head)))
                       ((synt-funct none))))
                 (alt (((franchise given)
                        (franchise
                          ((cat noun)
                           (number {^2 number})
                           (feature {^2 feature})))
                        ({^ determiner} any)
                        (alt (((home given) (home ((cat noun))))
                              ((home none)))))
                       ((home given)
                        (home ((cat noun) (feature {^2 feature}))))))))))
         ((cat simple-ap)
          (complex none)
          (generic-cat ap)
          (head ((cat adj)
                 (concept {^ ^ concept})
                 (polarity {^ ^ polarity})
                 (comparative {^ ^ comparative})
                 (superlative {^ ^ superlative})
                 (inflected {^ ^ inflected})
                 (lex {^ ^ lex})))
          (alt (((comparative no) (superlative no))
                ((comparative yes)
                 (superlative no)
                 (alt (((inflected no)
                        (intensifier ((cat phrase) (lex "more"))))
                       ((inflected yes)))))
                ((superlative yes)
                 (comparative no)
                 (alt (((inflected no)
                        (intensifier ((cat phrase) (lex "most"))))
                       ((inflected yes)))))))
          (alt (((classifier none))
                ((classifier given)
                 (superlative no)
                 (classifier
                   ((cat ((alt (adj #(under np-head)))))
                    (synt-funct classifier))))))
          (alt (((qualifier none))
                ((qualifier given)
                 (qualifier
                   ((alt adj-qualifier-cat
                         (((cat pp))
                          ((cat clause)
                           (mood ((alt (present-participle
                                         to-infinitive
                                         bound-nominal-declarative))))))))))))
          (alt (((modifier none))
                ((modifier given) (modifier ((cat adv))))))
          (pattern
            (modifier classifier intensifier head qualifier)))
         ((cat simple-pp)
          (complex none)
          (generic-cat pp)
          (pattern (prep np))
          (prep ((cat prep) (lex given)))
          (np ((alt (((cat ((alt (np #(under date)))))
                      (case objective))
                     ((cat #(under date)))
                     ((cat #(under clause)) (mood present-participle)))))))
         ((cat det)
          (pattern (dots det dots deictic2 ordinal dots))
          (cset ((- deictic2 quantifier)))
          (complex none)
          (generic-cat det)
          (alt quantitative
               (:index quantitative)
               (((quantitative no)
                 (exact none)
                 (orientation none)
                 (comparative none)
                 (superlative none)
                 (evaluative none)
                 (quantifier none)
                 (cardinal none))
                ((quantitative yes)
                 (alt quant-yes
                      (:index exact)
                      (((exact yes) (cardinal given) (quantifier none))
                       ((exact no)
                        (cardinal none)
                        (quantifier ((cat phrase)))))))))
          (alt pre-det-total
               (:index total)
               (((total #(under +))
                 (alt (((number plural)) ((countable no))))
                 (total-realized pre-det)
                 (pre-det ((type total))))
                ((total #(under +))
                 (number singular)
                 (countable yes)
                 (total-realized det))
                ((total #(under -))
                 (total-realized det)
                 (pre-det none))
                ((total none) (total-realized none))))
          (alt pre-det
               (((pre-det none))
                ((pre-det given)
                 (alt pre-det1
                      (:index (pre-det type))
                      (((pre-det ((type total)))
                        (cset ((- pre-det of)))
                        (pre-det ((cat article)))
                        (alt (((number #(under dual))
                               (countable yes)
                               (quantifier none)
                               (pre-det ((lex "both"))))
                              ((number plural)
                               (countable yes)
                               (pre-det ((lex "all"))))
                              ((number singular)
                               (countable yes)
                               (pre-det ((lex "all")))
                               (definite yes))
                              ((countable no) (pre-det ((lex "all"))))))
                        (alt pre-det-total-position
                             (((head-cat pronoun)
                               (ordinal none)
                               (cardinal none)
                               (alt pre-det-post-head
                                    (:index partitive)
                                    (((pattern (det dots))
                                      (partitive no)
                                      ({^ pattern}
                                          (determiner
                                            head
                                            {^
                                            determiner
                                            pre-det}
                                            dots)))
                                     ((of ((cat prep) (lex "of")))
                                      (partitive yes)
                                      (cset ((- of)))
                                      (pattern (pre-det of det dots))
                                      (deictic2 none)))))
                              ((head-cat ((alt (common proper))))
                               (alt (((alt (((quantifier given))
                                            ((cardinal given))
                                            ((partitive #(under yes)))))
                                      (of ((cat prep) (lex "of")))
                                      (partitive yes)
                                      (cset ((- of)))
                                      (pattern (pre-det of det dots)))
                                     ((quantifier none)
                                      (cardinal none)
                                      (pattern (pre-det det dots)))))))))
                       ((pre-det ((type multiplier)))
                        (pattern (pre-det dots det dots))
                        (alt (((countable yes) (number plural))
                              ((countable no))
                              ((countable yes)
                               (number singular)
                               (head-denotation quantity))))
                        (definite yes)
                        (alt (((pre-det ((value 1) (cat phrase) (lex "once"))))
                              ((pre-det
                                 ((value 2)
                                  (cat phrase)
                                  (lex ((ralt ("double" "twice")))))))
                              ((pre-det ((control (number? @{^ value}))))
                               (times ((cat phrase) (lex "times")))
                               (pre-det ((cat cardinal)))
                               (cset ((- times)))
                               (pattern (pre-det times det dots))))))
                       ((pre-det ((type fraction) (cat fraction)))
                        (alt pre-det-fraction
                             (((partitive yes)
                               (of ((cat prep) (lex "of")))
                               (cset ((- of)))
                               (pattern (pre-det of det dots)))
                              ((partitive no)
                               (pattern (pre-det det dots)))))))))))
          (alt deictic2
               (((status none) (deictic2 none))
                ((control (string? @{^ status}))
                 (deictic2 ((cat adj) (lex {^2 status}))))
                ((status given)
                 (deictic2
                   ((cat adj)
                    (type {^ ^ status})
                    (alt (((lex given))
                          ((type same) (lex ((ralt ("same" "identical")))))
                          ((type different)
                           (lex ((ralt ("other" "different")))))
                          ((type mentioned)
                           (lex ((ralt ("given" "above" "aforementioned")))))
                          ((type specific)
                           (lex ((ralt ("particular"
                                        "certain"
                                        "specific"
                                        "original"
                                        "special")))))
                          ((type usual)
                           (lex ((ralt ("usual"
                                        "well-known"
                                        "normal"
                                        "typical"
                                        "habitual"
                                        "expected")))))
                          ((type entire)
                           (lex ((ralt ("entire" "complete" "whole"))))))))))))
          (alt ordinal
               (((ordinal none))
                ((ordinal given)
                 (ordinal
                   ((cat ((alt (ordinal compound-ordinal))))))
                 (definite yes)
                 (alt (((ordinal ((value ((alt (1 + last <>))))))
                        (number plural)
                        (countable yes))
                       ((cardinal none)
                        (quantifier none)
                        (number singular)
                        (countable yes)))))))
          (alt cardinal-quantifier
               (((cardinal none))
                ((cardinal given)
                 (quantifier none)
                 (pattern (dots det dots cardinal))
                 (cardinal
                   ((cat ((alt (cardinal compound-cardinal)))))))))
          (alt quantifier
               (((quantifier none))
                ((quantifier any)
                 (cardinal none)
                 (quantifier
                   ((cat phrase)
                    (countable {^ ^ countable})
                    (orientation {^ ^ orientation})
                    (degree {^ ^ degree})
                    (partitive {^ ^ partitive})
                    (comparative {^ ^ comparative})
                    (superlative {^ ^ superlative})
                    (evaluative {^ ^ evaluative})
                    (evaluation {^ ^ evaluation})))
                 (alt quantifier1
                      (:index countable)
                      (:order :random)
                      (((countable yes)
                        (number plural)
                        (quantifier
                          ((alt quant-count-plural
                                (:index orientation)
                                (((orientation +)
                                  (alt quant-count-plural-pos
                                       (:index system)
                                       (((system closed)
                                         (alt quant-cppos-eval
                                              (:index evaluative)
                                              (((evaluative no)
                                                (evaluation none)
                                                (alt quant-cppos-comp
                                                     (:index comparative)
                                                     (((comparative no)
                                                       (superlative no)
                                                       (alt ((({^ definite}
                                                                  yes)
                                                              (degree
                                                                #(under +))
                                                              (lex ((ralt ("many"
                                                                           "several")))))
                                                             (({^ definite} no)
                                                              ({^ full-quantifier}
                                                                  yes)
                                                              (alt quant-cppos-degree
                                                                   (:index
                                                                     degree)
                                                                   (((degree
                                                                       #(under
                                                                         +))
                                                                     (lex ((ralt ("a great many"
                                                                                  "a good many")))))
                                                                    ((degree
                                                                       #(under
                                                                         -))
                                                                     (lex "a few")))))
                                                             (({^ definite} no)
                                                              ({^ full-quantifier}
                                                                  indef)
                                                              (degree
                                                                #(under +))
                                                              (lex ((ralt ("many"
                                                                           "several"))))))))
                                                      ((comparative yes)
                                                       (superlative no)
                                                       ({^ pre-det} none)
                                                       ({^ distance} none)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "more"))
                                                      ((superlative yes)
                                                       (comparative no)
                                                       (degree +)
                                                       ({^ pre-det} none)
                                                       ({^ distance} none)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "most")))))
                                               ((evaluative #(under yes))
                                                (alt quant-cppos-eval-dir
                                                     (:index evaluation)
                                                     (((evaluation +)
                                                       ({^ definite} no)
                                                       ({^ full-quantifier}
                                                           yes)
                                                       (lex "enough"))
                                                      ((evaluation -)
                                                       (degree +)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "too many")))))))
                                         (alt quant-partitive
                                              (:index partitive)
                                              (((partitive yes)
                                                ({^ head-cat} pronoun)
                                                ({^ interrogative} no)
                                                ({^ pre-det} none)
                                                (pattern (quant-head of))
                                                (quant-head
                                                  ((lex {^ ^ lex})
                                                   (cat article)))
                                                (of ((cat prep) (lex "of")))
                                                (cset ((- quant-head of))))
                                               ((partitive no)
                                                ({^ head-cat}
                                                    ((alt (common
                                                            proper))))))))
                                        ((system open)
                                         (partitive yes)
                                         (interrogative no)
                                         (evaluative no)
                                         (evaluation none)
                                         (superlative no)
                                         (comparative no)
                                         (degree +)
                                         (pattern (quant-mod quant-head of))
                                         (cset ((- quant-mod quant-head of)))
                                         (quant-head
                                           ((cat noun)
                                            (lex ((alt (given "number"))))))
                                         (quant-mod
                                           ((cat adj)
                                            (lex ((alt (given ((ralt ("large"
                                                                      "great"
                                                                      "good")))))))))
                                         ({^ head-case} objective)
                                         (of ((cat prep) (lex "of")))))))
                                 ((orientation #(under -))
                                  (alt quant-count-plural-neg
                                       (:index system)
                                       (((system closed)
                                         (alt quant-cpneg-eval
                                              (:index evaluative)
                                              (((evaluative no)
                                                (evaluation none)
                                                (alt quant-cpneg-comp
                                                     (:index comparative)
                                                     (((comparative no)
                                                       (superlative no)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "few"))
                                                      ((comparative yes)
                                                       (superlative no)
                                                       ({^ pre-det} none)
                                                       ({^ distance} none)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "fewer"))
                                                      ((superlative yes)
                                                       (comparative no)
                                                       ({^ pre-det} none)
                                                       ({^ definite} yes)
                                                       ({^ distance} none)
                                                       (lex "fewest")))))
                                               ((evaluative #(under yes))
                                                (alt quant-cpneg-eval-dir
                                                     (:index evaluation)
                                                     (((evaluation +)
                                                       ({^ definite} no)
                                                       ({^ full-quantifier}
                                                           yes)
                                                       (lex "enough"))
                                                      ((evaluation -)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "too few")))))))
                                         (alt quant-partitive
                                              (:index partitive)
                                              (((partitive yes)
                                                ({^ head-cat} pronoun)
                                                ({^ interrogative} no)
                                                ({^ pre-det} none)
                                                (pattern (quant-head of))
                                                (quant-head
                                                  ((lex {^ ^ lex})
                                                   (cat article)))
                                                (of ((cat prep) (lex "of")))
                                                (cset ((- quant-head of))))
                                               ((partitive no)
                                                ({^ head-cat}
                                                    ((alt (common
                                                            proper))))))))
                                        ((system open)
                                         (evaluative no)
                                         (evaluation none)
                                         (superlative no)
                                         (comparative no)
                                         (pattern (quant-mod quant-head of))
                                         (cset ((- quant-mod quant-head of)))
                                         (quant-head
                                           ((cat noun) (lex "number")))
                                         (quant-mod ((cat adj)))
                                         (alt (((degree none)
                                                (quant-mod ((lex "small"))))
                                               ((degree #(under +))
                                                (quant-mod ((lex "tiny"))))
                                               ((quant-mod ((lex given))))))
                                         (of ((cat prep) (lex "of"))))))))))))
                       ((countable #(under no))
                        (quantifier
                          ((alt quant-mass
                                (:index system)
                                (((system closed)
                                  (alt quant-mass-closed-eval
                                       (:index evaluative)
                                       (((evaluative no)
                                         (evaluation none)
                                         (alt quant-mass-closed-comp
                                              (:index comparative)
                                              (((comparative no)
                                                (superlative no)
                                                ({^ ordinal} none)
                                                (alt quant-mass-closed1
                                                     (:index orientation)
                                                     (((orientation +)
                                                       ({^ definite} no)
                                                       ({^ full-quantifier}
                                                           yes)
                                                       (alt quant-mass+
                                                            (:index degree)
                                                            (((degree none)
                                                              (lex "some"))
                                                             ((degree
                                                                #(under +))
                                                              (lex "much"))
                                                             ((degree
                                                                #(under -))
                                                              (lex "a little")))))
                                                      ((orientation #(under -))
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "little")))))
                                               ((comparative yes)
                                                (superlative no)
                                                ({^ pre-det} none)
                                                ({^ ordinal} none)
                                                ({^ definite} no)
                                                (alt quant-mass-closed2
                                                     (:index orientation)
                                                     (((orientation +)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "more"))
                                                      ((orientation #(under -))
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "less")))))
                                               ((superlative yes)
                                                (comparative no)
                                                ({^ pre-det} none)
                                                ({^ ordinal} none)
                                                ({^ full-quantifier} indef)
                                                (degree +)
                                                (alt quant-mass-closed3
                                                     (:index orientation)
                                                     (((orientation +)
                                                       (lex "most"))
                                                      ((orientation #(under -))
                                                       (lex "least"))))))))
                                        ((evaluative #(under yes))
                                         (alt quant-mass-eval-dir
                                              (:index evaluation)
                                              (((evaluation +)
                                                ({^ full-quantifier} yes)
                                                (lex "enough"))
                                               ((evaluation -)
                                                (alt quant-mass-eval-neg
                                                     (:index orientation)
                                                     (((orientation +)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "too much"))
                                                      ((orientation -)
                                                       ({^ full-quantifier}
                                                           indef)
                                                       (lex "too little"))))))))))
                                  (alt quant-partitive
                                       (:index partitive)
                                       (((partitive yes)
                                         ({^ head-cat} pronoun)
                                         ({^ interrogative} no)
                                         ({^ pre-det} none)
                                         (pattern (quant-head of))
                                         (quant-head
                                           ((lex {^ ^ lex}) (cat article)))
                                         (of ((cat prep) (lex "of")))
                                         (cset ((- quant-head of))))
                                        ((partitive no)
                                         ({^ head-cat}
                                             ((alt (common proper))))))))
                                 ((system open)
                                  (evaluative no)
                                  (evaluation none)
                                  (superlative no)
                                  (comparative no)
                                  (degree +)
                                  ({^ partitive} yes)
                                  (of ((cat prep) (lex "of")))
                                  (pattern (quant-mod quant-head of))
                                  (cset ((- quant-mod quant-head of)))
                                  (alt quant-mass-open
                                       (:index orientation)
                                       (((orientation +)
                                         ({^ full-quantifier} yes)
                                         (quant-head ((cat noun) (lex "deal")))
                                         ({^ definite} no)
                                         (quant-mod
                                           ((cat adj)
                                            (lex ((alt (given ((ralt ("a great"
                                                                      "a good"))))))))))
                                        ((quant-head
                                           ((cat noun)
                                            (lex ((ralt ("quantity"
                                                         "amount"))))))
                                         (alt quant-mass-open-partitive
                                              (:index orientation)
                                              (((orientation +)
                                                (quant-mod
                                                  ((cat adj)
                                                   (lex ((alt (given ((ralt ("large"
                                                                             "great"
                                                                             "good"))))))))))
                                               ((orientation #(under -))
                                                (quant-mod
                                                  ((cat adj)
                                                   (lex "small")))))))))))))))
                       ((definite no)
                        (alt (((number plural)) ((countable #(under no)))))
                        (pre-det none)
                        (ordinal none)
                        (evaluative no)
                        (evaluation none)
                        (partitive yes)
                        (degree #(under +))
                        (orientation +)
                        (full-quantifier yes)
                        (quantifier
                          ((system open)
                           (orientation +)
                           (pattern (quant-head of))
                           (cset ((- quant-head of)))
                           (quant-head
                             ((cat phrase)
                              (lex ((ralt ("a lot" "lots" "plenty"))))))
                           (of ((cat prep) (lex "of"))))))))
                 (pattern (dots det dots quantifier)))))
          (alt det-type
               (:index cat)
               (:demo "Is this a demonstrative, possessive or article determiner?")
               (((cat article-det)
                 (alt (((total none))
                       ((total-realized #(under pre-det)))))
                 (selective none)
                 (distance none)
                 (interrogative no)
                 (possessive no)
                 (det ((cat article)))
                 (alt article-det
                      (:demo "Choose between A, THE and nothing")
                      (((definite yes)
                        (alt article-det-definite
                             (((head-denotation #(under zero-article-thing))
                               (det ((lex ""))))
                              ((head-cat proper)
                               (alt number-proper
                                    (:index number)
                                    (((number singular)
                                      (alt article-det-describer
                                           (((alt head-describer
                                                  (((head-describer
                                                      #(under yes))
                                                    (det ((lex "the"))))
                                                   ((det ((lex ""))))))))))
                                     ((number plural)
                                      (full-quantifier
                                        ((alt (none #(under indef)))))
                                      (det ((lex "the")))))))
                              ((head-cat pronoun)
                               (alt (((quantifier given)
                                      (full-quantifier
                                        ((alt (none #(under indef)))))
                                      (det ((lex "the"))))
                                     ((quantifier none) (det ((lex ""))))
                                     ((quantifier given)
                                      (full-quantifier #(under yes))
                                      (det ((lex "")))))))
                              ((countable #(under no))
                               (alt (((pre-det ((type #(under multiplier))))
                                      (det ((lex "the"))))
                                     ((pre-det ((type #(under fraction))))
                                      (det ((lex "the"))))
                                     ((det ((lex "")))))))
                              ((head-cat common)
                               (countable yes)
                               (head-denotation article-thing)
                               (full-quantifier ((alt (none #(under indef)))))
                               (det ((lex "the"))))
                              ((full-quantifier #(under yes))
                               (det ((lex "")))))))
                       ((definite #(under no))
                        (countable yes)
                        (alt article-det-indefinite
                             (((full-quantifier
                                 ((alt (#(under yes) #(under indef)))))
                               (det ((lex ""))))
                              ((number singular)
                               (full-quantifier none)
                               (cardinal none)
                               (det ((lex "a"))))
                              ((partitive #(under yes))
                               (full-quantifier none)
                               (cardinal none)
                               (det ((lex "a"))))
                              ((cardinal given)
                               (number singular)
                               (det ((lex ""))))
                              ((number #(under plural))
                               (partitive no)
                               (det ((lex "")))))))
                       ((countable #(under no))
                        (definite no)
                        (alt partitive-mass
                             (:index partitive)
                             (((partitive #(under yes))
                               (full-quantifier none)
                               (alt (((head-cat ((alt (common proper)))))
                                     ((head-cat pronoun) (quantifier given))))
                               (det ((lex "a"))))
                              ((full-quantifier
                                 ((alt (#(under yes) #(under indef)))))
                               (det ((lex ""))))
                              ((partitive no) (det ((lex ""))))))))))
                ((cat possessive-det)
                 (possessive #(under yes))
                 (definite yes)
                 (total none)
                 (selective none)
                 (interrogative no)
                 (distance none)
                 (reference specific)
                 (possessor {^ det})
                 (alt possessive-det
                      (((possessor ((cat #(under relative-pronoun))))
                        (cset ((- possessor det)))
                        (possessor ((lex "whose"))))
                       ((cset ((- possessor det)))
                        (possessor
                          ((cat #(under pronoun))
                           (alt (:index person)
                                (((person #(under first))
                                  (alt (:index number)
                                       (((number singular) (lex "my"))
                                        ((number plural) (lex "our")))))
                                 ((person #(under second)) (lex "your"))
                                 ((person third)
                                  (alt poss-pron-num
                                       (:index number)
                                       (((number singular)
                                         (alt (:index gender)
                                              (((gender #(under masculine))
                                                (lex "his"))
                                               ((gender #(under feminine))
                                                (lex "her"))
                                               ((gender neuter) (lex "its")))))
                                        ((number #(under plural))
                                         (lex "their"))))))))))
                       ((possessor
                          ((cat ((alt (common proper))))
                           (punctuation ((after "*apostrophe*")))
                           (syntax ((case possessive)))))))))
                ((cat question-det)
                 (interrogative #(under yes))
                 (total none)
                 (distance none)
                 (alt question-det
                      (:index possessive)
                      (((possessive no)
                        (selective yes)
                        (det ((cat article) (lex "which"))))
                       ((possessive no)
                        (selective no)
                        (det ((cat article) (lex "what"))))
                       ((possessive yes)
                        (definite yes)
                        (alt (((possessor none))
                              ((possessor ((cat #(under pronoun)))))))
                        (cset ((- possessor)))
                        (det ((cat article) (lex "whose"))))
                       ((possessive yes)
                        (definite yes)
                        (possessor given)
                        (det {^ possessor})
                        (possessor
                          ((cat ((alt (common proper))))
                           (syntax ((case possessive)))
                           (punctuation ((after "*apostrophe*")))
                           (cset ((- determiner)))
                           (determiner
                             ((det ((lex "which") (cat article)))
                              (pattern (det dots))
                              (possessive no)
                              (interrogative yes)
                              (selective yes)))))))))
                ((cat demonstrative-det)
                 (definite yes)
                 (total none)
                 (selective none)
                 (interrogative no)
                 (possessive no)
                 (distance given)
                 (reference specific)
                 (det ((cat article)))
                 (alt demonstrative-det
                      (:index distance)
                      (:demo "Is this a reference to a near or to a far object?")
                      (((distance near)
                        (alt (:index number)
                             (((number singular) (det ((lex "this"))))
                              ((partitive #(under yes)) (det ((lex "this"))))
                              ((number plural)
                               (partitive no)
                               (det ((lex "these")))))))
                       ((distance #(under far))
                        (alt (:index number)
                             (((number singular) (det ((lex "that"))))
                              ((partitive #(under yes)) (det ((lex "that"))))
                              ((number plural)
                               (partitive no)
                               (det ((lex "those"))))))))))
                ((cat quantifier-det)
                 (interrogative no)
                 (distance none)
                 (possessive no)
                 (definite no)
                 (reference non-specific)
                 (det ((cat article)))
                 (alt quantifier-det
                      (:index total)
                      (((total +)
                        (total-realized det)
                        (countable yes)
                        (alt quant-total-number+
                             (:index number)
                             (((number singular)
                               (reference-number plural)
                               (det ((lex ((alt ("each" "every")))))))
                              ((number #(under dual))
                               (quantifier none)
                               (det ((lex "both"))))
                              ((number plural) (det ((lex "all")))))))
                       ((total #(under -))
                        (total-realized det)
                        (alt quant-total-number-
                             (:index number)
                             (((reference-number #(under dual))
                               (number singular)
                               (det ((lex "neither"))))
                              ((number singular) (det ((lex "no"))))
                              ((number plural) (det ((lex "no")))))))
                       ((total given)
                        (total-realized pre-det)
                        (det ((lex ""))))
                       ((total none)
                        (alt quant-partial
                             (:index selective)
                             (((selective yes)
                               (reference-number plural)
                               (countable yes)
                               (alt quant-partial-sel
                                    (:index reference-number)
                                    (((number singular)
                                      (reference-number #(under dual))
                                      (countable yes)
                                      (det ((lex "either"))))
                                     ((number singular) (det ((lex "one"))))
                                     ((reference-number plural)
                                      (det ((lex ((alt ("some" "any"))))))))))
                              ((selective no)
                               (alt quant-partial-non-sel
                                    (:index countable)
                                    (((countable yes)
                                      (number plural)
                                      (evaluative #(under yes))
                                      (det ((lex "enough"))))
                                     ((countable yes)
                                      (number singular)
                                      (full-quantifier none)
                                      (head-cat ((alt (common proper))))
                                      (partitive no)
                                      (det ((lex "a"))))
                                     ((countable #(under no))
                                      (evaluative #(under yes))
                                      (det ((lex "enough"))))
                                     ((countable #(under no))
                                      (degree +)
                                      (evaluative no)
                                      (det ((lex "much"))))
                                     ((countable #(under no))
                                      (det ((lex "some"))))))))))))
                 (alt quant-det-partitive
                      (:index partitive)
                      (((partitive no)
                        (head-cat ((alt (common proper))))
                        (quantifier none))
                       ((partitive yes)
                        (head-cat pronoun)
                        (countable no)
                        (of ((cat prep) (lex "of")))
                        (pattern (dots det of dots))
                        (cset ((- of))))))))))
         ((cat fraction)
          (control (number? @{^ num}))
          (control (number? @{^ den}))
          (digit ((alt (no yes)))))
         ((cat list)
          (elements {^ distinct})
          (cset ((- semr kind)))
          (alt list
               (:demo "How many elements are there in the list?")
               (((elements none))
                ((elements ((car given) (cdr none)))
                 (first {^ elements car})
                 (cset (first))
                 (pattern (first)))
                ((first {^ elements car})
                 (first given)
                 (rest ((cat list)
                        (elements {^ ^ elements cdr})
                        (elements given)))
                 (cset (first rest))
                 (pattern (first rest))))))
         ((cat #(under complex))
          (distinct given)
          (alt conj-type
               (:index complex)
               (((complex conjunction)
                 (conjunction ((cat conj))))
                ((complex apposition)
                 (restrictive ((alt (no yes)))))))
          (common ((cat {^ ^ cat})))
          (alt complex-populate-common
               (:index cat)
               (((cat clause)
                 (common
                   ((generic-mood {^2 generic-mood})
                    (mood {^ generic-mood})
                    (scope {^2 scope})
                    (restrictive {^2 restrictive}))))
                ((cat np)
                 (common ((syntax ((case {^3 syntax case}))))))
                ((cat verb-group))
                ((cat ap))
                ((cat ordinal))
                ((cat cardinal))
                ((cat pp))
                ((cat np-head))
                ((cat partitive))
                ((cat adj))))
          (alt list
               (:demo "How many conjuncts are there: 0, 1, 2, or more?")
               (((distinct ((car none))) (cset ()))
                ((distinct ((cdr ((car none)))))
                 (number {constituent number})
                 (constituent
                   ((cat ((alt (given {^ ^ common cat}))))))
                 (constituent ((generic-cat {^ ^ common cat})))
                 (constituent
                   ((alt constituent-cat
                         (:index cat)
                         (((cat clause)
                           (generic-mood {^2 common generic-mood})
                           (restrictive {^2 common restrictive}))
                          ((cat np)
                           (syntax ((case {^3 common syntax case}))))
                          ((cat verb-group))
                          ((cat ap))
                          ((cat pp))
                          ((cat np-head))
                          ((cat partitive))
                          ((cat cardinal))
                          ((cat ordinal))
                          ((cat adj))))))
                 (constituent {^ distinct car})
                 (pattern (constituent))
                 (cset ((= constituent) (- common))))
                ((distinct ((cdr ((cdr ((car none)))))))
                 (opt ((conjunction ((cat conj) (lex "and")))))
                 (constituent1 {^ distinct car})
                 (constituent2 {^ distinct cdr car})
                 (constituent1
                   ((cat ((alt (given {^ ^ common cat}))))))
                 (constituent2
                   ((cat ((alt (given {^ ^ common cat}))))))
                 (constituent1 ((generic-cat {^ ^ common cat})))
                 (constituent2 ((generic-cat {^ ^ common cat})))
                 (constituent1
                   ((alt constituent-cat
                         (:index cat)
                         (((cat clause)
                           (generic-mood {^2 common generic-mood})
                           (restrictive {^2 common restrictive}))
                          ((cat np)
                           (syntax ((case {^3 common syntax case}))))
                          ((cat verb-group))
                          ((cat ap))
                          ((cat pp))
                          ((cat np-head))
                          ((cat partitive))
                          ((cat cardinal))
                          ((cat ordinal))
                          ((cat adj))))))
                 (constituent2
                   ((alt constituent-cat
                         (:index cat)
                         (((cat clause)
                           (generic-mood {^2 common generic-mood})
                           (restrictive {^2 common restrictive}))
                          ((cat np)
                           (syntax ((case {^3 common syntax case}))))
                          ((cat verb-group))
                          ((cat ap))
                          ((cat pp))
                          ((cat np-head))
                          ((cat partitive))
                          ((cat cardinal))
                          ((cat ordinal))
                          ((cat adj))))))
                 (alt complex-type
                      (:index complex)
                      (((complex conjunction)
                        (constituent1
                          ((punctuation ((after ((alt (given none))))))))
                        (pattern
                          (dots start
                                constituent1
                                conjunction
                                constituent2
                                stop-kernel
                                dots)))
                       ((complex apposition)
                        (alt apposition-restrictive
                             (((restrictive no)
                               (constituent1 ((punctuation ((after ","))))))
                              ((restrictive yes)
                               (constituent1 ((punctuation ((after none))))))
                              ((constituent1
                                 ((punctuation ((after given))))))))
                        (pattern
                          (dots start
                                constituent1
                                constituent2
                                stop-kernel
                                dots)))))
                 (cset ((+ constituent1 constituent2)
                        (- common start stop-kernel)))
                 (opt ((cat #(under clause))
                       (alt verb-ellipsis
                            (:wait process)
                            (:ignore-when
                              (({^ constituent1 complex} given)
                               ({^ constituent2 complex} given)))
                            ((({^ constituent1 process lex} given)
                              ({^ constituent2 process lex} given)
                              ({^ constituent1
                                  process
                                  lex}
                                  {^4
                                  constituent2
                                  process
                                  lex})
                              ({^ constituent2 process gap} yes)
                              (verbal-ellipsis yes))
                             ((verbal-ellipsis no))))
                       (alt subject-ellipsis
                            (:wait (({^ constituent1
                                        synt-roles
                                        subject
                                        semantics}
                                        given)
                                    ({^ constituent2
                                        synt-roles
                                        subject
                                        semantics}
                                        given)))
                            (:ignore-when
                              (({^ constituent1 complex} given)
                               ({^ constituent2 complex} given)))
                            ((({^ constituent1
                                  synt-roles
                                  subject
                                  semantics}
                                  {^5
                                  constituent2
                                  synt-roles
                                  subject
                                  semantics})
                              ({^ constituent2 synt-roles subject gap} yes)
                              (subject-ellipsis yes))
                             ((subject-ellipsis no)))))))
                ((distinct ((cdr ((cdr ((car given)))))))
                 (number plural)
                 (constituent {^ distinct car})
                 (constituent
                   ((cat ((alt (given {^ ^ common cat}))))))
                 (constituent
                   ((alt constituent-cat
                         (:index cat)
                         (((cat clause)
                           (generic-mood {^2 common generic-mood})
                           (restrictive {^2 common restrictive}))
                          ((cat np)
                           (syntax ((case {^3 common syntax case}))))
                          ((cat verb-group))
                          ((cat ap))
                          ((cat pp))
                          ((cat np-head))
                          ((cat partitive))
                          ((cat cardinal))
                          ((cat ordinal))
                          ((cat adj))))
                    (punctuation ((after ((alt (given ","))))))))
                 (rest ((cat {^ ^ cat})
                        (complex {^ ^ complex})
                        (common {^ ^ common})
                        (restrictive {^ ^ restrictive})
                        (conjunction {^ ^ conjunction})
                        (distinct {^ ^ distinct cdr})))
                 (pattern
                   (dots start constituent rest stop-kernel dots))
                 (cset ((+ constituent rest)
                        (- common start stop-kernel))))))
          (opt complex-clause-adverbial
               ((cat #(under clause))
                (alt predicate-modifiers
                     (:index pred-modif)
                     (((pred-modif none))
                      ((pred-modif given)
                       (pred-modif
                         ((fset (score manner
                                       means
                                       instrument
                                       comparison
                                       matter
                                       direction
                                       distance
                                       location
                                       path
                                       origin
                                       destination
                                       duration))))
                       (alt score
                            (:demo "Is there a score role?")
                            (((pred-modif ((score none))))
                             ((pred-modif ((score ((cat #(under score))))))
                              (end-adverbial-1 {^ pred-modif score}))))
                       (alt manner-pred-modif
                            (:demo "Is there a manner predicate-modifier?")
                            (((pred-modif ((manner none))))
                             ((pred-modif
                                ((manner given)
                                 (manner
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how"))))))
                                    (relative-marker
                                      ((lex ((alt (given none))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-manner-pred-adjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "with")))))))
                                          ((cat adv))))))))
                              (alt map-manner-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif manner}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif manner}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif manner}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif manner}))
                                    ((end-adverbial-1
                                       {^ pred-modif manner})))))))
                       (alt means-pred-modif
                            (:demo "Is there a means predicate-modifier?")
                            (((pred-modif ((means none))))
                             ((pred-modif
                                ((means given)
                                 (means ((question-prep
                                           ((lex ((alt (given none))))))
                                         (question-pronoun
                                           ((lex ((alt (given "how"))))))
                                         (relative-marker
                                           ((lex ((alt (given none))))))
                                         (question-embedded ((alt (given no))))
                                         (relative-embedded ((alt (given no))))
                                         (synt-funct pred-adjunct)
                                         (alt cat-means-pred-adjunct
                                              (:index cat)
                                              (((cat adv))
                                               ((cat pp)
                                                (np ((determiner none)))
                                                (prep ((lex ((alt (given "by")))))))))))))
                              (alt map-means-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif means}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif means}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif means}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif means}))
                                    ((end-adverbial-1
                                       {^ pred-modif means})))))))
                       (alt instrument-pred-modif
                            (:demo "Is there a instrument predicate-modifier?")
                            (((pred-modif ((instrument none))))
                             ((pred-modif
                                ((instrument given)
                                 (instrument
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how"))))))
                                    (relative-marker
                                      ((lex ((alt (given "with which"))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-instrument-pred-adjunct
                                         (((cat pp)
                                           (alt instrument-polarity
                                                (((instr-polarity +)
                                                  (prep ((lex ((alt (given "with")))))))
                                                 ((instr-polarity -)
                                                  (prep ((lex ((alt (given "without"))))))))))))))))
                              (alt map-instrument-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5
                                       {^ pred-modif instrument}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4
                                       {^ pred-modif instrument}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3
                                       {^ pred-modif instrument}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2
                                       {^ pred-modif instrument}))
                                    ((end-adverbial-1
                                       {^ pred-modif instrument})))))))
                       (alt comparison-pred-modif
                            (:demo "Is there a comparison predicate-modifier?")
                            (((pred-modif ((comparison none))))
                             ((pred-modif
                                ((comparison given)
                                 (comparison
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how"))))))
                                    (relative-marker
                                      ((lex ((alt (given none))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-comparison-pred-adjunct
                                         (:index cat)
                                         (((cat clause)
                                           (mood ((alt (bound-adverbial
                                                         present-participle
                                                         past-participle
                                                         to-infinitive
                                                         verbless))))
                                           (binder
                                             ((lex ((alt (given "as if")))))))))))))
                              (alt map-comparison-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5
                                       {^ pred-modif comparison}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4
                                       {^ pred-modif comparison}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3
                                       {^ pred-modif comparison}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2
                                       {^ pred-modif comparison}))
                                    ((end-adverbial-1
                                       {^ pred-modif comparison})))))))
                       (alt matter-pred-modif
                            (:demo "Is there a matter predicate-modifier?")
                            (((pred-modif ((matter none))))
                             ((pred-modif
                                ((matter given)
                                 (matter
                                   ((question-prep
                                      ((lex ((alt (given "about"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "what"))))))
                                    (relative-marker
                                      ((lex ((alt (given "about which"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-matter-pred-adjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "about")))))))))))))
                              (alt map-matter-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif matter}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif matter}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif matter}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif matter}))
                                    ((end-adverbial-1
                                       {^ pred-modif matter})))))))
                       (alt direction-pred-modif
                            (:demo "Is there a direction predicate-modifier?")
                            (((pred-modif ((direction none))))
                             ((pred-modif
                                ((direction given)
                                 (direction
                                   ((question-prep
                                      ((lex ((alt (given "towards"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "where"))))))
                                    (relative-marker
                                      ((lex ((alt (given "which"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-direction-pred-adjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "towards")))))))
                                          ((cat adv))
                                          ((cat common))))))))
                              (alt map-direction-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5
                                       {^ pred-modif direction}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4
                                       {^ pred-modif direction}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3
                                       {^ pred-modif direction}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2
                                       {^ pred-modif direction}))
                                    ((end-adverbial-1
                                       {^ pred-modif direction})))))))
                       (alt distance-pred-modif
                            (:demo "Is there a distance predicate-modifier?")
                            (((pred-modif ((distance none))))
                             ((pred-modif
                                ((distance given)
                                 (distance
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how far"))))))
                                    (relative-marker
                                      ((lex ((alt (given none))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-distance-pred-adjunct
                                         (((cat ((alt (measure
                                                        common)))))))))))
                              (alt map-distance-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif distance}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif distance}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif distance}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif distance}))
                                    ((end-adverbial-1
                                       {^ pred-modif distance})))))))
                       (alt location-pred-modif
                            (:demo "Is there a location predicate-modifier?")
                            (((pred-modif ((location none))))
                             ((pred-modif
                                ((location given)
                                 (location
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "where"))))))
                                    (relative-marker
                                      ((lex ((alt (given "where"))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-location-pred-adjunct
                                         (:index cat)
                                         (((cat pp)
                                           (alt (((prep ((lex given))))
                                                 ((distinct
                                                    ((car ((prep ((lex given)))))))))))
                                          ((cat adv))
                                          ((cat clause)
                                           (mood ((alt location-mood
                                                       (bound-adverbial
                                                         verbless))))
                                           (binder
                                             ((lex ((alt (given "where")))))))))))))
                              (alt map-location-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif location}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif location}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif location}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif location}))
                                    ((end-adverbial-1
                                       {^ pred-modif location})))))))
                       (alt path-pred-modif
                            (:demo "Is there a path predicate-modifier?")
                            (((pred-modif ((path none))))
                             ((pred-modif
                                ((path given)
                                 (path ((question-prep
                                          ((lex ((alt (given "towards"))))))
                                        (question-pronoun
                                          ((lex ((alt (given "where"))))))
                                        (relative-marker
                                          ((lex ((alt (given "which"))))))
                                        (question-embedded ((alt (given yes))))
                                        (relative-embedded ((alt (given yes))))
                                        (synt-funct pred-adjunct)
                                        (alt cat-path-pred-adjunct
                                             (((cat pp)
                                               (prep ((lex ((alt (given "via")))))))))))))
                              (alt map-path-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif path}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif path}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif path}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif path}))
                                    ((end-adverbial-1
                                       {^ pred-modif path})))))))
                       (alt origin-pred-modif
                            (:demo "Is there a origin predicate-modifier?")
                            (((pred-modif ((origin none))))
                             ((pred-modif
                                ((origin given)
                                 (origin
                                   ((question-prep
                                      ((lex ((alt (given "from"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "where"))))))
                                    (relative-marker
                                      ((lex ((alt (given "which"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-origin-pred-adjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "from")))))))))))))
                              (alt map-origin-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif origin}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif origin}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif origin}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif origin}))
                                    ((end-adverbial-1
                                       {^ pred-modif origin})))))))
                       (alt destination-pred-modif
                            (:demo "Is there a destination predicate-modifier?")
                            (((pred-modif ((destination none))))
                             ((pred-modif
                                ((destination given)
                                 (destination
                                   ((question-prep
                                      ((lex ((alt (given "to"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "where"))))))
                                    (relative-marker
                                      ((lex ((alt (given "which"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-destination-pred-adjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "to")))))))
                                          ((cat adv))
                                          ((cat clause)
                                           (mood bound-adverbial)
                                           (binder
                                             ((lex ((alt (given "where")))))))))))))
                              (alt map-destination-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5
                                       {^ pred-modif destination}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4
                                       {^ pred-modif destination}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3
                                       {^ pred-modif destination}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2
                                       {^ pred-modif destination}))
                                    ((end-adverbial-1
                                       {^ pred-modif destination})))))))
                       (alt duration-pred-modif
                            (:demo "Is there a duration predicate-modifier?")
                            (((pred-modif ((duration none))))
                             ((pred-modif
                                ((duration given)
                                 (duration
                                   ((question-prep
                                      ((lex ((alt (given "for"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how long"))))))
                                    (relative-marker
                                      ((lex ((alt (given "during which"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct pred-adjunct)
                                    (alt cat-duration-pred-adjunct
                                         (:index cat)
                                         (((cat common))
                                          ((cat measure))
                                          ((cat adv))))))))
                              (alt map-duration-pred-adjunct
                                   (((end-adverbial-4 given)
                                     (end-adverbial-5 {^ pred-modif duration}))
                                    ((end-adverbial-3 given)
                                     (end-adverbial-4 {^ pred-modif duration}))
                                    ((end-adverbial-2 given)
                                     (end-adverbial-3 {^ pred-modif duration}))
                                    ((end-adverbial-1 given)
                                     (end-adverbial-2 {^ pred-modif duration}))
                                    ((end-adverbial-1
                                       {^ pred-modif duration}))))))))))
                (alt circumstantials
                     (:index circum)
                     (((circum none))
                      ((circum given)
                       (circum
                         ((fset (location
                                  distance
                                  origin
                                  time
                                  duration
                                  frequency
                                  co-event
                                  reason
                                  result
                                  purpose
                                  behalf
                                  condition
                                  concessive-condition
                                  concession
                                  contrast
                                  exception
                                  inclusion
                                  substitution
                                  addition
                                  accompaniment
                                  opposition
                                  manner
                                  means
                                  comparison
                                  matter
                                  standard
                                  perspective
                                  to-loc
                                  from-loc
                                  at-loc
                                  on-loc
                                  in-loc))))
                       (alt manner-circum
                            (:demo "Is there a manner circumstantial?")
                            (((circum ((manner none))))
                             ((circum
                                ((manner given)
                                 (manner
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how"))))))
                                    (relative-marker
                                      ((lex ((alt (given none))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-manner-sent-adjunct
                                         (((cat adv))
                                          ((cat pp)
                                           (prep ((lex ((alt (given "with")))))))))))))
                              (alt map-manner-sent-adjunct
                                   (((circum ((manner ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum manner position))
                                          (((circum
                                              ((manner
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum manner}))
                                                  ((front-adverbial-1
                                                     {^ circum manner})))))
                                           ((circum
                                              ((manner
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum manner}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum manner}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum manner}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum manner}))
                                                  ((end-adverbial-1
                                                     {^ circum manner})))))
                                           ((circum
                                              ((manner
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum manner})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum manner}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum manner})
                                            (opt ((circum
                                                    ((manner
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5 {^ circum manner})
                                            (opt ((circum
                                                    ((manner
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum manner})
                                            (opt ((circum
                                                    ((manner
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((manner
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum manner}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum manner})
                                            (opt ((circum
                                                    ((manner
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((manner
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum manner}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum manner})
                                            (opt ((circum
                                                    ((manner
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((manner
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum manner}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum manner})
                                            (opt ((circum
                                                    ((manner
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 {^ circum manner})
                                            (opt ((circum
                                                    ((manner
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt accompaniment-circum
                            (:demo "Is there a accompaniment circumstantial?")
                            (((circum ((accompaniment none))))
                             ((circum
                                ((accompaniment given)
                                 (accompaniment
                                   ((question-prep
                                      ((lex ((alt (given "with"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "who"))))))
                                    (relative-marker
                                      ((lex ((alt (given "whom"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-accompaniment-sent-adjunct
                                         (((cat pp)
                                           (alt accompaniment-polarity
                                                (((accomp-polarity +)
                                                  (prep ((lex ((alt with
                                                                    (given "with")))))))
                                                 ((accomp-polarity -)
                                                  (prep ((lex ((alt without
                                                                    (given "without")))))))))
                                           (np ((case objective))))))))))
                              (alt map-accompaniment-sent-adjunct
                                   (((circum
                                       ((accompaniment ((position given)))))
                                     (alt circum-position-given
                                          (:index
                                            (circum accompaniment position))
                                          (((circum
                                              ((accompaniment
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum accompaniment}))
                                                  ((front-adverbial-1
                                                     {^ circum accompaniment})))))
                                           ((circum
                                              ((accompaniment
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum accompaniment}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum accompaniment}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum accompaniment}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum accompaniment}))
                                                  ((end-adverbial-1
                                                     {^ circum accompaniment})))))
                                           ((circum
                                              ((accompaniment
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum accompaniment})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum accompaniment}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum accompaniment})
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum accompaniment})
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum accompaniment})
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum accompaniment}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum accompaniment})
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum accompaniment}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum accompaniment})
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum accompaniment}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum accompaniment})
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum accompaniment})
                                            (opt ((circum
                                                    ((accompaniment
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt opposition-circum
                            (:demo "Is there a opposition circumstantial?")
                            (((circum ((opposition none))))
                             ((circum
                                ((opposition given)
                                 (opposition
                                   ((question-prep
                                      ((lex ((alt (given "against"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "who"))))))
                                    (relative-marker
                                      ((lex ((alt (given "whom"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-opposition-sent-adjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "against")))))))))))))
                              (alt map-opposition-sent-adjunct
                                   (((circum ((opposition ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum opposition position))
                                          (((circum
                                              ((opposition
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum opposition}))
                                                  ((front-adverbial-1
                                                     {^ circum opposition})))))
                                           ((circum
                                              ((opposition
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum opposition}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum opposition}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum opposition}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum opposition}))
                                                  ((end-adverbial-1
                                                     {^ circum opposition})))))
                                           ((circum
                                              ((opposition
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum opposition})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum opposition}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum opposition})
                                            (opt ((circum
                                                    ((opposition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum opposition})
                                            (opt ((circum
                                                    ((opposition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum opposition})
                                            (opt ((circum
                                                    ((opposition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((opposition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum opposition}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum opposition})
                                            (opt ((circum
                                                    ((opposition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((opposition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum opposition}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum opposition})
                                            (opt ((circum
                                                    ((opposition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((opposition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum opposition}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum opposition})
                                            (opt ((circum
                                                    ((opposition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum opposition})
                                            (opt ((circum
                                                    ((opposition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt matter-circum
                            (:demo "Is there a matter circumstantial?")
                            (((circum ((matter none))))
                             ((circum
                                ((matter given)
                                 (matter
                                   ((synt-funct disjunct)
                                    (alt cat-matter-disjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "concerning")))))))))))))
                              (alt map-matter-disjunct
                                   (((circum ((matter ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum matter position))
                                          (((circum
                                              ((matter
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum matter}))
                                                  ((front-adverbial-1
                                                     {^ circum matter})))))
                                           ((circum
                                              ((matter
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum matter}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum matter}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum matter}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum matter}))
                                                  ((end-adverbial-1
                                                     {^ circum matter})))))
                                           ((circum
                                              ((matter
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum matter})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum matter}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum matter})
                                            (opt ((circum
                                                    ((matter
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5 {^ circum matter})
                                            (opt ((circum
                                                    ((matter
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum matter})
                                            (opt ((circum
                                                    ((matter
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((matter
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum matter}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum matter})
                                            (opt ((circum
                                                    ((matter
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((matter
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum matter}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum matter})
                                            (opt ((circum
                                                    ((matter
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((matter
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum matter}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum matter})
                                            (opt ((circum
                                                    ((matter
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 {^ circum matter})
                                            (opt ((circum
                                                    ((matter
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt standard-circum
                            (:demo "Is there a standard circumstantial?")
                            (((circum ((standard none))))
                             ((circum
                                ((standard given)
                                 (standard
                                   ((synt-funct disjunct)
                                    (alt cat-standard-disjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "for")))))))))))))
                              (alt map-standard-disjunct
                                   (((circum ((standard ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum standard position))
                                          (((circum
                                              ((standard
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum standard}))
                                                  ((front-adverbial-1
                                                     {^ circum standard})))))
                                           ((circum
                                              ((standard
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum standard}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum standard}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum standard}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum standard}))
                                                  ((end-adverbial-1
                                                     {^ circum standard})))))
                                           ((circum
                                              ((standard
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum standard})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum standard}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum standard})
                                            (opt ((circum
                                                    ((standard
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum standard})
                                            (opt ((circum
                                                    ((standard
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum standard})
                                            (opt ((circum
                                                    ((standard
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((standard
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum standard}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum standard})
                                            (opt ((circum
                                                    ((standard
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((standard
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum standard}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum standard})
                                            (opt ((circum
                                                    ((standard
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((standard
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum standard}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum standard})
                                            (opt ((circum
                                                    ((standard
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum standard})
                                            (opt ((circum
                                                    ((standard
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt perspective-circum
                            (:demo "Is there a perspective circumstantial?")
                            (((circum ((perspective none))))
                             ((circum
                                ((perspective given)
                                 (perspective
                                   ((synt-funct disjunct)
                                    (alt cat-perspective-disjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "as")))))))))))))
                              (alt map-perspective-disjunct
                                   (((circum
                                       ((perspective ((position given)))))
                                     (alt circum-position-given
                                          (:index
                                            (circum perspective position))
                                          (((circum
                                              ((perspective
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum perspective}))
                                                  ((front-adverbial-1
                                                     {^ circum perspective})))))
                                           ((circum
                                              ((perspective
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum perspective}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum perspective}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum perspective}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum perspective}))
                                                  ((end-adverbial-1
                                                     {^ circum perspective})))))
                                           ((circum
                                              ((perspective
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum perspective})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum perspective}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum perspective})
                                            (opt ((circum
                                                    ((perspective
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum perspective})
                                            (opt ((circum
                                                    ((perspective
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum perspective})
                                            (opt ((circum
                                                    ((perspective
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((perspective
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum perspective}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum perspective})
                                            (opt ((circum
                                                    ((perspective
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((perspective
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum perspective}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum perspective})
                                            (opt ((circum
                                                    ((perspective
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((perspective
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum perspective}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum perspective})
                                            (opt ((circum
                                                    ((perspective
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum perspective})
                                            (opt ((circum
                                                    ((perspective
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt behalf-circum
                            (:demo "Is there a behalf circumstantial?")
                            (((circum ((behalf none))))
                             ((circum
                                ((behalf given)
                                 (behalf
                                   ((question-prep
                                      ((lex ((alt (given "for"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "who"))))))
                                    (relative-marker
                                      ((lex ((alt (given "whom"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-behalf-sent-adjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "for")))))))))))))
                              (alt map-behalf-sent-adjunct
                                   (((circum ((behalf ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum behalf position))
                                          (((circum
                                              ((behalf
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum behalf}))
                                                  ((front-adverbial-1
                                                     {^ circum behalf})))))
                                           ((circum
                                              ((behalf
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum behalf}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum behalf}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum behalf}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum behalf}))
                                                  ((end-adverbial-1
                                                     {^ circum behalf})))))
                                           ((circum
                                              ((behalf
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum behalf})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum behalf}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum behalf})
                                            (opt ((circum
                                                    ((behalf
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5 {^ circum behalf})
                                            (opt ((circum
                                                    ((behalf
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum behalf})
                                            (opt ((circum
                                                    ((behalf
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((behalf
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum behalf}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum behalf})
                                            (opt ((circum
                                                    ((behalf
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((behalf
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum behalf}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum behalf})
                                            (opt ((circum
                                                    ((behalf
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((behalf
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum behalf}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum behalf})
                                            (opt ((circum
                                                    ((behalf
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 {^ circum behalf})
                                            (opt ((circum
                                                    ((behalf
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt distance-circum
                            (:demo "Is there a distance circumstantial?")
                            (((circum ((distance none))))
                             ((circum
                                ((distance given)
                                 (distance
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how far"))))))
                                    (relative-marker
                                      ((lex ((alt (given none))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-distance-sent-adjunct
                                         (((cat pp)
                                           (prep ((lex ((alt (given "for"))))))
                                           (np ((cat ((alt (common
                                                             measure)))))))))))))
                              (alt map-distance-sent-adjunct
                                   (((circum ((distance ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum distance position))
                                          (((circum
                                              ((distance
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum distance}))
                                                  ((front-adverbial-1
                                                     {^ circum distance})))))
                                           ((circum
                                              ((distance
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum distance}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum distance}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum distance}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum distance}))
                                                  ((end-adverbial-1
                                                     {^ circum distance})))))
                                           ((circum
                                              ((distance
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum distance})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum distance}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum distance})
                                            (opt ((circum
                                                    ((distance
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum distance})
                                            (opt ((circum
                                                    ((distance
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum distance})
                                            (opt ((circum
                                                    ((distance
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((distance
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum distance}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum distance})
                                            (opt ((circum
                                                    ((distance
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((distance
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum distance}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum distance})
                                            (opt ((circum
                                                    ((distance
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((distance
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum distance}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum distance})
                                            (opt ((circum
                                                    ((distance
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum distance})
                                            (opt ((circum
                                                    ((distance
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt location-circum
                            (:demo "Is there a location circumstantial?")
                            (((circum ((location none))))
                             ((circum
                                ((location given)
                                 (location
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "where"))))))
                                    (relative-marker
                                      ((lex ((alt (given "where"))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-location-sent-adjunct
                                         (:index cat)
                                         (((cat pp)
                                           (alt (((prep ((lex given))))
                                                 ((distinct
                                                    ((car ((prep ((lex given)))))))))))
                                          ((cat adv))
                                          ((cat address))))))))
                              (alt map-location-sent-adjunct
                                   (((circum ((location ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum location position))
                                          (((circum
                                              ((location
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum location}))
                                                  ((front-adverbial-1
                                                     {^ circum location})))))
                                           ((circum
                                              ((location
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum location}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum location}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum location}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum location}))
                                                  ((end-adverbial-1
                                                     {^ circum location})))))
                                           ((circum
                                              ((location
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum location})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum location}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum location})
                                            (opt ((circum
                                                    ((location
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum location})
                                            (opt ((circum
                                                    ((location
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum location})
                                            (opt ((circum
                                                    ((location
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((location
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum location}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum location})
                                            (opt ((circum
                                                    ((location
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((location
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum location}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum location})
                                            (opt ((circum
                                                    ((location
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((location
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum location}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum location})
                                            (opt ((circum
                                                    ((location
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum location})
                                            (opt ((circum
                                                    ((location
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt duration-circum
                            (:demo "Is there a duration circumstantial?")
                            (((circum ((duration none))))
                             ((circum
                                ((duration given)
                                 (duration
                                   ((question-prep
                                      ((lex ((alt (given "for"))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how long"))))))
                                    (relative-marker
                                      ((lex ((alt (given "during which"))))))
                                    (question-embedded ((alt (given yes))))
                                    (relative-embedded ((alt (given yes))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-duration-sent-adjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "for"))))))
                                           (np ((cat ((alt (common
                                                             measure)))))))
                                          ((cat clause)
                                           (mood ((alt duration-mood
                                                       (bound-adverbial
                                                         present-participle
                                                         past-participle
                                                         verbless))))
                                           (binder ((lex given))))))))))
                              (alt map-duration-sent-adjunct
                                   (((circum ((duration ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum duration position))
                                          (((circum
                                              ((duration
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum duration}))
                                                  ((front-adverbial-1
                                                     {^ circum duration})))))
                                           ((circum
                                              ((duration
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum duration}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum duration}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum duration}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum duration}))
                                                  ((end-adverbial-1
                                                     {^ circum duration})))))
                                           ((circum
                                              ((duration
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum duration})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum duration}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum duration})
                                            (opt ((circum
                                                    ((duration
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum duration})
                                            (opt ((circum
                                                    ((duration
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum duration})
                                            (opt ((circum
                                                    ((duration
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((duration
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum duration}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum duration})
                                            (opt ((circum
                                                    ((duration
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((duration
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum duration}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum duration})
                                            (opt ((circum
                                                    ((duration
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((duration
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum duration}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum duration})
                                            (opt ((circum
                                                    ((duration
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum duration})
                                            (opt ((circum
                                                    ((duration
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt frequency-circum
                            (:demo "Is there a frequency circumstantial?")
                            (((circum ((frequency none))))
                             ((circum
                                ((frequency given)
                                 (frequency
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how often"))))))
                                    (relative-marker
                                      ((lex ((alt (given "at which"))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-frequency-sent-adjunct
                                         (:index cat)
                                         (((cat pp) (prep ((lex given))))
                                          ((cat np))
                                          ((cat adv))))))))
                              (alt map-frequency-sent-adjunct
                                   (((circum ((frequency ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum frequency position))
                                          (((circum
                                              ((frequency
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum frequency}))
                                                  ((front-adverbial-1
                                                     {^ circum frequency})))))
                                           ((circum
                                              ((frequency
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum frequency}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum frequency}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum frequency}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum frequency}))
                                                  ((end-adverbial-1
                                                     {^ circum frequency})))))
                                           ((circum
                                              ((frequency
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum frequency})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum frequency}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum frequency})
                                            (opt ((circum
                                                    ((frequency
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum frequency})
                                            (opt ((circum
                                                    ((frequency
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum frequency})
                                            (opt ((circum
                                                    ((frequency
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((frequency
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum frequency}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum frequency})
                                            (opt ((circum
                                                    ((frequency
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((frequency
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum frequency}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum frequency})
                                            (opt ((circum
                                                    ((frequency
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((frequency
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum frequency}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum frequency})
                                            (opt ((circum
                                                    ((frequency
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum frequency})
                                            (opt ((circum
                                                    ((frequency
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt time-circum
                            (:demo "Is there a time circumstantial?")
                            (((circum ((time none))))
                             ((circum
                                ((time given)
                                 (time ((question-prep
                                          ((lex ((alt (given none))))))
                                        (question-pronoun
                                          ((lex ((alt (given "when"))))))
                                        (relative-marker
                                          ((lex ((alt (given "when"))))))
                                        (question-embedded ((alt (given no))))
                                        (relative-embedded ((alt (given no))))
                                        (synt-funct sent-adjunct)
                                        (alt cat-time-sent-adjunct
                                             (:index cat)
                                             (((cat pp) (prep ((lex given))))
                                              ((cat np))
                                              ((cat adv))
                                              ((cat date))
                                              ((cat clause)
                                               (mood ((alt time-mood
                                                           (bound-adverbial
                                                             present-participle
                                                             past-participle
                                                             verbless))))
                                               (binder
                                                 ((lex ((alt (given "when")))))))
                                              ((cat list))))))))
                              (alt map-time-sent-adjunct
                                   (((circum ((time ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum time position))
                                          (((circum
                                              ((time ((position front)
                                                      (opt ((punctuation
                                                              ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum time}))
                                                  ((front-adverbial-1
                                                     {^ circum time})))))
                                           ((circum
                                              ((time ((position end)
                                                      (opt ((synt-funct
                                                              #(under
                                                                disjunct))
                                                            (punctuation
                                                              ((before
                                                                 ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum time}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum time}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum time}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum time}))
                                                  ((end-adverbial-1
                                                     {^ circum time})))))
                                           ((circum
                                              ((time ((position header)
                                                      (cat ((alt header-cat
                                                                 (address
                                                                   date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum time})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum time}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2 {^ circum time})
                                            (opt ((circum
                                                    ((time ((punctuation
                                                              ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5 {^ circum time})
                                            (opt ((circum
                                                    ((time ((synt-funct
                                                              #(under
                                                                disjunct))
                                                            (punctuation
                                                              ((before
                                                                 ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 {^ circum time})
                                            (opt ((circum
                                                    ((time ((punctuation
                                                              ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((time ((synt-funct
                                                              #(under
                                                                disjunct))
                                                            (punctuation
                                                              ((before
                                                                 ",")))))))))
                                            (end-adverbial-4 {^ circum time}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 {^ circum time})
                                            (opt ((circum
                                                    ((time ((punctuation
                                                              ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((time ((synt-funct
                                                              #(under
                                                                disjunct))
                                                            (punctuation
                                                              ((before
                                                                 ",")))))))))
                                            (end-adverbial-3 {^ circum time}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 {^ circum time})
                                            (opt ((circum
                                                    ((time ((punctuation
                                                              ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((time ((synt-funct
                                                              #(under
                                                                disjunct))
                                                            (punctuation
                                                              ((before
                                                                 ",")))))))))
                                            (end-adverbial-2 {^ circum time}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 {^ circum time})
                                            (opt ((circum
                                                    ((time ((punctuation
                                                              ((after ","))))))))))
                                           ((end-adverbial-1 {^ circum time})
                                            (opt ((circum
                                                    ((time ((synt-funct
                                                              #(under
                                                                disjunct))
                                                            (punctuation
                                                              ((before
                                                                 ","))))))))))))))))))
                       (alt means-circum
                            (:demo "Is there a means circumstantial?")
                            (((circum ((means none))))
                             ((circum
                                ((means given)
                                 (means ((question-prep
                                           ((lex ((alt (given none))))))
                                         (question-pronoun
                                           ((lex ((alt (given "how"))))))
                                         (relative-marker
                                           ((lex ((alt (given none))))))
                                         (question-embedded ((alt (given no))))
                                         (relative-embedded ((alt (given no))))
                                         (synt-funct sent-adjunct)
                                         (alt cat-means-sent-adjunct
                                              (((cat clause)
                                                (mood ((alt means-mood
                                                            (present-participle
                                                              past-participle))))
                                                (binder
                                                  ((lex ((alt (given "by")))))))
                                               ((cat pp)
                                                (np ((determiner none)))
                                                (prep ((lex ((alt (given "by")))))))))))))
                              (alt map-means-sent-adjunct
                                   (((circum ((means ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum means position))
                                          (((circum
                                              ((means ((position front)
                                                       (opt ((punctuation
                                                               ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum means}))
                                                  ((front-adverbial-1
                                                     {^ circum means})))))
                                           ((circum
                                              ((means ((position end)
                                                       (opt ((synt-funct
                                                               #(under
                                                                 disjunct))
                                                             (punctuation
                                                               ((before
                                                                  ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum means}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum means}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum means}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum means}))
                                                  ((end-adverbial-1
                                                     {^ circum means})))))
                                           ((circum
                                              ((means ((position header)
                                                       (cat ((alt header-cat
                                                                  (address
                                                                    date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum means})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum means}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum means})
                                            (opt ((circum
                                                    ((means ((punctuation
                                                               ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5 {^ circum means})
                                            (opt ((circum
                                                    ((means ((synt-funct
                                                               #(under
                                                                 disjunct))
                                                             (punctuation
                                                               ((before
                                                                  ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum means})
                                            (opt ((circum
                                                    ((means ((punctuation
                                                               ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((means ((synt-funct
                                                               #(under
                                                                 disjunct))
                                                             (punctuation
                                                               ((before
                                                                  ",")))))))))
                                            (end-adverbial-4 {^ circum means}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum means})
                                            (opt ((circum
                                                    ((means ((punctuation
                                                               ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((means ((synt-funct
                                                               #(under
                                                                 disjunct))
                                                             (punctuation
                                                               ((before
                                                                  ",")))))))))
                                            (end-adverbial-3 {^ circum means}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum means})
                                            (opt ((circum
                                                    ((means ((punctuation
                                                               ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((means ((synt-funct
                                                               #(under
                                                                 disjunct))
                                                             (punctuation
                                                               ((before
                                                                  ",")))))))))
                                            (end-adverbial-2 {^ circum means}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum means})
                                            (opt ((circum
                                                    ((means ((punctuation
                                                               ((after ","))))))))))
                                           ((end-adverbial-1 {^ circum means})
                                            (opt ((circum
                                                    ((means ((synt-funct
                                                               #(under
                                                                 disjunct))
                                                             (punctuation
                                                               ((before
                                                                  ","))))))))))))))))))
                       (alt reason-circum
                            (:demo "Is there a reason adverbial?")
                            (((circum ((reason none))))
                             ((circum ((reason given)))
                              (alt since-because
                                   (((circum
                                       ((reason
                                          ((question-prep
                                             ((lex ((alt (given none))))))
                                           (question-pronoun
                                             ((lex ((alt (given "why"))))))
                                           (relative-marker
                                             ((lex ((alt (given "why"))))))
                                           (question-embedded
                                             ((alt (given no))))
                                           (relative-embedded
                                             ((alt (given no))))))
                                        (reason
                                          ((alt because-cat
                                                (((cat clause)
                                                  (mood bound-adverbial)
                                                  (binder
                                                    ((lex ((alt (given "because")))))))
                                                 ((cat pp)
                                                  (prep ((lex ((alt (given "because of")))))))))))))
                                     (alt map-reason-sent-adjunct
                                          (((circum
                                              ((reason ((position given)))))
                                            (alt circum-position-given
                                                 (:index
                                                   (circum reason position))
                                                 (((circum
                                                     ((reason
                                                        ((position front)
                                                         (opt ((punctuation
                                                                 ((after ",")))))))))
                                                   (alt front-circum
                                                        (((front-adverbial-1
                                                            given)
                                                          (front-adverbial-2
                                                            {^ circum reason}))
                                                         ((front-adverbial-1
                                                            {^ circum reason})))))
                                                  ((circum
                                                     ((reason
                                                        ((position end)
                                                         (opt ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (alt end-circum
                                                        (((end-adverbial-4
                                                            given)
                                                          (end-adverbial-5
                                                            {^ circum reason}))
                                                         ((end-adverbial-3
                                                            given)
                                                          (end-adverbial-4
                                                            {^ circum reason}))
                                                         ((end-adverbial-2
                                                            given)
                                                          (end-adverbial-3
                                                            {^ circum reason}))
                                                         ((end-adverbial-1
                                                            given)
                                                          (end-adverbial-2
                                                            {^ circum reason}))
                                                         ((end-adverbial-1
                                                            {^ circum reason})))))
                                                  ((circum
                                                     ((reason
                                                        ((position header)
                                                         (cat ((alt header-cat
                                                                    (address
                                                                      date))))))))
                                                   (alt header-circum
                                                        (((headers ((1 given)))
                                                          (headers
                                                            ((2
                                                              {^ ^ circum reason})
                                                             (2
                                                              ((punctuation
                                                                 ((before
                                                                    ","))))))))
                                                         ((headers
                                                            ((1
                                                              {^ ^ circum reason}))))))))))
                                           ((alt circum-position-unspecified
                                                 (((end-adverbial-5 given)
                                                   (front-adverbial-2
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1 given)
                                                   (end-adverbial-5
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-4
                                                     {^ circum reason}))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-3
                                                     {^ circum reason}))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-2
                                                     {^ circum reason}))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ","))))))))))))))))
                                    ((circum
                                       ((reason
                                          ((cat clause)
                                           (mood bound-adverbial)
                                           (binder
                                             ((cat #(under conj))
                                              (lex #(under since))))))))
                                     (alt map-reason-disjunct
                                          (((circum
                                              ((reason ((position given)))))
                                            (alt circum-position-given
                                                 (:index
                                                   (circum reason position))
                                                 (((circum
                                                     ((reason
                                                        ((position front)
                                                         (opt ((punctuation
                                                                 ((after ",")))))))))
                                                   (alt front-circum
                                                        (((front-adverbial-1
                                                            given)
                                                          (front-adverbial-2
                                                            {^ circum reason}))
                                                         ((front-adverbial-1
                                                            {^ circum reason})))))
                                                  ((circum
                                                     ((reason
                                                        ((position end)
                                                         (opt ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (alt end-circum
                                                        (((end-adverbial-4
                                                            given)
                                                          (end-adverbial-5
                                                            {^ circum reason}))
                                                         ((end-adverbial-3
                                                            given)
                                                          (end-adverbial-4
                                                            {^ circum reason}))
                                                         ((end-adverbial-2
                                                            given)
                                                          (end-adverbial-3
                                                            {^ circum reason}))
                                                         ((end-adverbial-1
                                                            given)
                                                          (end-adverbial-2
                                                            {^ circum reason}))
                                                         ((end-adverbial-1
                                                            {^ circum reason})))))
                                                  ((circum
                                                     ((reason
                                                        ((position header)
                                                         (cat ((alt header-cat
                                                                    (address
                                                                      date))))))))
                                                   (alt header-circum
                                                        (((headers ((1 given)))
                                                          (headers
                                                            ((2
                                                              {^ ^ circum reason})
                                                             (2
                                                              ((punctuation
                                                                 ((before
                                                                    ","))))))))
                                                         ((headers
                                                            ((1
                                                              {^ ^ circum reason}))))))))))
                                           ((alt circum-position-unspecified
                                                 (((end-adverbial-5 given)
                                                   (front-adverbial-2
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1 given)
                                                   (end-adverbial-5
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-4
                                                     {^ circum reason}))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-3
                                                     {^ circum reason}))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-2
                                                     {^ circum reason}))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1
                                                     {^ circum reason})
                                                   (opt ((circum
                                                           ((reason
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))))))))))))))
                       (alt purpose-circum
                            (:demo "Is there a purpose circumstantial?")
                            (((circum ((purpose none))))
                             ((circum
                                ((purpose given)
                                 (purpose
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "why"))))))
                                    (relative-marker
                                      ((lex ((alt (given none))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-purpose-sent-adjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "for")))))))
                                          ((cat clause)
                                           (mood bound-adverbial)
                                           (binder
                                             ((lex ((alt (given "so")))))))
                                          ((cat clause)
                                           (mood ((alt (to-infinitive
                                                         for-to-infinitive))))
                                           (binder
                                             ((lex ((alt (given "in order"
                                                                none)))))))))))))
                              (alt map-purpose-sent-adjunct
                                   (((circum ((purpose ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum purpose position))
                                          (((circum
                                              ((purpose
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum purpose}))
                                                  ((front-adverbial-1
                                                     {^ circum purpose})))))
                                           ((circum
                                              ((purpose
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum purpose}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum purpose}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum purpose}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum purpose}))
                                                  ((end-adverbial-1
                                                     {^ circum purpose})))))
                                           ((circum
                                              ((purpose
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum purpose})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum purpose}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum purpose})
                                            (opt ((circum
                                                    ((purpose
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum purpose})
                                            (opt ((circum
                                                    ((purpose
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum purpose})
                                            (opt ((circum
                                                    ((purpose
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((purpose
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum purpose}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum purpose})
                                            (opt ((circum
                                                    ((purpose
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((purpose
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum purpose}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum purpose})
                                            (opt ((circum
                                                    ((purpose
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((purpose
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum purpose}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum purpose})
                                            (opt ((circum
                                                    ((purpose
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum purpose})
                                            (opt ((circum
                                                    ((purpose
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt addition-circum
                            (:demo "Is there a addition adverbial?")
                            (((circum ((addition none))))
                             ((circum ((addition given)))
                              (alt addition-cat
                                   (((circum
                                       ((addition
                                          ((cat clause)
                                           (mood present-participle)
                                           (binder
                                             ((lex ((alt (given "in addition to"))))))
                                           (question-prep
                                             ((lex ((alt (given "in addition to"))))))
                                           (question-pronoun
                                             ((lex ((alt (given "what"))))))
                                           (relative-marker
                                             ((lex ((alt (given "which"))))))
                                           (question-embedded
                                             ((alt (given yes))))
                                           (relative-embedded
                                             ((alt (given yes))))))))
                                     (alt map-addition-sent-adjunct
                                          (((circum
                                              ((addition ((position given)))))
                                            (alt circum-position-given
                                                 (:index
                                                   (circum addition position))
                                                 (((circum
                                                     ((addition
                                                        ((position front)
                                                         (opt ((punctuation
                                                                 ((after ",")))))))))
                                                   (alt front-circum
                                                        (((front-adverbial-1
                                                            given)
                                                          (front-adverbial-2
                                                            {^ circum addition}))
                                                         ((front-adverbial-1
                                                            {^ circum addition})))))
                                                  ((circum
                                                     ((addition
                                                        ((position end)
                                                         (opt ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (alt end-circum
                                                        (((end-adverbial-4
                                                            given)
                                                          (end-adverbial-5
                                                            {^ circum addition}))
                                                         ((end-adverbial-3
                                                            given)
                                                          (end-adverbial-4
                                                            {^ circum addition}))
                                                         ((end-adverbial-2
                                                            given)
                                                          (end-adverbial-3
                                                            {^ circum addition}))
                                                         ((end-adverbial-1
                                                            given)
                                                          (end-adverbial-2
                                                            {^ circum addition}))
                                                         ((end-adverbial-1
                                                            {^ circum addition})))))
                                                  ((circum
                                                     ((addition
                                                        ((position header)
                                                         (cat ((alt header-cat
                                                                    (address
                                                                      date))))))))
                                                   (alt header-circum
                                                        (((headers ((1 given)))
                                                          (headers
                                                            ((2
                                                              {^ ^ circum addition})
                                                             (2
                                                              ((punctuation
                                                                 ((before
                                                                    ","))))))))
                                                         ((headers
                                                            ((1
                                                              {^ ^ circum addition}))))))))))
                                           ((alt circum-position-unspecified
                                                 (((end-adverbial-5 given)
                                                   (front-adverbial-2
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1 given)
                                                   (end-adverbial-5
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-4
                                                     {^ circum addition}))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-3
                                                     {^ circum addition}))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-2
                                                     {^ circum addition}))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ","))))))))))))))))
                                    ((circum ((addition ((cat pp)))))
                                     (alt map-addition-disjunct
                                          (((circum
                                              ((addition ((position given)))))
                                            (alt circum-position-given
                                                 (:index
                                                   (circum addition position))
                                                 (((circum
                                                     ((addition
                                                        ((position front)
                                                         (opt ((punctuation
                                                                 ((after ",")))))))))
                                                   (alt front-circum
                                                        (((front-adverbial-1
                                                            given)
                                                          (front-adverbial-2
                                                            {^ circum addition}))
                                                         ((front-adverbial-1
                                                            {^ circum addition})))))
                                                  ((circum
                                                     ((addition
                                                        ((position end)
                                                         (opt ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (alt end-circum
                                                        (((end-adverbial-4
                                                            given)
                                                          (end-adverbial-5
                                                            {^ circum addition}))
                                                         ((end-adverbial-3
                                                            given)
                                                          (end-adverbial-4
                                                            {^ circum addition}))
                                                         ((end-adverbial-2
                                                            given)
                                                          (end-adverbial-3
                                                            {^ circum addition}))
                                                         ((end-adverbial-1
                                                            given)
                                                          (end-adverbial-2
                                                            {^ circum addition}))
                                                         ((end-adverbial-1
                                                            {^ circum addition})))))
                                                  ((circum
                                                     ((addition
                                                        ((position header)
                                                         (cat ((alt header-cat
                                                                    (address
                                                                      date))))))))
                                                   (alt header-circum
                                                        (((headers ((1 given)))
                                                          (headers
                                                            ((2
                                                              {^ ^ circum addition})
                                                             (2
                                                              ((punctuation
                                                                 ((before
                                                                    ","))))))))
                                                         ((headers
                                                            ((1
                                                              {^ ^ circum addition}))))))))))
                                           ((alt circum-position-unspecified
                                                 (((end-adverbial-5 given)
                                                   (front-adverbial-2
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1 given)
                                                   (end-adverbial-5
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ","))))))))))
                                                  ((end-adverbial-4 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-4
                                                     {^ circum addition}))
                                                  ((end-adverbial-3 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-3
                                                     {^ circum addition}))
                                                  ((end-adverbial-2 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1 given)
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))
                                                   (end-adverbial-2
                                                     {^ circum addition}))
                                                  ((end-adverbial-1 given)
                                                   (front-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((punctuation
                                                                 ((after ","))))))))))
                                                  ((end-adverbial-1
                                                     {^ circum addition})
                                                   (opt ((circum
                                                           ((addition
                                                              ((synt-funct
                                                                 #(under
                                                                   disjunct))
                                                               (punctuation
                                                                 ((before
                                                                    ",")))))))))))))))))))))
                       (alt comparison-circum
                            (:demo "Is there a comparison circumstantial?")
                            (((circum ((comparison none))))
                             ((circum
                                ((comparison given)
                                 (comparison
                                   ((question-prep
                                      ((lex ((alt (given none))))))
                                    (question-pronoun
                                      ((lex ((alt (given "how"))))))
                                    (relative-marker
                                      ((lex ((alt (given none))))))
                                    (question-embedded ((alt (given no))))
                                    (relative-embedded ((alt (given no))))
                                    (synt-funct sent-adjunct)
                                    (alt cat-comparison-sent-adjunct
                                         (:index cat)
                                         (((cat pp)
                                           (alt compar-polarity
                                                (((comp-polarity +)
                                                  (prep ((lex ((alt compar-prep+
                                                                    (given "like")))))))
                                                 ((comp-polarity -)
                                                  (prep ((lex ((alt compar-prep-
                                                                    (given "unlike"))))))))))))))))
                              (alt map-comparison-sent-adjunct
                                   (((circum ((comparison ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum comparison position))
                                          (((circum
                                              ((comparison
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum comparison}))
                                                  ((front-adverbial-1
                                                     {^ circum comparison})))))
                                           ((circum
                                              ((comparison
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum comparison}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum comparison}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum comparison}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum comparison}))
                                                  ((end-adverbial-1
                                                     {^ circum comparison})))))
                                           ((circum
                                              ((comparison
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum comparison})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum comparison}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum comparison})
                                            (opt ((circum
                                                    ((comparison
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum comparison})
                                            (opt ((circum
                                                    ((comparison
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum comparison})
                                            (opt ((circum
                                                    ((comparison
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((comparison
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum comparison}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum comparison})
                                            (opt ((circum
                                                    ((comparison
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((comparison
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum comparison}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum comparison})
                                            (opt ((circum
                                                    ((comparison
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((comparison
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum comparison}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum comparison})
                                            (opt ((circum
                                                    ((comparison
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum comparison})
                                            (opt ((circum
                                                    ((comparison
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt concession-circum
                            (:demo "Is there a concession circumstantial?")
                            (((circum ((concession none))))
                             ((circum
                                ((concession given)
                                 (concession
                                   ((synt-funct disjunct)
                                    (alt cat-concession-disjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "in spite of")))))))
                                          ((cat clause)
                                           (mood ((alt concession-mood
                                                       (bound-adverbial
                                                         present-participle
                                                         past-participle
                                                         verbless))))
                                           (binder
                                             ((lex ((alt (given "although")))))))))))))
                              (alt map-concession-disjunct
                                   (((circum ((concession ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum concession position))
                                          (((circum
                                              ((concession
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum concession}))
                                                  ((front-adverbial-1
                                                     {^ circum concession})))))
                                           ((circum
                                              ((concession
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum concession}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum concession}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum concession}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum concession}))
                                                  ((end-adverbial-1
                                                     {^ circum concession})))))
                                           ((circum
                                              ((concession
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum concession})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum concession}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum concession})
                                            (opt ((circum
                                                    ((concession
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum concession})
                                            (opt ((circum
                                                    ((concession
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum concession})
                                            (opt ((circum
                                                    ((concession
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((concession
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum concession}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum concession})
                                            (opt ((circum
                                                    ((concession
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((concession
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum concession}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum concession})
                                            (opt ((circum
                                                    ((concession
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((concession
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum concession}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum concession})
                                            (opt ((circum
                                                    ((concession
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum concession})
                                            (opt ((circum
                                                    ((concession
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt contrast-circum
                            (:demo "Is there a contrast circumstantial?")
                            (((circum ((contrast none))))
                             ((circum
                                ((contrast given)
                                 (contrast
                                   ((synt-funct disjunct)
                                    (alt cat-contrast-disjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "in contrast to")))))))
                                          ((cat clause)
                                           (mood bound-adverbial)
                                           (binder
                                             ((lex ((alt (given "whereas")))))))))))))
                              (alt map-contrast-disjunct
                                   (((circum ((contrast ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum contrast position))
                                          (((circum
                                              ((contrast
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum contrast}))
                                                  ((front-adverbial-1
                                                     {^ circum contrast})))))
                                           ((circum
                                              ((contrast
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum contrast}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum contrast}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum contrast}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum contrast}))
                                                  ((end-adverbial-1
                                                     {^ circum contrast})))))
                                           ((circum
                                              ((contrast
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum contrast})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum contrast}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum contrast})
                                            (opt ((circum
                                                    ((contrast
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum contrast})
                                            (opt ((circum
                                                    ((contrast
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum contrast})
                                            (opt ((circum
                                                    ((contrast
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((contrast
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum contrast}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum contrast})
                                            (opt ((circum
                                                    ((contrast
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((contrast
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum contrast}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum contrast})
                                            (opt ((circum
                                                    ((contrast
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((contrast
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum contrast}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum contrast})
                                            (opt ((circum
                                                    ((contrast
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum contrast})
                                            (opt ((circum
                                                    ((contrast
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt exception-circum
                            (:demo "Is there a exception circumstantial?")
                            (((circum ((exception none))))
                             ((circum
                                ((exception given)
                                 (exception
                                   ((synt-funct disjunct)
                                    (alt cat-exception-disjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "except")))))))
                                          ((cat clause)
                                           (mood present-participle)
                                           (binder
                                             ((lex ((alt (given "except")))))))))))))
                              (alt map-exception-disjunct
                                   (((circum ((exception ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum exception position))
                                          (((circum
                                              ((exception
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum exception}))
                                                  ((front-adverbial-1
                                                     {^ circum exception})))))
                                           ((circum
                                              ((exception
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum exception}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum exception}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum exception}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum exception}))
                                                  ((end-adverbial-1
                                                     {^ circum exception})))))
                                           ((circum
                                              ((exception
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum exception})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum exception}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum exception})
                                            (opt ((circum
                                                    ((exception
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum exception})
                                            (opt ((circum
                                                    ((exception
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum exception})
                                            (opt ((circum
                                                    ((exception
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((exception
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum exception}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum exception})
                                            (opt ((circum
                                                    ((exception
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((exception
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum exception}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum exception})
                                            (opt ((circum
                                                    ((exception
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((exception
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum exception}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum exception})
                                            (opt ((circum
                                                    ((exception
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum exception})
                                            (opt ((circum
                                                    ((exception
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt substitution-circum
                            (:demo "Is there a substitution circumstantial?")
                            (((circum ((substitution none))))
                             ((circum
                                ((substitution given)
                                 (substitution
                                   ((synt-funct disjunct)
                                    (alt cat-substitution-disjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "instead of")))))))
                                          ((cat clause)
                                           (mood ((alt (present-participle
                                                         bare-infinitive))))
                                           (binder
                                             ((lex ((alt (given "rather than")))))))))))))
                              (alt map-substitution-disjunct
                                   (((circum
                                       ((substitution ((position given)))))
                                     (alt circum-position-given
                                          (:index
                                            (circum substitution position))
                                          (((circum
                                              ((substitution
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum substitution}))
                                                  ((front-adverbial-1
                                                     {^ circum substitution})))))
                                           ((circum
                                              ((substitution
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum substitution}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum substitution}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum substitution}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum substitution}))
                                                  ((end-adverbial-1
                                                     {^ circum substitution})))))
                                           ((circum
                                              ((substitution
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum substitution})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum substitution}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum substitution})
                                            (opt ((circum
                                                    ((substitution
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum substitution})
                                            (opt ((circum
                                                    ((substitution
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum substitution})
                                            (opt ((circum
                                                    ((substitution
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((substitution
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum substitution}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum substitution})
                                            (opt ((circum
                                                    ((substitution
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((substitution
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum substitution}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum substitution})
                                            (opt ((circum
                                                    ((substitution
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((substitution
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum substitution}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum substitution})
                                            (opt ((circum
                                                    ((substitution
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum substitution})
                                            (opt ((circum
                                                    ((substitution
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt condition-circum
                            (:demo "Is there a condition circumstantial?")
                            (((circum ((condition none))))
                             ((circum
                                ((condition given)
                                 (condition
                                   ((synt-funct disjunct)
                                    (alt cat-condition-disjunct
                                         (((cat clause)
                                           (mood ((alt condition-mood
                                                       (bound-adverbial
                                                         past-participle
                                                         verbless))))
                                           (alt cond-polarity
                                                (:index polarity)
                                                (((cond-polarity +)
                                                  (binder
                                                    ((lex ((alt (given "if")))))))
                                                 ((cond-polarity -)
                                                  (binder
                                                    ((lex ((alt (given "unless"))))))))))))))))
                              (alt map-condition-disjunct
                                   (((circum ((condition ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum condition position))
                                          (((circum
                                              ((condition
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum condition}))
                                                  ((front-adverbial-1
                                                     {^ circum condition})))))
                                           ((circum
                                              ((condition
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum condition}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum condition}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum condition}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum condition}))
                                                  ((end-adverbial-1
                                                     {^ circum condition})))))
                                           ((circum
                                              ((condition
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum condition})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum condition}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum condition})
                                            (opt ((circum
                                                    ((condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum condition})
                                            (opt ((circum
                                                    ((condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum condition})
                                            (opt ((circum
                                                    ((condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum condition}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum condition})
                                            (opt ((circum
                                                    ((condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum condition}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum condition})
                                            (opt ((circum
                                                    ((condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum condition}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum condition})
                                            (opt ((circum
                                                    ((condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum condition})
                                            (opt ((circum
                                                    ((condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt concessive-condition-circum
                            (:demo "Is there a concessive-condition circumstantial?")
                            (((circum ((concessive-condition none))))
                             ((circum
                                ((concessive-condition given)
                                 (concessive-condition
                                   ((synt-funct disjunct)
                                    (alt cat-concessive-condition-disjunct
                                         (((cat clause)
                                           (mood ((alt concessive-condition-mood
                                                       (bound-adverbial
                                                         past-participle
                                                         present-participle
                                                         verbless))))
                                           (binder
                                             ((lex ((alt (given "even if")))))))))))))
                              (alt map-concessive-condition-disjunct
                                   (((circum
                                       ((concessive-condition
                                          ((position given)))))
                                     (alt circum-position-given
                                          (:index
                                            (circum
                                              concessive-condition
                                              position))
                                          (((circum
                                              ((concessive-condition
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum concessive-condition}))
                                                  ((front-adverbial-1
                                                     {^ circum concessive-condition})))))
                                           ((circum
                                              ((concessive-condition
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum concessive-condition}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum concessive-condition}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum concessive-condition}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum concessive-condition}))
                                                  ((end-adverbial-1
                                                     {^ circum concessive-condition})))))
                                           ((circum
                                              ((concessive-condition
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum concessive-condition})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum concessive-condition}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum concessive-condition})
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum concessive-condition})
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum concessive-condition})
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum concessive-condition}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum concessive-condition})
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum concessive-condition}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum concessive-condition})
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum concessive-condition}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum concessive-condition})
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum concessive-condition})
                                            (opt ((circum
                                                    ((concessive-condition
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt inclusion-circum
                            (:demo "Is there a inclusion circumstantial?")
                            (((circum ((inclusion none))))
                             ((circum
                                ((inclusion given)
                                 (inclusion
                                   ((synt-funct disjunct)
                                    (alt cat-inclusion-disjunct
                                         (:index cat)
                                         (((cat pp)
                                           (prep ((lex ((alt (given "including")))))))
                                          ((cat clause)
                                           (binder
                                             ((lex ((alt (given "including"))))))
                                           (mood present-participle))
                                          ((cat clause)
                                           (binder
                                             ((lex ((alt (given "including"))))))
                                           (mood verbless))))))))
                              (alt map-inclusion-disjunct
                                   (((circum ((inclusion ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum inclusion position))
                                          (((circum
                                              ((inclusion
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum inclusion}))
                                                  ((front-adverbial-1
                                                     {^ circum inclusion})))))
                                           ((circum
                                              ((inclusion
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum inclusion}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum inclusion}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum inclusion}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum inclusion}))
                                                  ((end-adverbial-1
                                                     {^ circum inclusion})))))
                                           ((circum
                                              ((inclusion
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2
                                                       {^ ^ circum inclusion})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum inclusion}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum inclusion})
                                            (opt ((circum
                                                    ((inclusion
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum inclusion})
                                            (opt ((circum
                                                    ((inclusion
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum inclusion})
                                            (opt ((circum
                                                    ((inclusion
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((inclusion
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum inclusion}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum inclusion})
                                            (opt ((circum
                                                    ((inclusion
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((inclusion
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum inclusion}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum inclusion})
                                            (opt ((circum
                                                    ((inclusion
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((inclusion
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum inclusion}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum inclusion})
                                            (opt ((circum
                                                    ((inclusion
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum inclusion})
                                            (opt ((circum
                                                    ((inclusion
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt co-event-circum
                            (:demo "Is there a co-event circumstantial?")
                            (((circum ((co-event none))))
                             ((circum
                                ((co-event given)
                                 (co-event
                                   ((synt-funct disjunct)
                                    (alt cat-co-event-disjunct
                                         (((cat clause)
                                           (alt co-event-habitual
                                                (:index habitual)
                                                (((habitual none)
                                                  (mood ((alt co-event-mood
                                                              (present-participle
                                                                past-participle
                                                                verbless))))
                                                  (binder
                                                    ((alt co-event-binder
                                                          (none ((lex given)))))))
                                                 ((habitual #(under yes))
                                                  (mood ((alt co-event-habitual-mood
                                                              (bound-adverbial
                                                                verbless))))
                                                  (binder
                                                    ((lex ((alt (given "whenever"))))))))))))))))
                              (alt map-co-event-disjunct
                                   (((circum ((co-event ((position given)))))
                                     (alt circum-position-given
                                          (:index (circum co-event position))
                                          (((circum
                                              ((co-event
                                                 ((position front)
                                                  (opt ((punctuation
                                                          ((after ",")))))))))
                                            (alt front-circum
                                                 (((front-adverbial-1 given)
                                                   (front-adverbial-2
                                                     {^ circum co-event}))
                                                  ((front-adverbial-1
                                                     {^ circum co-event})))))
                                           ((circum
                                              ((co-event
                                                 ((position end)
                                                  (opt ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (alt end-circum
                                                 (((end-adverbial-4 given)
                                                   (end-adverbial-5
                                                     {^ circum co-event}))
                                                  ((end-adverbial-3 given)
                                                   (end-adverbial-4
                                                     {^ circum co-event}))
                                                  ((end-adverbial-2 given)
                                                   (end-adverbial-3
                                                     {^ circum co-event}))
                                                  ((end-adverbial-1 given)
                                                   (end-adverbial-2
                                                     {^ circum co-event}))
                                                  ((end-adverbial-1
                                                     {^ circum co-event})))))
                                           ((circum
                                              ((co-event
                                                 ((position header)
                                                  (cat ((alt header-cat
                                                             (address
                                                               date))))))))
                                            (alt header-circum
                                                 (((headers ((1 given)))
                                                   (headers
                                                     ((2 {^ ^ circum co-event})
                                                      (2
                                                       ((punctuation
                                                          ((before ","))))))))
                                                  ((headers
                                                     ((1
                                                       {^ ^ circum co-event}))))))))))
                                    ((alt circum-position-unspecified
                                          (((end-adverbial-5 given)
                                            (front-adverbial-2
                                              {^ circum co-event})
                                            (opt ((circum
                                                    ((co-event
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1 given)
                                            (end-adverbial-5
                                              {^ circum co-event})
                                            (opt ((circum
                                                    ((co-event
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))
                                           ((end-adverbial-4 given)
                                            (front-adverbial-1
                                              {^ circum co-event})
                                            (opt ((circum
                                                    ((co-event
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((co-event
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-4
                                              {^ circum co-event}))
                                           ((end-adverbial-3 given)
                                            (front-adverbial-1
                                              {^ circum co-event})
                                            (opt ((circum
                                                    ((co-event
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((co-event
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-3
                                              {^ circum co-event}))
                                           ((end-adverbial-2 given)
                                            (front-adverbial-1
                                              {^ circum co-event})
                                            (opt ((circum
                                                    ((co-event
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1 given)
                                            (opt ((circum
                                                    ((co-event
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before ",")))))))))
                                            (end-adverbial-2
                                              {^ circum co-event}))
                                           ((end-adverbial-1 given)
                                            (front-adverbial-1
                                              {^ circum co-event})
                                            (opt ((circum
                                                    ((co-event
                                                       ((punctuation
                                                          ((after ","))))))))))
                                           ((end-adverbial-1
                                              {^ circum co-event})
                                            (opt ((circum
                                                    ((co-event
                                                       ((synt-funct
                                                          #(under disjunct))
                                                        (punctuation
                                                          ((before
                                                             ","))))))))))))))))))
                       (alt result-circum
                            (:demo "Is there a result circumstantial?")
                            (((circum ((result none))))
                             ((circum
                                ((result given)
                                 (result
                                   ((synt-funct disjunct)
                                    (opt ((punctuation ((before ",")))))
                                    (alt cat-result-disjunct
                                         (((cat clause)
                                           (alt result-mood
                                                (((mood bound-adverbial)
                                                  (binder
                                                    ((lex ((alt (given "so")))))))
                                                 ((mood to-infinitive)
                                                  (binder none)))))))))))
                              (final-adverbial {^ circum result}))))
                       (alt header
                            (:index headers)
                            (((headers none))
                             ((headers given)
                              (headers ((fset (1 2))))
                              (alt last-header
                                   (((headers ((2 given)))
                                     (headers
                                       ((2 ((punctuation ((after "--"))))))))
                                    ((headers ((1 given)))
                                     (headers
                                       ((1 ((punctuation ((after "--"))))))))))
                              (alt next-to-header
                                   (((front-adverbial-1 given)
                                     (front-adverbial-1
                                       ((punctuation ((capitalize yes))))))
                                    ((complex none)
                                     (synt-roles
                                       ((subject given)
                                        (subject
                                          ((punctuation
                                             ((capitalize yes))))))))
                                    ((complex given)
                                     (alt complex-next-to-header
                                          (:wait {^ distinct car synt-roles})
                                          (((distinct
                                              ((car ((synt-roles
                                                       ((subject given)
                                                        (subject
                                                          ((punctuation
                                                             ((capitalize
                                                                yes))))))))))))
                                           ((distinct
                                              ((car ((distinct
                                                       ((car ((synt-roles
                                                                ((subject
                                                                   given)
                                                                 (subject
                                                                   ((punctuation
                                                                      ((capitalize
                                                                         yes)))))))))))))))))))))))))))
                (relaters ((fset (time cond))))
                (alt time-relater
                     (:demo "Is there a time-relater?")
                     (((relaters ((time none))))
                      ((relaters ((time given)))
                       (front-adverbial-1 {^ relaters time})
                       (relaters
                         ((time ((cat adv)
                                 (synt-funct conjunct)
                                 (punctuation ((after ","))))))))))
                (alt cond-relater
                     (:demo "Is there a cond-relater?")
                     (((relaters ((cond none))))
                      ((relaters ((cond given)))
                       (front-adverbial-2 {^ relaters cond})
                       (relaters
                         ((cond ((cat adv) (synt-funct conjunct))))))))
                (pattern
                  (dots stop-header
                        dots
                        front-adverbial-1
                        front-adverbial-2
                        dots
                        start
                        dots
                        stop-kernel
                        end-adverbial-1
                        end-adverbial-2
                        end-adverbial-3
                        end-adverbial-4
                        end-adverbial-5))
                (alt mood
                     (:index mood)
                     (:demo "Deciding between mood finite and non-finite")
                     (((mood finite)
                       (alt finite
                            (:index mood)
                            (:demo "Is the clause declarative, interrogative, relative or subordinate?")
                            (((mood declarative)
                              (generic-mood declarative)
                              (pattern
                                ({^ headers
                                    1}
                                    {^
                                    headers
                                    2}
                                    stop-header
                                    dots
                                    start
                                    dots)))
                             ((mood interrogative)
                              (generic-mood interrogative)
                              (scope ((gap yes)))
                              (alt (((mood wh) (dative-move no))
                                    ((mood yes-no))))
                              (process ((interrogative {^2 mood})))
                              (cset ((- fronted-aux)))
                              (alt aux
                                   (:wait {^ verb tensed-feature})
                                   (((fronted-aux
                                       ((person
                                          {^2
                                          verb
                                          tensed-feature
                                          person})
                                        (number
                                          {^2
                                          verb
                                          tensed-feature
                                          number})
                                        (ending
                                          {^2
                                          verb
                                          tensed-feature
                                          ending})
                                        (tense {^2 verb tensed-feature tense})
                                        (cat {^2 verb tensed-feature cat})
                                        (lex {^2
                                             verb
                                             tensed-feature
                                             lex})))))))
                             ((mood bound)
                              (generic-mood declarative)
                              (pattern
                                (stop-header dots binder dots start dots))
                              (binder ((cat conj)))
                              (alt bound-moods
                                   (:index mood)
                                   (((mood bound-nominal)
                                     (binder
                                       ((lex ((alt (given "that"
                                                          "whether"
                                                          "if"))))))
                                     (alt bound-scoped
                                          (:index scoped)
                                          (:wait scoped)
                                          (((scoped no))
                                           ((scoped #(under yes))
                                            (binder ((gap yes))))))
                                     (alt mood-bound-nominal
                                          (:index mood)
                                          (((mood bound-nominal-declarative))
                                           ((mood bound-nominal-subjunctive)
                                            (modality none)
                                            (epistemic-modality none)
                                            (deontic-modality none)
                                            (process ((ending root)))))))
                                    ((mood bound-adverbial)))))
                             ((mood relative)
                              (generic-mood relative)
                              (scope ((gap yes)))))))
                      ((mood non-finite)
                       (modality none)
                       (epistemic-modality none)
                       (deontic-modality none)
                       (alt non-finite-moods
                            (:index mood)
                            (((mood imperative)
                              (generic-mood imperative)
                              (process ((ending root) (voice active)))
                              (innermost-role ((alt (none ((gap yes))))))
                              (pattern (stop-header dots start dots)))
                             ((pattern (stop-header binder dots start dots))
                              (generic-mood embedded-mood)
                              (alt non-finite-binder
                                   (((binder none)) ((binder ((cat conj))))))
                              (alt embedded-moods
                                   (:index mood)
                                   (((mood present-participle)
                                     (process ((ending present-participle))))
                                    ((mood past-participle)
                                     (process
                                       ((ending past-participle)
                                        (tensed-feature ((gap yes)))
                                        (voice passive))))
                                    ((mood verbless)
                                     (process ((type ascriptive) (gap yes))))
                                    ((mood #(under bare-infinitive))
                                     (process ((ending root))))
                                    ((mood infinitive)
                                     (process ((ending infinitive)))
                                     (alt infinitive
                                          (((mood #(under for-to-infinitive))
                                            (pattern
                                              (stop-header
                                                dots
                                                for
                                                start
                                                dots))
                                            (for ((cat prep) (lex "for"))))
                                           ((mood infinitive)))))))))))))
                (cset ((- stop-header start stop-kernel)))
                (pattern (dots (* final-adverbial))))))
         ((cat adj))
         ((cat adv)
          (generic-cat adv)
          (complex none)
          (alt adv-type
               (:index cat)
               (((cat #(under detensifier))
                 (lex ((ralt ("quite" "pretty" "rather" "somehow")))))
                ((cat #(under intensifier))
                 (lex ((ralt ("very" "extremely")))))
                ((cat #(under adv-p))
                 (pattern (head compl))
                 (cset (compl))
                 (head ((cat adv))))
                ((cat adv)))))
         ((cat phrase))
         ((cat article))
         ((cat pronoun))
         ((cat simple-cardinal)
          (complex none)
          (alt cardinal-value
               (((value given)
                 (control
                   (and (integer? @{^ value})
                        (> @{^ value} 0)
                        (< @{^ value} 11)))
                 (digit no))
                ((digit yes))
                ((digit #(under roman))))))
         ((cat simple-ordinal)
          (complex none)
          (alt (((value given)
                 (control
                   (and (integer? @{^ value})
                        (> @{^ value} 0)
                        (< @{^ value} 11)))
                 (digit no))
                ((value +)
                 (lex ((ralt ("next" "following" "subsequent")))))
                ((value -) (lex ((ralt ("preceding")))))
                ((value <>) (lex "other"))
                ((value last) (lex "last"))
                ((digit yes))
                ((digit #(under roman))))))
         ((cat compound-cardinal)
          (value {^ numeral value})
          (numeral ((cat cardinal)))
          (alt compound-cardinal-cat
               (((complement ((cat adj)))
                 (pattern (numeral complement)))
                ((complement ((cat pp)))
                 (pattern (numeral))
                 ({^} ((alt compound-cardinal-matrix-cat
                            (((cat #(under common))
                              (pattern
                                (dots head {^ cardinal complement} dots)))
                             ((cat #(under measure))
                              (pattern
                                (dots unit
                                      {^
                                      quantity
                                      complement}
                                      dots)))))))))))
         ((cat compound-ordinal)
          (value {^ numeral value})
          (numeral ((cat ordinal)))
          (alt compound-ordinal-cat
               (((complement ((cat adj)))
                 (pattern (numeral complement)))
                ((complement ((cat pp)))
                 (pattern (numeral))
                 ({^} ((alt compound-ordinal-matrix-cat
                            (((cat #(under common))
                              (pattern
                                (dots head {^ ordinal complement} dots)))
                             ((pattern
                                (dots unit {^ quantity complement} dots))
                              (cat #(under measure)))))))))))
         ((cat #(under score))
          (win ((cat cardinal) (digit yes)))
          (lose ((cat cardinal) (digit yes)))
          (to ((cat phrase) (lex "-")))
          (pattern (win to lose)))

         ((cat verb))
         ((cat punctuation))
         ((cat prep))
         ((cat conj))
         ((cat relpro))
         ((cat modal))
         
         ))))

