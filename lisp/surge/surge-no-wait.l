(setq *u-grammar*
'((ALT TOP-LEVEL-CAT 
  (((CAT #(UNDER DS))
    (ALT SIMPLE (:INDEX SIMPLE)
     (((SIMPLE YES) (DIRECTIVE NONE) (SUBORDINATE NONE)
       (CONNECTIVE NONE) (CSET ((= PC))) (PATTERN (PC)))
      ((SIMPLE NO) (CSET ((= CONNECTIVE DIRECTIVE SUBORDINATE)))
       (ALT CONNECTIVE
        (((CONNECTIVE NONE) (SUBORDINATE NONE) (PATTERN (DIRECTIVE)))
         ((CONNECTIVE ((CAT CONNECTIVE) (BREAK-SENTENCE NO)))
          (SUBORDINATE GIVEN)
          (SUBORDINATE ((PUNCTUATION ((AFTER ",")))))
          (ALT DS-ORDER 
           (:INDEX (CONNECTIVE ORDER))
           (((CONNECTIVE ((ORDER DCS)))
             (PATTERN (DIRECTIVE CONNECTIVE SUBORDINATE)))
            ((CONNECTIVE ((ORDER SCD)))
             (PATTERN (SUBORDINATE CONNECTIVE DIRECTIVE))))))
         ((CONNECTIVE ((CAT CONNECTIVE) (BREAK-SENTENCE YES)))
          (SUBORDINATE GIVEN)
          (PATTERN (SUBORDINATE CONNECTIVE DIRECTIVE))
          (CONNECTIVE ((PUNCTUATION ((CAPITALIZE YES)))))
          (SUBORDINATE ((PUNCTUATION ((AFTER "."))))))
         ((CONNECTIVE SENTENCE) (SUBORDINATE GIVEN)
          (PATTERN (SUBORDINATE DIRECTIVE))
          (DIRECTIVE ((PUNCTUATION ((CAPITALIZE YES)))))
          (SUBORDINATE ((PUNCTUATION ((AFTER "."))))))))))))
   ((CAT #(UNDER CONNECTIVE)) (PATTERN (HEAD))
    (HEAD ((LEX {^ ^ LEX}) (CAT CONJ)))
    (ALT CONNECTIVE-LEX (:INDEX (HEAD LEX))
     (((HEAD ((LEX "so"))) (ORDER SCD))
      ((HEAD ((LEX "and"))) (ORDER SCD))
      ((HEAD ((LEX "since"))) (ORDER DCS))
      ((HEAD ((LEX "because"))) (ORDER DCS))
      ((HEAD ((LEX "although"))) (ORDER DCS))
      ((HEAD ((LEX "but"))) (ORDER SCD))
      ((HEAD ((LEX "therefore"))) (ORDER SCD)))))
   ((CAT SIMPLE-CLAUSE) (GENERIC-CAT CLAUSE) (COMPLEX NONE)
    (VERB {^ PROCESS}) (PROC {^ PROCESS}) (PARTIC {^ PARTICIPANTS})
    (CIRCUM {^ CIRCUMSTANCES}) (PRED-MODIF {^ PREDICATE-MODIFIERS})
    (PROCESS ((TYPE {^ PROCESS-TYPE})))
    (PROCESS-TYPE {^ PROCESS PROCESS-TYPE})
    (LEX-ROLES {^ LEXICAL-ROLES})
    (PARTICIPANTS
     ((FSET
       (AGENT AFFECTED CREATED RANGE PROCESSOR PHENOMENON SAYER
        ADDRESSEE VERBALIZATION CARRIER ATTRIBUTE IDENTIFIED IDENTIFIER
        LOCATED LOCATION TIME POSSESSOR POSSESSED))))
    (ALT TYPE-OF-ROLES
     (((LEXICAL-ROLES NONE) (PARTIC GIVEN))
      ((LEXICAL-ROLES GIVEN) (PARTIC NONE) (PROCESS-TYPE LEXICAL))
      ((SYNT-ROLES GIVEN) (PARTIC NONE) (PROCESS-TYPE SYNTACTIC))
      ((LEXICAL-ROLES NONE) (PARTIC NONE)
       (ALT
        (((PROCESS-TYPE NATURAL-PHENOM))
         ((MOOD #(UNDER IMPERATIVE))
          (PROCESS
           ((ALT
             (((TYPE #(UNDER MATERIAL)) (EFFECTIVE #(UNDER NO)))
              ((TYPE #(UNDER MENTAL)) (TRANSITIVE #(UNDER NO))))))))
         ((PARTIC ANY)))))))
    (OBLIQUE ((FSET (1 2 3 4 5 6 7 8))))
    (SYNT-ROLES
     ((FSET
       (SUBJECT OBJECT IOBJECT SUBJ-COMP OBJ-COMP DATIVE BY-OBJ))))
    (INNERMOST-ROLE {^ OBLIQUE 1})
    (ALT MOOD (:INDEX MOOD)
     (:DEMO "Deciding between mood finite and non-finite")
     (((MOOD FINITE)
       (ALT FINITE (:INDEX MOOD)
        (:DEMO
         "Is the clause declarative, interrogative, relative or subordinate?")
        (((MOOD DECLARATIVE) (GENERIC-MOOD DECLARATIVE)
          (PATTERN
           ({^ HEADERS 1} {^ HEADERS 2} STOP-HEADER DOTS START DOTS)))
         ((MOOD INTERROGATIVE) (GENERIC-MOOD INTERROGATIVE)
          (SCOPE ((GAP YES)))
          (ALT (((MOOD WH) (DATIVE-MOVE NO)) ((MOOD YES-NO))))
          (PROCESS ((INTERROGATIVE {^ ^ MOOD})))
          (CSET ((- FRONTED-AUX)))
          (ALT AUX 
           (((FRONTED-AUX
              ((PERSON {^ ^ VERB TENSED-FEATURE PERSON})
               (NUMBER {^ ^ VERB TENSED-FEATURE NUMBER})
               (ENDING {^ ^ VERB TENSED-FEATURE ENDING})
               (TENSE {^ ^ VERB TENSED-FEATURE TENSE})
               (CAT {^ ^ VERB TENSED-FEATURE CAT})
               (LEX {^ ^ VERB TENSED-FEATURE LEX})))))))
         ((MOOD BOUND) (GENERIC-MOOD DECLARATIVE)
          (PATTERN (STOP-HEADER DOTS BINDER DOTS START DOTS))
          (BINDER ((CAT CONJ)))
          (ALT BOUND-MOODS (:INDEX MOOD)
           (((MOOD BOUND-NOMINAL)
             (BINDER ((LEX ((ALT (GIVEN "that" "whether" "if"))))))
             (ALT BOUND-SCOPED (:INDEX SCOPED) 
              (((SCOPED NO))
               ((SCOPED #(UNDER YES)) (BINDER ((GAP YES))))))
             (ALT MOOD-BOUND-NOMINAL (:INDEX MOOD)
              (((MOOD BOUND-NOMINAL-DECLARATIVE))
               ((MOOD BOUND-NOMINAL-SUBJUNCTIVE) (MODALITY NONE)
                (EPISTEMIC-MODALITY NONE) (DEONTIC-MODALITY NONE)
                (PROCESS ((ENDING ROOT)))))))
            ((MOOD BOUND-ADVERBIAL)))))
         ((MOOD RELATIVE) (GENERIC-MOOD RELATIVE)
          (SCOPE ((GAP YES)))))))
      ((MOOD NON-FINITE) (MODALITY NONE) (EPISTEMIC-MODALITY NONE)
       (DEONTIC-MODALITY NONE)
       (ALT NON-FINITE-MOODS (:INDEX MOOD)
        (((MOOD IMPERATIVE) (GENERIC-MOOD IMPERATIVE)
          (PROCESS ((ENDING ROOT) (VOICE ACTIVE)))
          (INNERMOST-ROLE ((ALT (NONE ((GAP YES))))))
          (PATTERN (STOP-HEADER DOTS START DOTS)))
         ((PATTERN (STOP-HEADER BINDER DOTS START DOTS))
          (GENERIC-MOOD EMBEDDED-MOOD)
          (ALT NON-FINITE-BINDER
           (((BINDER NONE)) ((BINDER ((CAT CONJ))))))
          (ALT EMBEDDED-MOODS (:INDEX MOOD)
           (((MOOD PRESENT-PARTICIPLE)
             (PROCESS ((ENDING PRESENT-PARTICIPLE))))
            ((MOOD PAST-PARTICIPLE)
             (PROCESS
              ((ENDING PAST-PARTICIPLE) (TENSED-FEATURE ((GAP YES)))
               (VOICE PASSIVE))))
            ((MOOD VERBLESS) (PROCESS ((TYPE ASCRIPTIVE) (GAP YES))))
            ((MOOD #(UNDER BARE-INFINITIVE)) (PROCESS ((ENDING ROOT))))
            ((MOOD INFINITIVE) (PROCESS ((ENDING INFINITIVE)))
             (ALT INFINITIVE
              (((MOOD #(UNDER FOR-TO-INFINITIVE))
                (PATTERN (STOP-HEADER DOTS FOR START DOTS))
                (FOR ((CAT PREP) (LEX "for"))))
               ((MOOD INFINITIVE)))))))))))))
    (ALT TRANSITIVITY (:INDEX PROCESS-TYPE)
     (:DEMO "Is the process simple or composite?")
     (((PROCESS-TYPE LEXICAL) (PROCESS ((SUBCAT GIVEN)))
       (OBLIQUE {^ PROCESS SUBCAT}))
      ((PROCESS-TYPE SIMPLE-PROCESS)
       (ALT SIMPLE-PROCESS (:INDEX PROCESS-TYPE)
        (((PROCESS-TYPE MATERIAL)
          (PARTICIPANTS ((FSET (AGENT AFFECTED CREATED RANGE))))
          (ALT MATERIAL-SIMPLE-AGENTIVE (:INDEX (PROCESS AGENTIVE))
           (((PROCESS ((AGENTIVE YES)))
             (OBLIQUE ((FSET (1 2)) (1 {^ ^ PARTICIPANTS AGENT})))
             (ALT EFFECTIVE (:INDEX (PROCESS EFFECTIVE))
              (((PROCESS ((EFFECTIVE YES)))
                (ALT EFFECT-TYPE (:INDEX (PROCESS EFFECT-TYPE))
                 (((PROCESS ((EFFECT-TYPE DISPOSITIVE)))
                   (PARTICIPANTS
                    ((AFFECTED GIVEN) (FSET (AGENT AFFECTED))))
                   (OBLIQUE ((2 {^ ^ PARTICIPANTS AFFECTED}))))
                  ((PROCESS ((EFFECT-TYPE CREATIVE)))
                   (PARTICIPANTS
                    ((CREATED GIVEN) (FSET (AGENT CREATED))))
                   (OBLIQUE ((2 {^ ^ PARTICIPANTS CREATED})))))))
               ((PROCESS ((EFFECTIVE NO) (AGENTIVE YES)))
                (PARTICIPANTS ((FSET (AGENT RANGE))))
                (ALT RANGE-TRANSITIVE (:INDEX (PARTICIPANTS RANGE))
                 (((PARTICIPANTS ((RANGE GIVEN)))
                   (OBLIQUE ((2 {^ ^ PARTICIPANTS RANGE}))))
                  ((PARTICIPANTS ((RANGE NONE)))
                   (OBLIQUE ((FSET (1)))))))))))
            ((PROCESS ((AGENTIVE NO) (EFFECTIVE YES)))
             (OBLIQUE ((FSET (1))))
             (ALT AF-TYPE (:INDEX (PROCESS EFFECT-TYPE))
              (((PROCESS ((EFFECT-TYPE DISPOSITIVE)))
                (PARTICIPANTS ((FSET (AFFECTED))))
                (OBLIQUE ((1 {^ ^ PARTICIPANTS AFFECTED}))))
               ((PROCESS ((EFFECT-TYPE CREATIVE)))
                (PARTICIPANTS ((FSET (CREATED))))
                (OBLIQUE ((1 {^ ^ PARTICIPANTS CREATED}))))))))))
         ((PROCESS-TYPE MENTAL)
          (PARTICIPANTS ((FSET (PROCESSOR PHENOMENON))))
          (OBLIQUE
           ((FSET (1 2)) (1 {^ ^ PARTICIPANTS PROCESSOR})
            (2 {^ ^ PARTICIPANTS PHENOMENON})))
          (ALT MENTAL-TRANSITIVE (:INDEX (PROCESS TRANSITIVE))
           (((PROCESS ((TRANSITIVE YES)))
             (PARTICIPANTS ((PHENOMENON ANY))))
            ((PROCESS ((TRANSITIVE NO)))
             (PARTICIPANTS ((PHENOMENON NONE)))))))
         ((PROCESS-TYPE VERBAL)
          (PARTICIPANTS ((FSET (SAYER ADDRESSEE VERBALIZATION))))
          (OBLIQUE ((FSET (1 2 3))))
          (ALT SAYER-PRESENT
           (((PARTICIPANTS ((SAYER NONE))))
            ((PARTICIPANTS ((SAYER GIVEN)))
             (OBLIQUE ((1 {^ ^ PARTICIPANTS SAYER}))))))
          (ALT VERBALIZATION-PRESENT
           (((PARTICIPANTS ((VERBALIZATION NONE)))
             (OBLIQUE ((2 NONE))))
            ((PARTICIPANTS ((VERBALIZATION GIVEN)))
             (OBLIQUE ((2 {^ ^ PARTICIPANTS VERBALIZATION}))))))
          (ALT ADDRESSEE-PRESENT
           (((PARTICIPANTS ((ADDRESSEE NONE))) (OBLIQUE ((3 NONE))))
            ((PARTICIPANTS ((ADDRESSEE GIVEN)))
             (OBLIQUE ((3 {^ ^ ^ PARTICIPANTS ADDRESSEE})))))))
         ((PROCESS-TYPE RELATION)
          (ALT MODE (:INDEX (PROCESS MODE))
           (((PROCESS ((MODE ATTRIBUTIVE) (VOICE ACTIVE)))
             (OBLIQUE ((1 {^ ^ PARTICIPANTS CARRIER}))))
            ((PROCESS ((MODE EQUATIVE)))
             (OBLIQUE ((1 {^ ^ PARTICIPANTS IDENTIFIED}))))))
          (PROCESS ((CHANGE-MODE ((ALT (CURRENT MAINTAIN CHANGE))))))
          (ALT RELATIONAL-SIMPLE (:INDEX PROCESS-TYPE)
           (((PROCESS-TYPE ASCRIPTIVE)
             (ALT ASCRIPTIVE-MODE (:INDEX (PROCESS MODE))
              (((PROCESS ((MODE ATTRIBUTIVE)))
                (PARTICIPANTS
                 ((FSET (CARRIER ATTRIBUTE))
                  (ATTRIBUTE ((QUESTION-PRONOUN ((LEX "how")))))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS ATTRIBUTE})))
                (ALT VERB-BE-ATTRIBUTIVE
                 (:DEMO "What verb for ascriptive attributive?")
                 (((PROCESS
                    ((LEX "be")
                     (SUBJECT-CLAUSE
                      ((ALT (INFINITIVE PRESENT-PARTICIPLE))))
                     (OBJECT-CLAUSE NONE))))
                  ((PROCESS ((LEX GIVEN)))))))
               ((PROCESS ((MODE EQUATIVE)))
                (PARTICIPANTS ((IDENTIFIER ((RESTRICTIVE YES)))))
                (OBLIQUE
                 ((FSET (1 2)) (2 {^ ^ PARTICIPANTS IDENTIFIER})
                  (ALT AGREE-IN-NUMBER?
                   (((2 ((NUMBER GIVEN))))
                    ((2 ((NUMBER {^ ^ 1 NUMBER}))))))))
                (ALT VERB-BE-EQUATIVE
                 (:DEMO "What verb for ascriptive equative?")
                 (((PROCESS
                    ((LEX "be") (COPULA YES) (SUBJECT-CLAUSE THAT)
                     (OBJECT-CLAUSE PRESENT-PARTICIPLE))))
                  ((PROCESS ((LEX GIVEN))))))))))
            ((PROCESS-TYPE LOCATIVE)
             (ALT LOCATIVE-MODE (:INDEX (PROCESS MODE))
              (((PROCESS ((MODE ATTRIBUTIVE)))
                (ALT LOC-ARITY (:INDEX PROCESS-TYPE)
                 (((PROCESS-TYPE #(UNDER NATURAL-PHENOM))
                   (PARTICIPANTS NONE) (DUMMY-CONSTITUENT YES)
                   (OBLIQUE NONE))
                  ((PROCESS-TYPE #(UNDER EXISTENTIAL))
                   (PARTICIPANTS
                    ((FSET (CARRIER LOCATED)) (LOCATED {^ CARRIER})))
                   (DUMMY-CONSTITUENT YES) (OBLIQUE ((FSET (1)))))
                  ((PROCESS-TYPE #(UNDER TEMPORAL))
                   (PARTICIPANTS
                    ((FSET (CARRIER ATTRIBUTE LOCATED TIME))
                     (LOCATED {^ CARRIER}) (TIME {^ ATTRIBUTE})))
                   (ALT
                    (((PROCESS ((CIRCUMSTANCE-AS PARTICIPANT)))
                      (PARTICIPANTS
                       ((TIME ((QUESTION-EMBEDDED NO)
                               (RELATIVE-EMBEDDED NO)
                               (QUESTION-PRONOUN
                                ((LEX ((ALT (GIVEN "when"))))))
                               (RELATIVE-MARKER
                                ((LEX ((ALT (GIVEN "when")))))))))))
                     ((PROCESS ((CIRCUMSTANCE-AS PROCESS))))))
                   (OBLIQUE
                    ((FSET (1 4)) (4 {^ ^ PARTICIPANTS TIME}))))
                  ((PROCESS-TYPE LOCATIVE)
                   (PARTICIPANTS
                    ((FSET (CARRIER ATTRIBUTE LOCATED LOCATION))
                     (LOCATED {^ CARRIER}) (LOCATION {^ ATTRIBUTE})))
                   (ALT
                    (((PROCESS
                       ((CIRCUMSTANCE-AS PARTICIPANT)
                        (TYPE #(UNDER ACCOMPANIMENT))))
                      (PARTICIPANTS
                       ((LOCATION
                         ((QUESTION-EMBEDDED YES)
                          (RELATIVE-EMBEDDED YES)
                          (PREP ((LEX ((ALT (GIVEN "with")))))))))))
                     ((PROCESS
                       ((CIRCUMSTANCE-AS PARTICIPANT) (TYPE SPATIAL)))
                      (PARTICIPANTS
                       ((LOCATION
                         ((QUESTION-EMBEDDED NO) (RELATIVE-EMBEDDED NO)
                          (QUESTION-PRONOUN
                           ((LEX ((ALT (GIVEN "where"))))))
                          (RELATIVE-MARKER
                           ((LEX ((ALT (GIVEN "where")))))))))))
                     ((PROCESS ((CIRCUMSTANCE-AS PROCESS))))))
                   (OBLIQUE
                    ((FSET (1 4)) (4 {^ ^ PARTICIPANTS LOCATION})))))))
               ((PROCESS ((MODE EQUATIVE)))
                (ALT
                 (((PROCESS-TYPE #(UNDER TEMPORAL))
                   (PARTICIPANTS
                    ((FSET
                      (IDENTIFIER IDENTIFIED LOCATED LOCATION TIME))
                     (TIME {^ LOCATION}))))
                  ((PROCESS-TYPE LOCATIVE)
                   (PARTICIPANTS
                    ((FSET
                      (IDENTIFIER IDENTIFIED LOCATED LOCATION)))))))
                (PARTICIPANTS
                 ((LOCATED {^ IDENTIFIED}) (LOCATION {^ IDENTIFIER})))
                (OBLIQUE
                 ((FSET (1 2)) (2 {^ ^ PARTICIPANTS IDENTIFIER}))))))
             (PROCESS
              ((ALT
                (((LEX "be") (COPULA YES) (SUBJECT-CLAUSE NONE)
                  (OBJECT-CLAUSE NONE))
                 ((LEX GIVEN)))))))
            ((PROCESS-TYPE POSSESSIVE)
             (ALT POSSESSIVE-MODE (:INDEX (PROCESS MODE))
              (((PROCESS ((MODE ATTRIBUTIVE)))
                (PARTICIPANTS
                 ((FSET (CARRIER ATTRIBUTE POSSESSOR POSSESSED))
                  (POSSESSOR {^ CARRIER})
                  (POSSESSOR
                   ((QUESTION-EMBEDDED NO) (RELATIVE-EMBEDDED NO)))
                  (POSSESSED {^ ATTRIBUTE})))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS POSSESSED})))
                (ALT VERB-HAVE-POSSESSIVE
                 (:DEMO "What verb for possessive?")
                 (((PROCESS
                    ((LEX "have") (SUBJECT-CLAUSE INFINITIVE)
                     (OBJECT-CLAUSE NONE))))
                  ((PROCESS ((LEX GIVEN)))))))
               ((PROCESS ((MODE EQUATIVE)))
                (PARTICIPANTS
                 ((FSET (IDENTIFIER IDENTIFIED POSSESSOR POSSESSED))
                  (POSSESSOR {^ IDENTIFIED})
                  (POSSESSED {^ IDENTIFIER})))
                (OBLIQUE
                 ((FSET (1 2)) (2 {^ ^ PARTICIPANTS POSSESSED})))
                (ALT VERB-OWN-POSSESSIVE
                 (:DEMO "What verb for possessive?")
                 (((PROCESS
                    ((LEX "own") (SUBJECT-CLAUSE NONE)
                     (OBJECT-CLAUSE NONE))))
                  ((PROCESS ((LEX GIVEN))))))))))))))))
      ((PROCESS-TYPE COMPOSITE) (PARTICIPANTS ((RANGE NONE)))
       (ALT COMPOSITE-PROCESS (:INDEX (PROCESS AGENTIVE))
        (((PROCESS ((AGENTIVE YES))) (PARTICIPANTS ((AGENT (#'AGENT))))
          (OBLIQUE ((1 {^ ^ PARTICIPANTS AGENT})))
          (ALT COMPOSITE-EFFECTIVE (:INDEX (PROCESS EFFECTIVE))
           (((PROCESS ((EFFECTIVE YES)))
             (PARTICIPANTS ((AGENT (#'THIRD-PARTY-AGENT))))
             (ALT COMPOSITE-AGENTIVE-EFFECT-TYPE
              (:INDEX (PROCESS EFFECT-TYPE))
              (((PROCESS ((EFFECT-TYPE DISPOSITIVE)))
                (OBLIQUE ((2 {^ ^ PARTICIPANTS AFFECTED})))
                (ALT AG-DISP-RELATION-TYPE
                 (:INDEX (PROCESS RELATION-TYPE))
                 (((PROCESS
                    ((RELATION-TYPE ASCRIPTIVE) (MODE ATTRIBUTIVE)))
                   (PARTICIPANTS
                    ((ATTRIBUTE
                      ((QUESTION-PRONOUN
                        ((LEX ((ALT (GIVEN "what"))))))))
                     (CARRIER (#'CARRIER)) (AFFECTED {^ CARRIER})
                     (FSET (AGENT AFFECTED CARRIER ATTRIBUTE))))
                   (OBLIQUE
                    ((FSET (1 2 4)) (4 {^ ^ PARTICIPANTS ATTRIBUTE})))
                   (PROCESS ((ALT (((LEX "make")) ((LEX GIVEN)))))))
                  ((PROCESS
                    ((RELATION-TYPE ASCRIPTIVE) (MODE EQUATIVE)))
                   (PARTICIPANTS
                    ((IDENTIFIER
                      ((QUESTION-PRONOUN
                        ((LEX ((ALT (GIVEN "what"))))))))
                     (IDENTIFIED (#'IDENTIFIED))
                     (AFFECTED {^ IDENTIFIED})
                     (FSET (AGENT AFFECTED IDENTIFIED IDENTIFIER))))
                   (OBLIQUE
                    ((FSET (1 2 4)) (4 {^ ^ PARTICIPANTS IDENTIFIER})))
                   (PROCESS ((ALT (((LEX "make")) ((LEX GIVEN)))))))
                  ((PROCESS
                    ((RELATION-TYPE POSSESSIVE) (MODE ATTRIBUTIVE)))
                   (PARTICIPANTS
                    ((FSET
                      (AGENT AFFECTED CARRIER ATTRIBUTE POSSESSOR
                       POSSESSED))
                     (POSSESSED ANY) (CARRIER (#'CARRIER))
                     (AFFECTED {^ CARRIER}) (POSSESSOR {^ CARRIER})
                     (POSSESSOR
                      ((QUESTION-EMBEDDED YES) (RELATIVE-EMBEDDED YES)
                       (PREP
                        ((ALT
                          (((LEX {^ ^ ^ ^ PROCESS DATIVE-PREP})
                            (LEX GIVEN))
                           ((LEX "to"))))))))
                     (POSSESSED {^ ATTRIBUTE})))
                   (OBLIQUE
                    ((FSET (1 2 3)) (3 {^ ^ PARTICIPANTS POSSESSED})))
                   (PROCESS ((ALT (((LEX "give")) ((LEX GIVEN)))))))
                  ((PROCESS
                    ((RELATION-TYPE LOCATIVE) (MODE ATTRIBUTIVE)))
                   (PARTICIPANTS
                    ((LOCATION
                      ((QUESTION-PRONOUN
                        ((LEX ((ALT (GIVEN "where"))))))
                       (QUESTION-EMBEDDED NO) (RELATIVE-EMBEDDED NO)
                       (RELATIVE-MARKER
                        ((LEX ((ALT (GIVEN "where"))))))))
                     (CARRIER (#'CARRIER)) (LOCATED {^ CARRIER})
                     (LOCATION {^ ATTRIBUTE}) (AFFECTED {^ CARRIER})
                     (FSET
                      (AGENT AFFECTED CARRIER ATTRIBUTE LOCATED
                       LOCATION))))
                   (OBLIQUE
                    ((FSET (1 2 4)) (4 {^ ^ PARTICIPANTS LOCATION})))
                   (PROCESS ((ALT (((LEX "move")) ((LEX GIVEN)))))))))
                (PARTICIPANTS
                 ((AFFECTED ANY) (AFFECTED (#'AFFECTED)))))
               ((PROCESS ((EFFECT-TYPE CREATIVE)))
                (PROCESS
                 ((ALT
                   (((LEX "create") (OBJECT-CLAUSE NONE))
                    ((LEX GIVEN))))))
                (ALT AG-CR-RELATION (:INDEX (PROCESS RELATION-TYPE))
                 (((PROCESS
                    ((RELATION-TYPE ASCRIPTIVE) (MODE ATTRIBUTIVE)))
                   (PARTICIPANTS
                    ((ATTRIBUTE
                      ((QUESTION-PRONOUN
                        ((LEX ((ALT (GIVEN "how"))))))))
                     (FSET (AGENT CREATED CARRIER ATTRIBUTE)))))
                  ((PROCESS
                    ((RELATION-TYPE LOCATIVE) (MODE ATTRIBUTIVE)))
                   (PARTICIPANTS
                    ((LOCATION
                      ((QUESTION-PRONOUN
                        ((LEX ((ALT (GIVEN "where"))))))
                       (RELATIVE-MARKER
                        ((LEX ((ALT (GIVEN "where"))))))
                       (QUESTION-EMBEDDED NO) (RELATIVE-EMBEDDED NO)))
                     (LOCATED {^ CARRIER}) (ATTRIBUTE {^ LOCATION})
                     (FSET
                      (AGENT CREATED CARRIER ATTRIBUTE LOCATED
                       LOCATION)))))))
                (PARTICIPANTS
                 ((CREATED ANY) (CARRIER {^ CREATED})
                  (CREATED (#'CREATED))))
                (OBLIQUE
                 ((FSET (1 2 4)) (2 {^ ^ PARTICIPANTS CREATED})
                  (4 {^ ^ PARTICIPANTS ATTRIBUTE})))))))
            ((PROCESS ((EFFECTIVE NO)))
             (ALT COMPOSITE-AGENTIVE-RELATIONAL
              (:INDEX (PROCESS RELATION-TYPE))
              (((PROCESS
                 ((RELATION-TYPE ASCRIPTIVE) (MODE ATTRIBUTIVE)))
                (PARTICIPANTS
                 ((CARRIER (#'CARRIER)) (CARRIER {^ AGENT})
                  (ATTRIBUTE
                   ((QUESTION-PRONOUN ((LEX ((ALT (GIVEN "what"))))))))
                  (FSET (AGENT CARRIER ATTRIBUTE))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS ATTRIBUTE})))
                (PROCESS
                 ((ALT
                   (((LEX "become") (SUBJECT-CLAUSE NONE)
                     (OBJECT-CLAUSE NONE) (CHANGE-MODE CHANGE))
                    ((LEX GIVEN)))))))
               ((PROCESS
                 ((RELATION-TYPE ASCRIPTIVE) (VOICE ACTIVE)
                  (MODE EQUATIVE)))
                (PARTICIPANTS
                 ((IDENTIFIER
                   ((QUESTION-PRONOUN ((LEX ((ALT (GIVEN "what"))))))))
                  (IDENTIFIED (#'IDENTIFIED)) (IDENTIFIED {^ AGENT})
                  (FSET (AGENT IDENTIFIED IDENTIFIER))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS IDENTIFIER})))
                (PROCESS
                 ((ALT
                   (((LEX "become") (SUBJECT-CLAUSE NONE)
                     (OBJECT-CLAUSE NONE) (CHANGE-MODE CHANGE))
                    ((LEX GIVEN)))))))
               ((PROCESS
                 ((RELATION-TYPE POSSESSIVE) (MODE ATTRIBUTIVE)))
                (PARTICIPANTS
                 ((POSSESSED ANY) (CARRIER (#'CARRIER))
                  (CARRIER {^ AGENT}) (ATTRIBUTE {^ POSSESSED})
                  (POSSESSOR {^ CARRIER})
                  (FSET
                   (AGENT CARRIER ATTRIBUTE POSSESSOR POSSESSED))))
                (OBLIQUE
                 ((FSET (1 3)) (3 {^ ^ PARTICIPANTS POSSESSED})))
                (PROCESS ((ALT (((LEX "get")) ((LEX GIVEN)))))))
               ((PROCESS ((RELATION-TYPE LOCATIVE) (MODE ATTRIBUTIVE)))
                (PARTICIPANTS
                 ((LOCATION
                   ((QUESTION-EMBEDDED NO) (RELATIVE-EMBEDDED NO)
                    (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
                    (RELATIVE-MARKER ((LEX ((ALT (GIVEN "where"))))))))
                  (ATTRIBUTE {^ LOCATION}) (CARRIER {^ LOCATED})
                  (CARRIER {^ AGENT}) (CARRIER (#'CARRIER))
                  (FSET (AGENT CARRIER ATTRIBUTE LOCATED LOCATION))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS LOCATION})))
                (PROCESS
                 ((ALT
                   (((LEX "go") (OBJECT-CLAUSE NONE))
                    ((LEX GIVEN)))))))))))))
         ((PROCESS ((AGENTIVE NO) (EFFECTIVE YES) (MODE ATTRIBUTIVE)))
          (PARTICIPANTS ((AGENT NONE) (CARRIER (#'CARRIER))))
          (ALT COMPOSITE-NON-AGENTIVE-EFFECT-TYPE
           (:INDEX (PROCESS EFFECT-TYPE))
           (((PROCESS ((EFFECT-TYPE DISPOSITIVE)))
             (PARTICIPANTS
              ((CARRIER {^ AFFECTED}) (AFFECTED ANY)
               (AFFECTED (#'AFFECTED))))
             (OBLIQUE ((1 {^ ^ PARTICIPANTS AFFECTED})))
             (ALT AF-RELATION-TYPE (:INDEX (PROCESS RELATION-TYPE))
              (((PROCESS ((RELATION-TYPE ASCRIPTIVE)))
                (PARTICIPANTS
                 ((ATTRIBUTE
                   ((QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))))
                  (FSET (AFFECTED CARRIER ATTRIBUTE))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS ATTRIBUTE})))
                (PROCESS ((ALT (((LEX "turn")) ((LEX GIVEN)))))))
               ((PROCESS ((RELATION-TYPE POSSESSIVE)))
                (PARTICIPANTS
                 ((POSSESSED ANY) (POSSESSED {^ ATTRIBUTE})
                  (POSSESSOR {^ CARRIER})
                  (FSET
                   (AFFECTED CARRIER ATTRIBUTE POSSESSOR POSSESSED))))
                (OBLIQUE
                 ((FSET (1 3)) (3 {^ ^ PARTICIPANTS POSSESSED})))
                (PROCESS ((ALT (((LEX "get")) ((LEX GIVEN)))))))
               ((PROCESS ((RELATION-TYPE LOCATIVE) (VOICE ACTIVE)))
                (PARTICIPANTS
                 ((LOCATION
                   ((ALT LOCATION-Q-PRONOUNS (:INDEX QUESTION-EMBEDDED)
                     (((QUESTION-EMBEDDED NO)
                       (QUESTION-PRONOUN
                        ((LEX ((ALT (GIVEN "where")))))))
                      ((QUESTION-EMBEDDED YES))))
                    (ALT LOCATION-R-PRONOUNS (:INDEX RELATIVE-EMBEDDED)
                     (((RELATIVE-EMBEDDED NO)
                       (RELATIVE-MARKER
                        ((LEX ((ALT (GIVEN "where")))))))
                      ((RELATIVE-EMBEDDED YES))))))
                  (LOCATION {^ ATTRIBUTE}) (LOCATED {^ CARRIER})
                  (FSET
                   (AFFECTED CARRIER ATTRIBUTE LOCATED LOCATION))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS LOCATION})))
                (PROCESS
                 ((ALT
                   (((LEX "move") (SUBJECT-CLAUSE NONE))
                    ((LEX GIVEN))))))))))
            ((PROCESS ((EFFECT-TYPE CREATIVE)))
             (PARTICIPANTS
              ((CARRIER {^ CREATED}) (CREATED ANY)
               (CREATED (#'CREATED))))
             (OBLIQUE ((1 {^ ^ PARTICIPANTS CREATED})))
             (ALT CR-RELATION (:INDEX (PROCESS RELATION-TYPE))
              (((PROCESS ((RELATION-TYPE ASCRIPTIVE)))
                (PARTICIPANTS
                 ((ATTRIBUTE
                   ((QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))))
                  (FSET (CREATED CARRIER ATTRIBUTE))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS ATTRIBUTE})))
                (PROCESS ((LEX GIVEN))))
               ((PROCESS ((RELATION-TYPE LOCATIVE) (VOICE ACTIVE)))
                (PARTICIPANTS
                 ((LOCATION
                   ((ALT LOCATION-Q-PRONOUNS (:INDEX QUESTION-EMBEDDED)
                     (((QUESTION-EMBEDDED NO)
                       (QUESTION-PRONOUN
                        ((LEX ((ALT (GIVEN "where")))))))
                      ((QUESTION-EMBEDDED YES))))
                    (ALT LOCATION-R-PRONOUNS (:INDEX RELATIVE-EMBEDDED)
                     (((RELATIVE-EMBEDDED NO)
                       (RELATIVE-MARKER
                        ((LEX ((ALT (GIVEN "where")))))))
                      ((RELATIVE-EMBEDDED YES))))))
                  (LOCATION {^ ATTRIBUTE}) (LOCATED {^ CARRIER})
                  (FSET (CREATED CARRIER ATTRIBUTE LOCATED LOCATION))))
                (OBLIQUE
                 ((FSET (1 4)) (4 {^ ^ PARTICIPANTS ATTRIBUTE})))
                (PROCESS ((LEX GIVEN)))))))))))))
      ((PROCESS-TYPE SYNTACTIC))))
    (ALT VOICE (:INDEX PROCESS-TYPE)
     (((PROCESS-TYPE #(UNDER NATURAL-PHENOM))
       (PROCESS ((VOICE ACTIVE)))
       (CSET
        ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES SUBJECT}
            {^ SYNT-ROLES SUBJ-COMP} {^ SYNT-ROLES OBJ-COMP}
            {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE}
            {^ SYNT-ROLES BY-OBJ})))
       (SYNT-ROLES
        ((FSET (SUBJECT))
         (SUBJECT
          ((LEX "it")
           (CLAUSE-LEVEL
            ((SCOPED {^ ^ ^ ^ SCOPED}) (EMBEDDED {^ ^ ^ ^ EMBEDDED})))
           (SYNT-FUNCT SUBJECT) (NUMBER SINGULAR)
           (CAT PERSONAL-PRONOUN))))))
      ((PROCESS-TYPE #(UNDER EXISTENTIAL))
       (CSET
        ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES SUBJECT}
            {^ SYNT-ROLES OBJ-COMP} {^ SYNT-ROLES IOBJECT}
            {^ SYNT-ROLES DATIVE} {^ SYNT-ROLES BY-OBJ})))
       (SYNT-ROLES
        ((FSET (SUBJECT SUBJ-COMP))
         (SUBJECT
          ((LEX "there")
           (CLAUSE-LEVEL
            ((SCOPED {^ ^ ^ ^ SCOPED}) (EMBEDDED {^ ^ ^ ^ EMBEDDED})))
           (SYNT-FUNCT SUBJECT) (NUMBER {^ ^ ^ OBLIQUE 1 NUMBER})
           (CAT DEMONSTRATIVE-PRONOUN)))
         (SUBJ-COMP {^ ^ OBLIQUE 1})
         (SUBJ-COMP
          ((SYNT-FUNCT SUBJ-COMP)
           (CLAUSE-LEVEL
            ((SCOPED {^ ^ ^ ^ SCOPED})
             (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))
      ((PROCESS-TYPE #(UNDER ASCRIPTIVE)) (PROCESS ((MODE EQUATIVE)))
       (ALT EQUATIVE-VOICE (:INDEX (PROCESS VOICE))
        (((PROCESS ((VOICE ACTIVE)))
          (CSET
           ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES OBJ-COMP}
               {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE}
               {^ SYNT-ROLES BY-OBJ})))
          (SYNT-ROLES
           ((FSET (SUBJECT SUBJ-COMP)) (SUBJECT {^ ^ OBLIQUE 1})
            (SUBJ-COMP {^ ^ OBLIQUE 2})
            (SUBJECT
             ((SYNT-FUNCT SUBJECT)
              (CLAUSE-LEVEL
               ((SCOPED {^ ^ ^ ^ SCOPED})
                (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
            (SUBJ-COMP
             ((SYNT-FUNCT SUBJ-COMP)
              (CLAUSE-LEVEL
               ((SCOPED {^ ^ ^ ^ SCOPED})
                (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))
         ((PROCESS ((VOICE PASSIVE)))
          (ALT EQUATIVE-PASSIVE (:INDEX (PROCESS VOICE))
           (((PROCESS ((COPULA NO)))
             (CSET
              ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES SUBJ-COMP}
                  {^ SYNT-ROLES OBJ-COMP} {^ SYNT-ROLES IOBJECT}
                  {^ SYNT-ROLES DATIVE})))
             (ALT CLAUSE-LEVEL-AT-1
              (((OBLIQUE ((1 NONE))))
               ((OBLIQUE
                 ((1 GIVEN)
                  (1
                   ((CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))))
             (SYNT-ROLES
              ((FSET (SUBJECT BY-OBJ)) (SUBJECT {^ ^ OBLIQUE 2})
               (SUBJECT
                ((SYNT-FUNCT SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))
                 (QUESTION-PRONOUN ((RESTRICTIVE YES))))))))
            ((PROCESS ((COPULA YES)))
             (CSET
              ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES OBJ-COMP}
                  {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE}
                  {^ SYNT-ROLES BY-OBJ})))
             (SYNT-ROLES
              ((FSET (SUBJECT SUBJ-COMP)) (SUBJECT {^ ^ OBLIQUE 2})
               (SUBJ-COMP {^ ^ OBLIQUE 1})
               (SUBJECT
                ((SYNT-FUNCT SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))
                 (QUESTION-PRONOUN ((RESTRICTIVE YES)))))
               (SUBJ-COMP
                ((SYNT-FUNCT SUBJ-COMP)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))
                 (QUESTION-PRONOUN ((RESTRICTIVE NO))))))))))))))
      ((PROCESS-TYPE #(UNDER SYNTACTIC))
       (ALT W-OBJECT
        (((SYNT-ROLES ((OBJECT GIVEN))))
         ((SYNT-ROLES ((OBJECT NONE)))
          (CSET ((- {^ SYNT-ROLES OBJECT}))))))
       (ALT W-SUBJ-COMP
        (((SYNT-ROLES ((SUBJ-COMP GIVEN))))
         ((SYNT-ROLES ((SUBJ-COMP NONE)))
          (CSET ((- {^ SYNT-ROLES SUBJ-COMP}))))))
       (ALT W-OBJ-COMP
        (((SYNT-ROLES ((OBJ-COMP GIVEN))))
         ((SYNT-ROLES ((OBJ-COMP NONE)))
          (CSET ((- {^ SYNT-ROLES OBJ-COMP}))))))
       (ALT W-IOBJECT
        (((SYNT-ROLES ((IOBJECT GIVEN))))
         ((SYNT-ROLES ((IOBJECT NONE)))
          (CSET ((- {^ SYNT-ROLES IOBJECT}))))))
       (ALT W-BY-OBJ
        (((SYNT-ROLES ((BY-OBJ GIVEN))))
         ((SYNT-ROLES ((BY-OBJ NONE)))
          (CSET ((- {^ SYNT-ROLES BY-OBJ})))))))
      ((DUMMY-CONSTITUENT NONE)
       (ALT VOICE-NORMAL (:INDEX (OBLIQUE 2))
        (((OBLIQUE NONE))
         ((OBLIQUE ((2 ANY) (FSET (1 2))))
          (ALT VOICE-12 (:INDEX (PROCESS VOICE))
           (((PROCESS ((VOICE ACTIVE)))
             (CSET
              ((- {^ SYNT-ROLES SUBJ-COMP} {^ SYNT-ROLES OBJ-COMP}
                  {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE}
                  {^ SYNT-ROLES BY-OBJ})))
             (SYNT-ROLES
              ((FSET (SUBJECT OBJECT)) (SUBJECT {^ ^ OBLIQUE 1})
               (SUBJECT
                ((SYNT-FUNCT SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (OBJECT
                ((SYNT-FUNCT OBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (OBJECT {^ ^ OBLIQUE 2}))))
            ((PROCESS ((VOICE PASSIVE) (COPULA NO)))
             (CSET
              ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES SUBJ-COMP}
                  {^ SYNT-ROLES OBJ-COMP} {^ SYNT-ROLES IOBJECT}
                  {^ SYNT-ROLES DATIVE})))
             (ALT CLAUSE-LEVEL-AT-1
              (((OBLIQUE ((1 NONE))))
               ((OBLIQUE
                 ((1 GIVEN)
                  (1
                   ((CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))))
             (SYNT-ROLES
              ((FSET (SUBJECT BY-OBJ))
               (SUBJECT
                ((SYNT-FUNCT SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (SUBJECT {^ ^ OBLIQUE 2})))))))
         ((OBLIQUE ((2 ANY) (3 ANY) (FSET (1 2 3))))
          (ALT VOICE-123 (:INDEX DATIVE-MOVE) (:BK-CLASS DATIVE-MOVE)
           
           (((DATIVE-MOVE YES)
             (ALT VOICE221 (:INDEX (PROCESS VOICE))
              (((PROCESS ((VOICE ACTIVE)))
                (CSET
                 ((- {^ SYNT-ROLES SUBJ-COMP} {^ SYNT-ROLES OBJ-COMP}
                     {^ SYNT-ROLES DATIVE} {^ SYNT-ROLES BY-OBJ})))
                (SYNT-ROLES
                 ((FSET (SUBJECT OBJECT IOBJECT))
                  (SUBJECT {^ ^ OBLIQUE 1})
                  (SUBJECT
                   ((SYNT-FUNCT SUBJECT)
                    (CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
                  (IOBJECT {^ ^ OBLIQUE 2})
                  (IOBJECT
                   ((SYNT-FUNCT IOBJECT)
                    (CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
                  (OBJECT
                   ((SYNT-FUNCT OBJECT)
                    (CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
                  (OBJECT {^ ^ OBLIQUE 3}))))
               ((PROCESS ((VOICE PASSIVE) (COPULA NO)))
                (CSET
                 ((- {^ SYNT-ROLES SUBJ-COMP} {^ SYNT-ROLES OBJ-COMP}
                     {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE})))
                (ALT CLAUSE-LEVEL-AT-1
                 (((OBLIQUE ((1 NONE))))
                  ((OBLIQUE
                    ((1 GIVEN)
                     (1
                      ((CLAUSE-LEVEL
                        ((SCOPED {^ ^ ^ ^ SCOPED})
                         (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))))
                (SYNT-ROLES
                 ((FSET (SUBJECT OBJECT BY-OBJ))
                  (SUBJECT {^ ^ OBLIQUE 2})
                  (SUBJECT
                   ((SYNT-FUNCT SUBJECT)
                    (CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
                  (OBJECT
                   ((SYNT-FUNCT OBJECT)
                    (CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
                  (OBJECT {^ ^ OBLIQUE 3})))))))
            ((DATIVE-MOVE NO)
             (SYNT-ROLES
              ((SUBJECT
                ((SYNT-FUNCT SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (DATIVE
                ((SYNT-FUNCT DATIVE)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))
                 (QUESTION-EMBEDDED YES) (RELATIVE-EMBEDDED YES)))))
             (ALT VOICE222 (:INDEX (PROCESS VOICE))
              (((PROCESS ((VOICE ACTIVE)))
                (CSET
                 ((- {^ SYNT-ROLES SUBJ-COMP} {^ SYNT-ROLES OBJ-COMP}
                     {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES BY-OBJ})))
                (SYNT-ROLES
                 ((FSET (SUBJECT OBJECT DATIVE))
                  (SUBJECT {^ ^ OBLIQUE 1})
                  (DATIVE
                   ((NP {^ ^ ^ OBLIQUE 2})
                    (NP ((CLAUSE-LEVEL {^ ^ ^ ^})))))
                  (OBJECT
                   ((SYNT-FUNCT OBJECT)
                    (CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
                  (OBJECT {^ ^ OBLIQUE 3})))
                (OBLIQUE
                 ((2
                   ((CSET ((- REALIZATION)))
                    (REALIZATION {^ ^ ^ SYNT-ROLES DATIVE}))))))
               ((PROCESS ((VOICE PASSIVE) (COPULA NO)))
                (ALT CLAUSE-LEVEL-AT-1
                 (((OBLIQUE ((1 NONE))))
                  ((OBLIQUE
                    ((1 GIVEN)
                     (1
                      ((CLAUSE-LEVEL
                        ((SCOPED {^ ^ ^ ^ SCOPED})
                         (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))))
                (CSET
                 ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES SUBJ-COMP}
                     {^ SYNT-ROLES OBJ-COMP} {^ SYNT-ROLES IOBJECT})))
                (SYNT-ROLES
                 ((FSET (SUBJECT DATIVE BY-OBJ))
                  (SUBJECT {^ ^ OBLIQUE 3})
                  (DATIVE ((NP {^ ^ ^ OBLIQUE 2})))))
                (OBLIQUE
                 ((2
                   ((CSET ((- REALIZATION)))
                    (REALIZATION {^ ^ ^ SYNT-ROLES DATIVE}))))))))))))
         ((OBLIQUE ((2 ANY) (4 ANY) (FSET (1 2 4))))
          (ALT VOICE-124 (:INDEX (PROCESS VOICE))
           (((PROCESS ((VOICE ACTIVE)))
             (CSET
              ((- {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES SUBJ-COMP}
                  {^ SYNT-ROLES DATIVE} {^ SYNT-ROLES BY-OBJ})))
             (SYNT-ROLES
              ((FSET (SUBJECT OBJECT OBJ-COMP))
               (SUBJECT
                ((SYNT-ROLES SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (OBJECT
                ((SYNT-ROLES OBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (OBJ-COMP
                ((SYNT-ROLES OBJ-COMP)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (SUBJECT {^ ^ OBLIQUE 1}) (OBJECT {^ ^ OBLIQUE 2})
               (OBJ-COMP {^ ^ OBLIQUE 4}))))
            ((PROCESS ((VOICE PASSIVE) (COPULA NO)))
             (CSET
              ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES OBJ-COMP}
                  {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE})))
             (ALT CLAUSE-LEVEL-AT-1
              (((OBLIQUE ((1 NONE))))
               ((OBLIQUE
                 ((1 GIVEN)
                  (1
                   ((CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))))
             (SYNT-ROLES
              ((FSET (SUBJECT BY-OBJ SUBJ-COMP))
               (SUBJECT {^ ^ OBLIQUE 2})
               (SUBJECT
                ((SYNT-ROLES SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (SUBJ-COMP
                ((SYNT-ROLES SUBJ-COMP)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (SUBJ-COMP {^ ^ OBLIQUE 4})))))))
         ((OBLIQUE ((2 NONE) (4 ANY) (FSET (1 4))))
          (PROCESS ((VOICE ACTIVE)))
          (CSET
           ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES OBJ-COMP}
               {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE}
               {^ SYNT-ROLES BY-OBJ})))
          (SYNT-ROLES
           ((FSET (SUBJECT SUBJ-COMP)) (SUBJECT {^ ^ OBLIQUE 1})
            (SUBJ-COMP {^ ^ OBLIQUE 4})
            (SUBJECT
             ((SYNT-FUNCT SUBJECT)
              (CLAUSE-LEVEL
               ((SCOPED {^ ^ ^ ^ SCOPED})
                (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
            (SUBJ-COMP
             ((SYNT-FUNCT SUBJ-COMP)
              (CLAUSE-LEVEL
               ((SCOPED {^ ^ ^ ^ SCOPED})
                (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))
         ((OBLIQUE ((2 NONE) (FSET (1))))
          (CSET
           ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES SUBJ-COMP}
               {^ SYNT-ROLES OBJ-COMP} {^ SYNT-ROLES IOBJECT}
               {^ SYNT-ROLES DATIVE} {^ SYNT-ROLES BY-OBJ})))
          (SYNT-ROLES
           ((FSET (SUBJECT)) (SUBJECT {^ ^ OBLIQUE 1})
            (SUBJECT
             ((SYNT-FUNCT SUBJECT)
              (CLAUSE-LEVEL
               ((SCOPED {^ ^ ^ ^ SCOPED})
                (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))
         ((OBLIQUE ((2 NONE) (3 ANY) (FSET (1 3))))
          (ALT VOICE-13 (:INDEX (PROCESS VOICE))
           (((PROCESS ((VOICE ACTIVE)))
             (CSET
              ((- {^ SYNT-ROLES SUBJ-COMP} {^ SYNT-ROLES OBJ-COMP}
                  {^ SYNT-ROLES IOBJECT} {^ SYNT-ROLES DATIVE}
                  {^ SYNT-ROLES BY-OBJ})))
             (SYNT-ROLES
              ((FSET (SUBJECT OBJECT)) (SUBJECT {^ ^ OBLIQUE 1})
               (SUBJECT
                ((SYNT-FUNCT SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED})))))
               (OBJECT {^ ^ OBLIQUE 3})
               (OBJECT
                ((SYNT-FUNCT OBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))
            ((PROCESS ((VOICE PASSIVE) (COPULA NO)))
             (CSET
              ((- {^ SYNT-ROLES OBJECT} {^ SYNT-ROLES SUBJ-COMP}
                  {^ SYNT-ROLES OBJ-COMP} {^ SYNT-ROLES IOBJECT}
                  {^ SYNT-ROLES DATIVE})))
             (ALT CLAUSE-LEVEL-AT-1
              (((OBLIQUE ((1 NONE))))
               ((OBLIQUE
                 ((1 GIVEN)
                  (1
                   ((CLAUSE-LEVEL
                     ((SCOPED {^ ^ ^ ^ SCOPED})
                      (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))))
             (SYNT-ROLES
              ((FSET (SUBJECT BY-OBJ)) (SUBJECT {^ ^ OBLIQUE 3})
               (SUBJECT
                ((SYNT-FUNCT SUBJECT)
                 (CLAUSE-LEVEL
                  ((SCOPED {^ ^ ^ ^ SCOPED})
                   (EMBEDDED {^ ^ ^ ^ EMBEDDED}))))))))))))))))
    (ALT OLD-CIRCUM
     (((CIRCUM NONE))
      ((CIRCUM GIVEN)
       (ALT FROM-LOC
        (:DEMO "Is there a from-loc role (old input formalism)?")
        (((CIRCUM ((FROM-LOC NONE))))
         ((CIRCUM ((FROM-LOC GIVEN)))
          (PRED-MODIF
           ((ORIGIN ((CAT PP) (NP {^ ^ ^ CIRCUM FROM-LOC})))))
          (CSET ((- {^ CIRCUM FROM-LOC}))))))
       (ALT TO-LOC
        (:DEMO "Is there a to-loc role (old input formalism)?")
        (((CIRCUM ((TO-LOC NONE))))
         ((CIRCUM ((TO-LOC GIVEN)))
          (PRED-MODIF
           ((DESTINATION ((CAT PP) (NP {^ ^ ^ CIRCUM TO-LOC})))))
          (CSET ((- {^ CIRCUM TO-LOC}))))))
       (ALT ON-LOC
        (:DEMO "Is there a on-loc role (old input formalism)?")
        (((CIRCUM ((ON-LOC NONE))))
         ((CIRCUM
           ((ON-LOC GIVEN)
            (LOCATION
             ((CAT PP) (PREP ((LEX "on"))) (NP {^ ^ ON-LOC})))))
          (CSET ((- {^ CIRCUM ON-LOC}))))))
       (ALT IN-LOC
        (:DEMO "Is there a in-loc role (old input formalism)?")
        (((CIRCUM ((IN-LOC NONE))))
         ((CIRCUM
           ((IN-LOC GIVEN)
            (LOCATION
             ((CAT PP) (PREP ((LEX "in"))) (NP {^ ^ IN-LOC})))))
          (CSET ((- {^ CIRCUM IN-LOC}))))))
       (ALT AT-LOC
        (:DEMO "Is there a at-loc role (old input formalism)?")
        (((CIRCUM ((AT-LOC NONE))))
         ((CIRCUM ((AT-LOC GIVEN)))
          (ALT
           (((CIRCUM
              ((AT-LOC
                ((CAT #(UNDER PP))
                 (PREP ((LEX ((ALT ("at" GIVEN))))))))
               (LOCATION {^ AT-LOC}))))
            ((CIRCUM
              ((LOCATION
                ((CAT PP) (PREP ((LEX "at"))) (NP {^ ^ AT-LOC})))))
             (CSET ((- {^ CIRCUM AT-LOC}))))))))))))
    (ALT PREDICATE-MODIFIERS (:INDEX PRED-MODIF)
     (((PRED-MODIF NONE))
      ((PRED-MODIF GIVEN)
       (PRED-MODIF
        ((FSET
          (SCORE MANNER MEANS INSTRUMENT COMPARISON MATTER DIRECTION
           DISTANCE LOCATION PATH ORIGIN DESTINATION DURATION))))
       (ALT SCORE (:DEMO "Is there a score role?")
        (((PRED-MODIF ((SCORE NONE))))
         ((PRED-MODIF ((SCORE ((CAT #(UNDER SCORE))))))
          (END-ADVERBIAL-1 {^ PRED-MODIF SCORE}))))
       (ALT MANNER-PRED-MODIF
        (:DEMO "Is there a MANNER predicate-modifier?")
        (((PRED-MODIF ((MANNER NONE))))
         ((PRED-MODIF
           ((MANNER GIVEN)
            (MANNER
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-MANNER-PRED-ADJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "with")))))))
                ((CAT ADV))))))))
          (ALT MAP-MANNER-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF MANNER}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF MANNER}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF MANNER}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF MANNER}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF MANNER})))))))
       (ALT MEANS-PRED-MODIF
        (:DEMO "Is there a MEANS predicate-modifier?")
        (((PRED-MODIF ((MEANS NONE))))
         ((PRED-MODIF
           ((MEANS GIVEN)
            (MEANS
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-MEANS-PRED-ADJUNCT (:INDEX CAT)
               (((CAT ADV))
                ((CAT PP) (NP ((DETERMINER NONE)))
                 (PREP ((LEX ((ALT (GIVEN "by")))))))))))))
          (ALT MAP-MEANS-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF MEANS}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF MEANS}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF MEANS}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF MEANS}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF MEANS})))))))
       (ALT INSTRUMENT-PRED-MODIF
        (:DEMO "Is there a INSTRUMENT predicate-modifier?")
        (((PRED-MODIF ((INSTRUMENT NONE))))
         ((PRED-MODIF
           ((INSTRUMENT GIVEN)
            (INSTRUMENT
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "with which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-INSTRUMENT-PRED-ADJUNCT
               (((CAT PP)
                 (ALT INSTRUMENT-POLARITY
                  (((INSTR-POLARITY +)
                    (PREP ((LEX ((ALT (GIVEN "with")))))))
                   ((INSTR-POLARITY -)
                    (PREP ((LEX ((ALT (GIVEN "without"))))))))))))))))
          (ALT MAP-INSTRUMENT-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF INSTRUMENT}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF INSTRUMENT}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF INSTRUMENT}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF INSTRUMENT}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF INSTRUMENT})))))))
       (ALT COMPARISON-PRED-MODIF
        (:DEMO "Is there a COMPARISON predicate-modifier?")
        (((PRED-MODIF ((COMPARISON NONE))))
         ((PRED-MODIF
           ((COMPARISON GIVEN)
            (COMPARISON
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-COMPARISON-PRED-ADJUNCT (:INDEX CAT)
               (((CAT CLAUSE)
                 (MOOD
                  ((ALT
                    (BOUND-ADVERBIAL PRESENT-PARTICIPLE PAST-PARTICIPLE
                     TO-INFINITIVE VERBLESS))))
                 (BINDER ((LEX ((ALT (GIVEN "as if")))))))))))))
          (ALT MAP-COMPARISON-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF COMPARISON}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF COMPARISON}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF COMPARISON}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF COMPARISON}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF COMPARISON})))))))
       (ALT MATTER-PRED-MODIF
        (:DEMO "Is there a MATTER predicate-modifier?")
        (((PRED-MODIF ((MATTER NONE))))
         ((PRED-MODIF
           ((MATTER GIVEN)
            (MATTER
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "about"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "what"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "about which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-MATTER-PRED-ADJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "about")))))))))))))
          (ALT MAP-MATTER-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF MATTER}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF MATTER}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF MATTER}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF MATTER}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF MATTER})))))))
       (ALT DIRECTION-PRED-MODIF
        (:DEMO "Is there a DIRECTION predicate-modifier?")
        (((PRED-MODIF ((DIRECTION NONE))))
         ((PRED-MODIF
           ((DIRECTION GIVEN)
            (DIRECTION
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "towards"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-DIRECTION-PRED-ADJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "towards")))))))
                ((CAT ADV)) ((CAT COMMON))))))))
          (ALT MAP-DIRECTION-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF DIRECTION}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF DIRECTION}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF DIRECTION}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF DIRECTION}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF DIRECTION})))))))
       (ALT DISTANCE-PRED-MODIF
        (:DEMO "Is there a DISTANCE predicate-modifier?")
        (((PRED-MODIF ((DISTANCE NONE))))
         ((PRED-MODIF
           ((DISTANCE GIVEN)
            (DISTANCE
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how far"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-DISTANCE-PRED-ADJUNCT
               (((CAT ((ALT (MEASURE COMMON)))))))))))
          (ALT MAP-DISTANCE-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF DISTANCE}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF DISTANCE}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF DISTANCE}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF DISTANCE}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF DISTANCE})))))))
       (ALT LOCATION-PRED-MODIF
        (:DEMO "Is there a LOCATION predicate-modifier?")
        (((PRED-MODIF ((LOCATION NONE))))
         ((PRED-MODIF
           ((LOCATION GIVEN)
            (LOCATION
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "where"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-LOCATION-PRED-ADJUNCT (:INDEX CAT)
               (((CAT PP)
                 (ALT
                  (((PREP ((LEX GIVEN))))
                   ((DISTINCT ((CAR ((PREP ((LEX GIVEN)))))))))))
                ((CAT ADV))
                ((CAT CLAUSE)
                 (MOOD
                  ((ALT LOCATION-MOOD (BOUND-ADVERBIAL VERBLESS))))
                 (BINDER ((LEX ((ALT (GIVEN "where")))))))))))))
          (ALT MAP-LOCATION-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF LOCATION}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF LOCATION}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF LOCATION}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF LOCATION}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF LOCATION})))))))
       (ALT PATH-PRED-MODIF
        (:DEMO "Is there a PATH predicate-modifier?")
        (((PRED-MODIF ((PATH NONE))))
         ((PRED-MODIF
           ((PATH GIVEN)
            (PATH
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "towards"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-PATH-PRED-ADJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "via")))))))))))))
          (ALT MAP-PATH-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF PATH}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF PATH}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF PATH}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF PATH}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF PATH})))))))
       (ALT ORIGIN-PRED-MODIF
        (:DEMO "Is there a ORIGIN predicate-modifier?")
        (((PRED-MODIF ((ORIGIN NONE))))
         ((PRED-MODIF
           ((ORIGIN GIVEN)
            (ORIGIN
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "from"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-ORIGIN-PRED-ADJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "from")))))))))))))
          (ALT MAP-ORIGIN-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF ORIGIN}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF ORIGIN}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF ORIGIN}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF ORIGIN}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF ORIGIN})))))))
       (ALT DESTINATION-PRED-MODIF
        (:DEMO "Is there a DESTINATION predicate-modifier?")
        (((PRED-MODIF ((DESTINATION NONE))))
         ((PRED-MODIF
           ((DESTINATION GIVEN)
            (DESTINATION
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "to"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-DESTINATION-PRED-ADJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "to")))))))
                ((CAT ADV))
                ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                 (BINDER ((LEX ((ALT (GIVEN "where")))))))))))))
          (ALT MAP-DESTINATION-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF DESTINATION}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF DESTINATION}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF DESTINATION}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF DESTINATION}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF DESTINATION})))))))
       (ALT DURATION-PRED-MODIF
        (:DEMO "Is there a DURATION predicate-modifier?")
        (((PRED-MODIF ((DURATION NONE))))
         ((PRED-MODIF
           ((DURATION GIVEN)
            (DURATION
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "for"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how long"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "during which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT PRED-ADJUNCT)
              (ALT CAT-DURATION-PRED-ADJUNCT (:INDEX CAT)
               (((CAT COMMON)) ((CAT MEASURE)) ((CAT ADV))))))))
          (ALT MAP-DURATION-PRED-ADJUNCT
           (((END-ADVERBIAL-4 GIVEN)
             (END-ADVERBIAL-5 {^ PRED-MODIF DURATION}))
            ((END-ADVERBIAL-3 GIVEN)
             (END-ADVERBIAL-4 {^ PRED-MODIF DURATION}))
            ((END-ADVERBIAL-2 GIVEN)
             (END-ADVERBIAL-3 {^ PRED-MODIF DURATION}))
            ((END-ADVERBIAL-1 GIVEN)
             (END-ADVERBIAL-2 {^ PRED-MODIF DURATION}))
            ((END-ADVERBIAL-1 {^ PRED-MODIF DURATION}))))))))))
    (ALT CIRCUMSTANTIALS (:INDEX CIRCUM)
     (((CIRCUM NONE))
      ((CIRCUM GIVEN)
       (CIRCUM
        ((FSET
          (LOCATION DISTANCE ORIGIN TIME DURATION FREQUENCY CO-EVENT
           REASON RESULT PURPOSE BEHALF CONDITION CONCESSIVE-CONDITION
           CONCESSION CONTRAST EXCEPTION INCLUSION SUBSTITUTION
           ADDITION ACCOMPANIMENT OPPOSITION MANNER MEANS COMPARISON
           MATTER STANDARD PERSPECTIVE TO-LOC FROM-LOC AT-LOC ON-LOC
           IN-LOC))))
       (ALT MANNER-CIRCUM (:DEMO "Is there a MANNER circumstantial?")
        (((CIRCUM ((MANNER NONE))))
         ((CIRCUM
           ((MANNER GIVEN)
            (MANNER
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-MANNER-SENT-ADJUNCT
               (((CAT ADV))
                ((CAT PP) (PREP ((LEX ((ALT (GIVEN "with")))))))))))))
          (ALT MAP-MANNER-SENT-ADJUNCT
           (((CIRCUM ((MANNER ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM MANNER POSITION))
              (((CIRCUM
                 ((MANNER
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM MANNER}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})))))
               ((CIRCUM
                 ((MANNER
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM MANNER}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM MANNER}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM MANNER}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM MANNER}))
                  ((END-ADVERBIAL-1 {^ CIRCUM MANNER})))))
               ((CIRCUM
                 ((MANNER
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM MANNER})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM MANNER}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM MANNER})
                (OPT
                 ((CIRCUM ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM MANNER})
                (OPT
                 ((CIRCUM
                   ((MANNER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                (OPT
                 ((CIRCUM ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MANNER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM MANNER}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                (OPT
                 ((CIRCUM ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MANNER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM MANNER}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                (OPT
                 ((CIRCUM ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MANNER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM MANNER}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                (OPT
                 ((CIRCUM ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM MANNER})
                (OPT
                 ((CIRCUM
                   ((MANNER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT ACCOMPANIMENT-CIRCUM
        (:DEMO "Is there a ACCOMPANIMENT circumstantial?")
        (((CIRCUM ((ACCOMPANIMENT NONE))))
         ((CIRCUM
           ((ACCOMPANIMENT GIVEN)
            (ACCOMPANIMENT
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "with"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "who"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "whom"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-ACCOMPANIMENT-SENT-ADJUNCT
               (((CAT PP)
                 (ALT ACCOMPANIMENT-POLARITY
                  (((ACCOMP-POLARITY +)
                    (PREP ((LEX ((ALT WITH (GIVEN "with")))))))
                   ((ACCOMP-POLARITY -)
                    (PREP ((LEX ((ALT WITHOUT (GIVEN "without")))))))))
                 (NP ((CASE OBJECTIVE))))))))))
          (ALT MAP-ACCOMPANIMENT-SENT-ADJUNCT
           (((CIRCUM ((ACCOMPANIMENT ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM ACCOMPANIMENT POSITION))
              (((CIRCUM
                 ((ACCOMPANIMENT
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})))))
               ((CIRCUM
                 ((ACCOMPANIMENT
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM ACCOMPANIMENT}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM ACCOMPANIMENT}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM ACCOMPANIMENT}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT}))
                  ((END-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})))))
               ((CIRCUM
                 ((ACCOMPANIMENT
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM ACCOMPANIMENT})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM ACCOMPANIMENT}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT})
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM ACCOMPANIMENT})
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM ACCOMPANIMENT}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM ACCOMPANIMENT}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                (OPT
                 ((CIRCUM
                   ((ACCOMPANIMENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT OPPOSITION-CIRCUM
        (:DEMO "Is there a OPPOSITION circumstantial?")
        (((CIRCUM ((OPPOSITION NONE))))
         ((CIRCUM
           ((OPPOSITION GIVEN)
            (OPPOSITION
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "against"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "who"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "whom"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-OPPOSITION-SENT-ADJUNCT
               (((CAT PP)
                 (PREP ((LEX ((ALT (GIVEN "against")))))))))))))
          (ALT MAP-OPPOSITION-SENT-ADJUNCT
           (((CIRCUM ((OPPOSITION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM OPPOSITION POSITION))
              (((CIRCUM
                 ((OPPOSITION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM OPPOSITION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})))))
               ((CIRCUM
                 ((OPPOSITION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM OPPOSITION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM OPPOSITION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM OPPOSITION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM OPPOSITION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM OPPOSITION})))))
               ((CIRCUM
                 ((OPPOSITION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM OPPOSITION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM OPPOSITION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM OPPOSITION})
                (OPT
                 ((CIRCUM
                   ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM OPPOSITION})
                (OPT
                 ((CIRCUM
                   ((OPPOSITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                (OPT
                 ((CIRCUM
                   ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((OPPOSITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM OPPOSITION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                (OPT
                 ((CIRCUM
                   ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((OPPOSITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM OPPOSITION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                (OPT
                 ((CIRCUM
                   ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((OPPOSITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM OPPOSITION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                (OPT
                 ((CIRCUM
                   ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                (OPT
                 ((CIRCUM
                   ((OPPOSITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT MATTER-CIRCUM (:DEMO "Is there a MATTER circumstantial?")
        (((CIRCUM ((MATTER NONE))))
         ((CIRCUM
           ((MATTER GIVEN)
            (MATTER
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-MATTER-DISJUNCT
               (((CAT PP)
                 (PREP ((LEX ((ALT (GIVEN "concerning")))))))))))))
          (ALT MAP-MATTER-DISJUNCT
           (((CIRCUM ((MATTER ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM MATTER POSITION))
              (((CIRCUM
                 ((MATTER
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM MATTER}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})))))
               ((CIRCUM
                 ((MATTER
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM MATTER}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM MATTER}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM MATTER}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM MATTER}))
                  ((END-ADVERBIAL-1 {^ CIRCUM MATTER})))))
               ((CIRCUM
                 ((MATTER
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM MATTER})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM MATTER}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM MATTER})
                (OPT
                 ((CIRCUM ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM MATTER})
                (OPT
                 ((CIRCUM
                   ((MATTER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                (OPT
                 ((CIRCUM ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MATTER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM MATTER}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                (OPT
                 ((CIRCUM ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MATTER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM MATTER}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                (OPT
                 ((CIRCUM ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MATTER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM MATTER}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                (OPT
                 ((CIRCUM ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM MATTER})
                (OPT
                 ((CIRCUM
                   ((MATTER
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT STANDARD-CIRCUM
        (:DEMO "Is there a STANDARD circumstantial?")
        (((CIRCUM ((STANDARD NONE))))
         ((CIRCUM
           ((STANDARD GIVEN)
            (STANDARD
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-STANDARD-DISJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for")))))))))))))
          (ALT MAP-STANDARD-DISJUNCT
           (((CIRCUM ((STANDARD ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM STANDARD POSITION))
              (((CIRCUM
                 ((STANDARD
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM STANDARD}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})))))
               ((CIRCUM
                 ((STANDARD
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM STANDARD}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM STANDARD}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM STANDARD}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM STANDARD}))
                  ((END-ADVERBIAL-1 {^ CIRCUM STANDARD})))))
               ((CIRCUM
                 ((STANDARD
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM STANDARD})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM STANDARD}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM STANDARD})
                (OPT
                 ((CIRCUM
                   ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM STANDARD})
                (OPT
                 ((CIRCUM
                   ((STANDARD
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                (OPT
                 ((CIRCUM
                   ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((STANDARD
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM STANDARD}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                (OPT
                 ((CIRCUM
                   ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((STANDARD
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM STANDARD}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                (OPT
                 ((CIRCUM
                   ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((STANDARD
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM STANDARD}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                (OPT
                 ((CIRCUM
                   ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM STANDARD})
                (OPT
                 ((CIRCUM
                   ((STANDARD
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT PERSPECTIVE-CIRCUM
        (:DEMO "Is there a PERSPECTIVE circumstantial?")
        (((CIRCUM ((PERSPECTIVE NONE))))
         ((CIRCUM
           ((PERSPECTIVE GIVEN)
            (PERSPECTIVE
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-PERSPECTIVE-DISJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "as")))))))))))))
          (ALT MAP-PERSPECTIVE-DISJUNCT
           (((CIRCUM ((PERSPECTIVE ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM PERSPECTIVE POSITION))
              (((CIRCUM
                 ((PERSPECTIVE
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})))))
               ((CIRCUM
                 ((PERSPECTIVE
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM PERSPECTIVE}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM PERSPECTIVE}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM PERSPECTIVE}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE}))
                  ((END-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})))))
               ((CIRCUM
                 ((PERSPECTIVE
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM PERSPECTIVE})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM PERSPECTIVE}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE})
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM PERSPECTIVE})
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM PERSPECTIVE}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM PERSPECTIVE}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                (OPT
                 ((CIRCUM
                   ((PERSPECTIVE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT BEHALF-CIRCUM (:DEMO "Is there a BEHALF circumstantial?")
        (((CIRCUM ((BEHALF NONE))))
         ((CIRCUM
           ((BEHALF GIVEN)
            (BEHALF
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "for"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "who"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "whom"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-BEHALF-SENT-ADJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for")))))))))))))
          (ALT MAP-BEHALF-SENT-ADJUNCT
           (((CIRCUM ((BEHALF ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM BEHALF POSITION))
              (((CIRCUM
                 ((BEHALF
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM BEHALF}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})))))
               ((CIRCUM
                 ((BEHALF
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM BEHALF}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM BEHALF}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM BEHALF}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM BEHALF}))
                  ((END-ADVERBIAL-1 {^ CIRCUM BEHALF})))))
               ((CIRCUM
                 ((BEHALF
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM BEHALF})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM BEHALF}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM BEHALF})
                (OPT
                 ((CIRCUM ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM BEHALF})
                (OPT
                 ((CIRCUM
                   ((BEHALF
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                (OPT
                 ((CIRCUM ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((BEHALF
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM BEHALF}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                (OPT
                 ((CIRCUM ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((BEHALF
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM BEHALF}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                (OPT
                 ((CIRCUM ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((BEHALF
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM BEHALF}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                (OPT
                 ((CIRCUM ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM BEHALF})
                (OPT
                 ((CIRCUM
                   ((BEHALF
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT DISTANCE-CIRCUM
        (:DEMO "Is there a DISTANCE circumstantial?")
        (((CIRCUM ((DISTANCE NONE))))
         ((CIRCUM
           ((DISTANCE GIVEN)
            (DISTANCE
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how far"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-DISTANCE-SENT-ADJUNCT
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for"))))))
                 (NP ((CAT ((ALT (COMMON MEASURE)))))))))))))
          (ALT MAP-DISTANCE-SENT-ADJUNCT
           (((CIRCUM ((DISTANCE ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM DISTANCE POSITION))
              (((CIRCUM
                 ((DISTANCE
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM DISTANCE}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})))))
               ((CIRCUM
                 ((DISTANCE
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM DISTANCE}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM DISTANCE}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM DISTANCE}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM DISTANCE}))
                  ((END-ADVERBIAL-1 {^ CIRCUM DISTANCE})))))
               ((CIRCUM
                 ((DISTANCE
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM DISTANCE})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM DISTANCE}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM DISTANCE})
                (OPT
                 ((CIRCUM
                   ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM DISTANCE})
                (OPT
                 ((CIRCUM
                   ((DISTANCE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                (OPT
                 ((CIRCUM
                   ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((DISTANCE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM DISTANCE}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                (OPT
                 ((CIRCUM
                   ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((DISTANCE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM DISTANCE}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                (OPT
                 ((CIRCUM
                   ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((DISTANCE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM DISTANCE}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                (OPT
                 ((CIRCUM
                   ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                (OPT
                 ((CIRCUM
                   ((DISTANCE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT LOCATION-CIRCUM
        (:DEMO "Is there a LOCATION circumstantial?")
        (((CIRCUM ((LOCATION NONE))))
         ((CIRCUM
           ((LOCATION GIVEN)
            (LOCATION
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "where"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-LOCATION-SENT-ADJUNCT (:INDEX CAT)
               (((CAT PP)
                 (ALT
                  (((PREP ((LEX GIVEN))))
                   ((DISTINCT ((CAR ((PREP ((LEX GIVEN)))))))))))
                ((CAT ADV)) ((CAT ADDRESS))))))))
          (ALT MAP-LOCATION-SENT-ADJUNCT
           (((CIRCUM ((LOCATION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM LOCATION POSITION))
              (((CIRCUM
                 ((LOCATION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM LOCATION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})))))
               ((CIRCUM
                 ((LOCATION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM LOCATION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM LOCATION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM LOCATION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM LOCATION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM LOCATION})))))
               ((CIRCUM
                 ((LOCATION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM LOCATION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM LOCATION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM LOCATION})
                (OPT
                 ((CIRCUM
                   ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM LOCATION})
                (OPT
                 ((CIRCUM
                   ((LOCATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                (OPT
                 ((CIRCUM
                   ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((LOCATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM LOCATION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                (OPT
                 ((CIRCUM
                   ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((LOCATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM LOCATION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                (OPT
                 ((CIRCUM
                   ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((LOCATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM LOCATION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                (OPT
                 ((CIRCUM
                   ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM LOCATION})
                (OPT
                 ((CIRCUM
                   ((LOCATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT DURATION-CIRCUM
        (:DEMO "Is there a DURATION circumstantial?")
        (((CIRCUM ((DURATION NONE))))
         ((CIRCUM
           ((DURATION GIVEN)
            (DURATION
             ((QUESTION-PREP ((LEX ((ALT (GIVEN "for"))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how long"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "during which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-DURATION-SENT-ADJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for"))))))
                 (NP ((CAT ((ALT (COMMON MEASURE)))))))
                ((CAT CLAUSE)
                 (MOOD
                  ((ALT DURATION-MOOD
                    (BOUND-ADVERBIAL PRESENT-PARTICIPLE PAST-PARTICIPLE
                     VERBLESS))))
                 (BINDER ((LEX GIVEN))))))))))
          (ALT MAP-DURATION-SENT-ADJUNCT
           (((CIRCUM ((DURATION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM DURATION POSITION))
              (((CIRCUM
                 ((DURATION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM DURATION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})))))
               ((CIRCUM
                 ((DURATION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM DURATION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM DURATION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM DURATION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM DURATION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM DURATION})))))
               ((CIRCUM
                 ((DURATION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM DURATION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM DURATION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM DURATION})
                (OPT
                 ((CIRCUM
                   ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM DURATION})
                (OPT
                 ((CIRCUM
                   ((DURATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                (OPT
                 ((CIRCUM
                   ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((DURATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM DURATION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                (OPT
                 ((CIRCUM
                   ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((DURATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM DURATION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                (OPT
                 ((CIRCUM
                   ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((DURATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM DURATION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                (OPT
                 ((CIRCUM
                   ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM DURATION})
                (OPT
                 ((CIRCUM
                   ((DURATION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT FREQUENCY-CIRCUM
        (:DEMO "Is there a FREQUENCY circumstantial?")
        (((CIRCUM ((FREQUENCY NONE))))
         ((CIRCUM
           ((FREQUENCY GIVEN)
            (FREQUENCY
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how often"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN "at which"))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-FREQUENCY-SENT-ADJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX GIVEN)))) ((CAT NP))
                ((CAT ADV))))))))
          (ALT MAP-FREQUENCY-SENT-ADJUNCT
           (((CIRCUM ((FREQUENCY ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM FREQUENCY POSITION))
              (((CIRCUM
                 ((FREQUENCY
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM FREQUENCY}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})))))
               ((CIRCUM
                 ((FREQUENCY
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM FREQUENCY}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM FREQUENCY}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM FREQUENCY}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM FREQUENCY}))
                  ((END-ADVERBIAL-1 {^ CIRCUM FREQUENCY})))))
               ((CIRCUM
                 ((FREQUENCY
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM FREQUENCY})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM FREQUENCY}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM FREQUENCY})
                (OPT
                 ((CIRCUM
                   ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM FREQUENCY})
                (OPT
                 ((CIRCUM
                   ((FREQUENCY
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                (OPT
                 ((CIRCUM
                   ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((FREQUENCY
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM FREQUENCY}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                (OPT
                 ((CIRCUM
                   ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((FREQUENCY
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM FREQUENCY}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                (OPT
                 ((CIRCUM
                   ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((FREQUENCY
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM FREQUENCY}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                (OPT
                 ((CIRCUM
                   ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                (OPT
                 ((CIRCUM
                   ((FREQUENCY
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT TIME-CIRCUM (:DEMO "Is there a TIME circumstantial?")
        (((CIRCUM ((TIME NONE))))
         ((CIRCUM
           ((TIME GIVEN)
            (TIME ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                   (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "when"))))))
                   (RELATIVE-MARKER ((LEX ((ALT (GIVEN "when"))))))
                   (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                   (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                   (SYNT-FUNCT SENT-ADJUNCT)
                   (ALT CAT-TIME-SENT-ADJUNCT (:INDEX CAT)
                    (((CAT PP) (PREP ((LEX GIVEN)))) ((CAT NP))
                     ((CAT ADV)) ((CAT DATE))
                     ((CAT CLAUSE)
                      (MOOD
                       ((ALT TIME-MOOD
                         (BOUND-ADVERBIAL PRESENT-PARTICIPLE
                          PAST-PARTICIPLE VERBLESS))))
                      (BINDER ((LEX ((ALT (GIVEN "when")))))))
                     ((CAT LIST))))))))
          (ALT MAP-TIME-SENT-ADJUNCT
           (((CIRCUM ((TIME ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN (:INDEX (CIRCUM TIME POSITION))
              (((CIRCUM
                 ((TIME ((POSITION FRONT)
                         (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM TIME}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM TIME})))))
               ((CIRCUM
                 ((TIME ((POSITION END)
                         (OPT
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM TIME}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM TIME}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM TIME}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM TIME}))
                  ((END-ADVERBIAL-1 {^ CIRCUM TIME})))))
               ((CIRCUM
                 ((TIME ((POSITION HEADER)
                         (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM TIME})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM TIME}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM TIME})
                (OPT
                 ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM TIME})
                (OPT
                 ((CIRCUM
                   ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                (OPT
                 ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM TIME}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                (OPT
                 ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM TIME}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                (OPT
                 ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM TIME}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                (OPT
                 ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM TIME})
                (OPT
                 ((CIRCUM
                   ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT MEANS-CIRCUM (:DEMO "Is there a MEANS circumstantial?")
        (((CIRCUM ((MEANS NONE))))
         ((CIRCUM
           ((MEANS GIVEN)
            (MEANS
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-MEANS-SENT-ADJUNCT
               (((CAT CLAUSE)
                 (MOOD
                  ((ALT MEANS-MOOD
                    (PRESENT-PARTICIPLE PAST-PARTICIPLE))))
                 (BINDER ((LEX ((ALT (GIVEN "by")))))))
                ((CAT PP) (NP ((DETERMINER NONE)))
                 (PREP ((LEX ((ALT (GIVEN "by")))))))))))))
          (ALT MAP-MEANS-SENT-ADJUNCT
           (((CIRCUM ((MEANS ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM MEANS POSITION))
              (((CIRCUM
                 ((MEANS
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM MEANS}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})))))
               ((CIRCUM
                 ((MEANS
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM MEANS}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM MEANS}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM MEANS}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM MEANS}))
                  ((END-ADVERBIAL-1 {^ CIRCUM MEANS})))))
               ((CIRCUM
                 ((MEANS
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM MEANS})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM MEANS}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM MEANS})
                (OPT
                 ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM MEANS})
                (OPT
                 ((CIRCUM
                   ((MEANS
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                (OPT
                 ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MEANS
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM MEANS}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                (OPT
                 ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MEANS
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM MEANS}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                (OPT
                 ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((MEANS
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM MEANS}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                (OPT
                 ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM MEANS})
                (OPT
                 ((CIRCUM
                   ((MEANS
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT REASON-CIRCUM (:DEMO "Is there a reason adverbial?")
        (((CIRCUM ((REASON NONE))))
         ((CIRCUM ((REASON GIVEN)))
          (ALT SINCE-BECAUSE
           (((CIRCUM
              ((REASON
                ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                 (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "why"))))))
                 (RELATIVE-MARKER ((LEX ((ALT (GIVEN "why"))))))
                 (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                 (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))))
               (REASON
                ((ALT BECAUSE-CAT
                  (((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                    (BINDER ((LEX ((ALT (GIVEN "because")))))))
                   ((CAT PP)
                    (PREP ((LEX ((ALT (GIVEN "because of")))))))))))))
             (ALT MAP-REASON-SENT-ADJUNCT
              (((CIRCUM ((REASON ((POSITION GIVEN)))))
                (ALT CIRCUM-POSITION-GIVEN
                 (:INDEX (CIRCUM REASON POSITION))
                 (((CIRCUM
                    ((REASON
                      ((POSITION FRONT)
                       (OPT ((PUNCTUATION ((AFTER ",")))))))))
                   (ALT FRONT-CIRCUM
                    (((FRONT-ADVERBIAL-1 GIVEN)
                      (FRONT-ADVERBIAL-2 {^ CIRCUM REASON}))
                     ((FRONT-ADVERBIAL-1 {^ CIRCUM REASON})))))
                  ((CIRCUM
                    ((REASON
                      ((POSITION END)
                       (OPT
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (ALT END-CIRCUM
                    (((END-ADVERBIAL-4 GIVEN)
                      (END-ADVERBIAL-5 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-3 GIVEN)
                      (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-2 GIVEN)
                      (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-1 GIVEN)
                      (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-1 {^ CIRCUM REASON})))))
                  ((CIRCUM
                    ((REASON
                      ((POSITION HEADER)
                       (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                   (ALT HEADER-CIRCUM
                    (((HEADERS ((1 GIVEN)))
                      (HEADERS
                       ((2 {^ ^ CIRCUM REASON})
                        (2 ((PUNCTUATION ((BEFORE ","))))))))
                     ((HEADERS ((1 {^ ^ CIRCUM REASON}))))))))))
               ((ALT CIRCUM-POSITION-UNSPECIFIED
                 (((END-ADVERBIAL-5 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ","))))))))))))))))
            ((CIRCUM
              ((REASON
                ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                 (BINDER
                  ((CAT #(UNDER CONJ)) (LEX #(UNDER SINCE))))))))
             (ALT MAP-REASON-DISJUNCT
              (((CIRCUM ((REASON ((POSITION GIVEN)))))
                (ALT CIRCUM-POSITION-GIVEN
                 (:INDEX (CIRCUM REASON POSITION))
                 (((CIRCUM
                    ((REASON
                      ((POSITION FRONT)
                       (OPT ((PUNCTUATION ((AFTER ",")))))))))
                   (ALT FRONT-CIRCUM
                    (((FRONT-ADVERBIAL-1 GIVEN)
                      (FRONT-ADVERBIAL-2 {^ CIRCUM REASON}))
                     ((FRONT-ADVERBIAL-1 {^ CIRCUM REASON})))))
                  ((CIRCUM
                    ((REASON
                      ((POSITION END)
                       (OPT
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (ALT END-CIRCUM
                    (((END-ADVERBIAL-4 GIVEN)
                      (END-ADVERBIAL-5 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-3 GIVEN)
                      (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-2 GIVEN)
                      (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-1 GIVEN)
                      (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                     ((END-ADVERBIAL-1 {^ CIRCUM REASON})))))
                  ((CIRCUM
                    ((REASON
                      ((POSITION HEADER)
                       (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                   (ALT HEADER-CIRCUM
                    (((HEADERS ((1 GIVEN)))
                      (HEADERS
                       ((2 {^ ^ CIRCUM REASON})
                        (2 ((PUNCTUATION ((BEFORE ","))))))))
                     ((HEADERS ((1 {^ ^ CIRCUM REASON}))))))))))
               ((ALT CIRCUM-POSITION-UNSPECIFIED
                 (((END-ADVERBIAL-5 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 {^ CIRCUM REASON})
                   (OPT
                    ((CIRCUM
                      ((REASON
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))))))))))))))
       (ALT PURPOSE-CIRCUM (:DEMO "Is there a PURPOSE circumstantial?")
        (((CIRCUM ((PURPOSE NONE))))
         ((CIRCUM
           ((PURPOSE GIVEN)
            (PURPOSE
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "why"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-PURPOSE-SENT-ADJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for")))))))
                ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                 (BINDER ((LEX ((ALT (GIVEN "so")))))))
                ((CAT CLAUSE)
                 (MOOD ((ALT (TO-INFINITIVE FOR-TO-INFINITIVE))))
                 (BINDER
                  ((LEX ((ALT (GIVEN "in order" NONE)))))))))))))
          (ALT MAP-PURPOSE-SENT-ADJUNCT
           (((CIRCUM ((PURPOSE ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM PURPOSE POSITION))
              (((CIRCUM
                 ((PURPOSE
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM PURPOSE}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})))))
               ((CIRCUM
                 ((PURPOSE
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM PURPOSE}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM PURPOSE}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM PURPOSE}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM PURPOSE}))
                  ((END-ADVERBIAL-1 {^ CIRCUM PURPOSE})))))
               ((CIRCUM
                 ((PURPOSE
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM PURPOSE})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM PURPOSE}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM PURPOSE})
                (OPT
                 ((CIRCUM ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM PURPOSE})
                (OPT
                 ((CIRCUM
                   ((PURPOSE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                (OPT
                 ((CIRCUM ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((PURPOSE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM PURPOSE}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                (OPT
                 ((CIRCUM ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((PURPOSE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM PURPOSE}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                (OPT
                 ((CIRCUM ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((PURPOSE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM PURPOSE}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                (OPT
                 ((CIRCUM ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                (OPT
                 ((CIRCUM
                   ((PURPOSE
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT ADDITION-CIRCUM (:DEMO "Is there a addition adverbial?")
        (((CIRCUM ((ADDITION NONE))))
         ((CIRCUM ((ADDITION GIVEN)))
          (ALT ADDITION-CAT
           (((CIRCUM
              ((ADDITION
                ((CAT CLAUSE) (MOOD PRESENT-PARTICIPLE)
                 (BINDER ((LEX ((ALT (GIVEN "in addition to"))))))
                 (QUESTION-PREP
                  ((LEX ((ALT (GIVEN "in addition to"))))))
                 (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "what"))))))
                 (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
                 (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                 (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))))))
             (ALT MAP-ADDITION-SENT-ADJUNCT
              (((CIRCUM ((ADDITION ((POSITION GIVEN)))))
                (ALT CIRCUM-POSITION-GIVEN
                 (:INDEX (CIRCUM ADDITION POSITION))
                 (((CIRCUM
                    ((ADDITION
                      ((POSITION FRONT)
                       (OPT ((PUNCTUATION ((AFTER ",")))))))))
                   (ALT FRONT-CIRCUM
                    (((FRONT-ADVERBIAL-1 GIVEN)
                      (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                     ((FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                  ((CIRCUM
                    ((ADDITION
                      ((POSITION END)
                       (OPT
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (ALT END-CIRCUM
                    (((END-ADVERBIAL-4 GIVEN)
                      (END-ADVERBIAL-5 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-3 GIVEN)
                      (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-2 GIVEN)
                      (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-1 GIVEN)
                      (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                  ((CIRCUM
                    ((ADDITION
                      ((POSITION HEADER)
                       (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                   (ALT HEADER-CIRCUM
                    (((HEADERS ((1 GIVEN)))
                      (HEADERS
                       ((2 {^ ^ CIRCUM ADDITION})
                        (2 ((PUNCTUATION ((BEFORE ","))))))))
                     ((HEADERS ((1 {^ ^ CIRCUM ADDITION}))))))))))
               ((ALT CIRCUM-POSITION-UNSPECIFIED
                 (((END-ADVERBIAL-5 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ","))))))))))))))))
            ((CIRCUM ((ADDITION ((CAT PP)))))
             (ALT MAP-ADDITION-DISJUNCT
              (((CIRCUM ((ADDITION ((POSITION GIVEN)))))
                (ALT CIRCUM-POSITION-GIVEN
                 (:INDEX (CIRCUM ADDITION POSITION))
                 (((CIRCUM
                    ((ADDITION
                      ((POSITION FRONT)
                       (OPT ((PUNCTUATION ((AFTER ",")))))))))
                   (ALT FRONT-CIRCUM
                    (((FRONT-ADVERBIAL-1 GIVEN)
                      (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                     ((FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                  ((CIRCUM
                    ((ADDITION
                      ((POSITION END)
                       (OPT
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (ALT END-CIRCUM
                    (((END-ADVERBIAL-4 GIVEN)
                      (END-ADVERBIAL-5 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-3 GIVEN)
                      (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-2 GIVEN)
                      (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-1 GIVEN)
                      (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                     ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                  ((CIRCUM
                    ((ADDITION
                      ((POSITION HEADER)
                       (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                   (ALT HEADER-CIRCUM
                    (((HEADERS ((1 GIVEN)))
                      (HEADERS
                       ((2 {^ ^ CIRCUM ADDITION})
                        (2 ((PUNCTUATION ((BEFORE ","))))))))
                     ((HEADERS ((1 {^ ^ CIRCUM ADDITION}))))))))))
               ((ALT CIRCUM-POSITION-UNSPECIFIED
                 (((END-ADVERBIAL-5 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ","))))))))))
                  ((END-ADVERBIAL-4 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))
                   (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                  ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})
                   (OPT
                    ((CIRCUM
                      ((ADDITION
                        ((SYNT-FUNCT #(UNDER DISJUNCT))
                         (PUNCTUATION ((BEFORE ",")))))))))))))))))))))
       (ALT COMPARISON-CIRCUM
        (:DEMO "Is there a COMPARISON circumstantial?")
        (((CIRCUM ((COMPARISON NONE))))
         ((CIRCUM
           ((COMPARISON GIVEN)
            (COMPARISON
             ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
              (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
              (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
              (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
              (SYNT-FUNCT SENT-ADJUNCT)
              (ALT CAT-COMPARISON-SENT-ADJUNCT (:INDEX CAT)
               (((CAT PP)
                 (ALT COMPAR-POLARITY
                  (((COMP-POLARITY +)
                    (PREP ((LEX ((ALT COMPAR-PREP+ (GIVEN "like")))))))
                   ((COMP-POLARITY -)
                    (PREP
                     ((LEX
                       ((ALT COMPAR-PREP-
                         (GIVEN "unlike"))))))))))))))))
          (ALT MAP-COMPARISON-SENT-ADJUNCT
           (((CIRCUM ((COMPARISON ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM COMPARISON POSITION))
              (((CIRCUM
                 ((COMPARISON
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM COMPARISON}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})))))
               ((CIRCUM
                 ((COMPARISON
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM COMPARISON}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM COMPARISON}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM COMPARISON}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM COMPARISON}))
                  ((END-ADVERBIAL-1 {^ CIRCUM COMPARISON})))))
               ((CIRCUM
                 ((COMPARISON
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM COMPARISON})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM COMPARISON}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM COMPARISON})
                (OPT
                 ((CIRCUM
                   ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM COMPARISON})
                (OPT
                 ((CIRCUM
                   ((COMPARISON
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                (OPT
                 ((CIRCUM
                   ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((COMPARISON
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM COMPARISON}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                (OPT
                 ((CIRCUM
                   ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((COMPARISON
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM COMPARISON}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                (OPT
                 ((CIRCUM
                   ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((COMPARISON
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM COMPARISON}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                (OPT
                 ((CIRCUM
                   ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                (OPT
                 ((CIRCUM
                   ((COMPARISON
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT CONCESSION-CIRCUM
        (:DEMO "Is there a CONCESSION circumstantial?")
        (((CIRCUM ((CONCESSION NONE))))
         ((CIRCUM
           ((CONCESSION GIVEN)
            (CONCESSION
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-CONCESSION-DISJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "in spite of")))))))
                ((CAT CLAUSE)
                 (MOOD
                  ((ALT CONCESSION-MOOD
                    (BOUND-ADVERBIAL PRESENT-PARTICIPLE PAST-PARTICIPLE
                     VERBLESS))))
                 (BINDER ((LEX ((ALT (GIVEN "although")))))))))))))
          (ALT MAP-CONCESSION-DISJUNCT
           (((CIRCUM ((CONCESSION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM CONCESSION POSITION))
              (((CIRCUM
                 ((CONCESSION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM CONCESSION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})))))
               ((CIRCUM
                 ((CONCESSION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM CONCESSION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM CONCESSION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM CONCESSION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM CONCESSION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM CONCESSION})))))
               ((CIRCUM
                 ((CONCESSION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM CONCESSION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM CONCESSION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM CONCESSION})
                (OPT
                 ((CIRCUM
                   ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM CONCESSION})
                (OPT
                 ((CIRCUM
                   ((CONCESSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                (OPT
                 ((CIRCUM
                   ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONCESSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM CONCESSION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                (OPT
                 ((CIRCUM
                   ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONCESSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM CONCESSION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                (OPT
                 ((CIRCUM
                   ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONCESSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM CONCESSION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                (OPT
                 ((CIRCUM
                   ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                (OPT
                 ((CIRCUM
                   ((CONCESSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT CONTRAST-CIRCUM
        (:DEMO "Is there a CONTRAST circumstantial?")
        (((CIRCUM ((CONTRAST NONE))))
         ((CIRCUM
           ((CONTRAST GIVEN)
            (CONTRAST
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-CONTRAST-DISJUNCT (:INDEX CAT)
               (((CAT PP)
                 (PREP ((LEX ((ALT (GIVEN "in contrast to")))))))
                ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                 (BINDER ((LEX ((ALT (GIVEN "whereas")))))))))))))
          (ALT MAP-CONTRAST-DISJUNCT
           (((CIRCUM ((CONTRAST ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM CONTRAST POSITION))
              (((CIRCUM
                 ((CONTRAST
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM CONTRAST}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})))))
               ((CIRCUM
                 ((CONTRAST
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM CONTRAST}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM CONTRAST}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM CONTRAST}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM CONTRAST}))
                  ((END-ADVERBIAL-1 {^ CIRCUM CONTRAST})))))
               ((CIRCUM
                 ((CONTRAST
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM CONTRAST})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM CONTRAST}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM CONTRAST})
                (OPT
                 ((CIRCUM
                   ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM CONTRAST})
                (OPT
                 ((CIRCUM
                   ((CONTRAST
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                (OPT
                 ((CIRCUM
                   ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONTRAST
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM CONTRAST}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                (OPT
                 ((CIRCUM
                   ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONTRAST
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM CONTRAST}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                (OPT
                 ((CIRCUM
                   ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONTRAST
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM CONTRAST}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                (OPT
                 ((CIRCUM
                   ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                (OPT
                 ((CIRCUM
                   ((CONTRAST
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT EXCEPTION-CIRCUM
        (:DEMO "Is there a EXCEPTION circumstantial?")
        (((CIRCUM ((EXCEPTION NONE))))
         ((CIRCUM
           ((EXCEPTION GIVEN)
            (EXCEPTION
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-EXCEPTION-DISJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "except")))))))
                ((CAT CLAUSE) (MOOD PRESENT-PARTICIPLE)
                 (BINDER ((LEX ((ALT (GIVEN "except")))))))))))))
          (ALT MAP-EXCEPTION-DISJUNCT
           (((CIRCUM ((EXCEPTION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM EXCEPTION POSITION))
              (((CIRCUM
                 ((EXCEPTION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM EXCEPTION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})))))
               ((CIRCUM
                 ((EXCEPTION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM EXCEPTION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM EXCEPTION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM EXCEPTION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM EXCEPTION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM EXCEPTION})))))
               ((CIRCUM
                 ((EXCEPTION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM EXCEPTION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM EXCEPTION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM EXCEPTION})
                (OPT
                 ((CIRCUM
                   ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM EXCEPTION})
                (OPT
                 ((CIRCUM
                   ((EXCEPTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                (OPT
                 ((CIRCUM
                   ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((EXCEPTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM EXCEPTION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                (OPT
                 ((CIRCUM
                   ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((EXCEPTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM EXCEPTION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                (OPT
                 ((CIRCUM
                   ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((EXCEPTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM EXCEPTION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                (OPT
                 ((CIRCUM
                   ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                (OPT
                 ((CIRCUM
                   ((EXCEPTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT SUBSTITUTION-CIRCUM
        (:DEMO "Is there a SUBSTITUTION circumstantial?")
        (((CIRCUM ((SUBSTITUTION NONE))))
         ((CIRCUM
           ((SUBSTITUTION GIVEN)
            (SUBSTITUTION
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-SUBSTITUTION-DISJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "instead of")))))))
                ((CAT CLAUSE)
                 (MOOD ((ALT (PRESENT-PARTICIPLE BARE-INFINITIVE))))
                 (BINDER ((LEX ((ALT (GIVEN "rather than")))))))))))))
          (ALT MAP-SUBSTITUTION-DISJUNCT
           (((CIRCUM ((SUBSTITUTION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM SUBSTITUTION POSITION))
              (((CIRCUM
                 ((SUBSTITUTION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})))))
               ((CIRCUM
                 ((SUBSTITUTION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM SUBSTITUTION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM SUBSTITUTION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM SUBSTITUTION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})))))
               ((CIRCUM
                 ((SUBSTITUTION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM SUBSTITUTION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM SUBSTITUTION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION})
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM SUBSTITUTION})
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM SUBSTITUTION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM SUBSTITUTION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                (OPT
                 ((CIRCUM
                   ((SUBSTITUTION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT CONDITION-CIRCUM
        (:DEMO "Is there a CONDITION circumstantial?")
        (((CIRCUM ((CONDITION NONE))))
         ((CIRCUM
           ((CONDITION GIVEN)
            (CONDITION
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-CONDITION-DISJUNCT
               (((CAT CLAUSE)
                 (MOOD
                  ((ALT CONDITION-MOOD
                    (BOUND-ADVERBIAL PAST-PARTICIPLE VERBLESS))))
                 (ALT COND-POLARITY (:INDEX POLARITY)
                  (((COND-POLARITY +)
                    (BINDER ((LEX ((ALT (GIVEN "if")))))))
                   ((COND-POLARITY -)
                    (BINDER ((LEX ((ALT (GIVEN "unless"))))))))))))))))
          (ALT MAP-CONDITION-DISJUNCT
           (((CIRCUM ((CONDITION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM CONDITION POSITION))
              (((CIRCUM
                 ((CONDITION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM CONDITION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})))))
               ((CIRCUM
                 ((CONDITION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM CONDITION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM CONDITION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM CONDITION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM CONDITION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM CONDITION})))))
               ((CIRCUM
                 ((CONDITION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM CONDITION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM CONDITION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM CONDITION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM CONDITION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM CONDITION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT CONCESSIVE-CONDITION-CIRCUM
        (:DEMO "Is there a CONCESSIVE-CONDITION circumstantial?")
        (((CIRCUM ((CONCESSIVE-CONDITION NONE))))
         ((CIRCUM
           ((CONCESSIVE-CONDITION GIVEN)
            (CONCESSIVE-CONDITION
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-CONCESSIVE-CONDITION-DISJUNCT
               (((CAT CLAUSE)
                 (MOOD
                  ((ALT CONCESSIVE-CONDITION-MOOD
                    (BOUND-ADVERBIAL PAST-PARTICIPLE PRESENT-PARTICIPLE
                     VERBLESS))))
                 (BINDER ((LEX ((ALT (GIVEN "even if")))))))))))))
          (ALT MAP-CONCESSIVE-CONDITION-DISJUNCT
           (((CIRCUM ((CONCESSIVE-CONDITION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM CONCESSIVE-CONDITION POSITION))
              (((CIRCUM
                 ((CONCESSIVE-CONDITION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM CONCESSIVE-CONDITION}))
                  ((FRONT-ADVERBIAL-1
                    {^ CIRCUM CONCESSIVE-CONDITION})))))
               ((CIRCUM
                 ((CONCESSIVE-CONDITION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM CONCESSIVE-CONDITION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM CONCESSIVE-CONDITION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM CONCESSIVE-CONDITION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM CONCESSIVE-CONDITION}))
                  ((END-ADVERBIAL-1
                    {^ CIRCUM CONCESSIVE-CONDITION})))))
               ((CIRCUM
                 ((CONCESSIVE-CONDITION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM CONCESSIVE-CONDITION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS
                    ((1 {^ ^ CIRCUM CONCESSIVE-CONDITION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM CONCESSIVE-CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM CONCESSIVE-CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM CONCESSIVE-CONDITION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM CONCESSIVE-CONDITION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM CONCESSIVE-CONDITION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                (OPT
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT INCLUSION-CIRCUM
        (:DEMO "Is there a INCLUSION circumstantial?")
        (((CIRCUM ((INCLUSION NONE))))
         ((CIRCUM
           ((INCLUSION GIVEN)
            (INCLUSION
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-INCLUSION-DISJUNCT (:INDEX CAT)
               (((CAT PP) (PREP ((LEX ((ALT (GIVEN "including")))))))
                ((CAT CLAUSE)
                 (BINDER ((LEX ((ALT (GIVEN "including"))))))
                 (MOOD PRESENT-PARTICIPLE))
                ((CAT CLAUSE)
                 (BINDER ((LEX ((ALT (GIVEN "including"))))))
                 (MOOD VERBLESS))))))))
          (ALT MAP-INCLUSION-DISJUNCT
           (((CIRCUM ((INCLUSION ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM INCLUSION POSITION))
              (((CIRCUM
                 ((INCLUSION
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM INCLUSION}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})))))
               ((CIRCUM
                 ((INCLUSION
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM INCLUSION}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM INCLUSION}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM INCLUSION}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM INCLUSION}))
                  ((END-ADVERBIAL-1 {^ CIRCUM INCLUSION})))))
               ((CIRCUM
                 ((INCLUSION
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM INCLUSION})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM INCLUSION}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM INCLUSION})
                (OPT
                 ((CIRCUM
                   ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM INCLUSION})
                (OPT
                 ((CIRCUM
                   ((INCLUSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                (OPT
                 ((CIRCUM
                   ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((INCLUSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM INCLUSION}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                (OPT
                 ((CIRCUM
                   ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((INCLUSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM INCLUSION}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                (OPT
                 ((CIRCUM
                   ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((INCLUSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM INCLUSION}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                (OPT
                 ((CIRCUM
                   ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                (OPT
                 ((CIRCUM
                   ((INCLUSION
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT CO-EVENT-CIRCUM
        (:DEMO "Is there a CO-EVENT circumstantial?")
        (((CIRCUM ((CO-EVENT NONE))))
         ((CIRCUM
           ((CO-EVENT GIVEN)
            (CO-EVENT
             ((SYNT-FUNCT DISJUNCT)
              (ALT CAT-CO-EVENT-DISJUNCT
               (((CAT CLAUSE)
                 (ALT CO-EVENT-HABITUAL (:INDEX HABITUAL)
                  (((HABITUAL NONE)
                    (MOOD
                     ((ALT CO-EVENT-MOOD
                       (PRESENT-PARTICIPLE PAST-PARTICIPLE VERBLESS))))
                    (BINDER
                     ((ALT CO-EVENT-BINDER (NONE ((LEX GIVEN)))))))
                   ((HABITUAL #(UNDER YES))
                    (MOOD
                     ((ALT CO-EVENT-HABITUAL-MOOD
                       (BOUND-ADVERBIAL VERBLESS))))
                    (BINDER
                     ((LEX ((ALT (GIVEN "whenever"))))))))))))))))
          (ALT MAP-CO-EVENT-DISJUNCT
           (((CIRCUM ((CO-EVENT ((POSITION GIVEN)))))
             (ALT CIRCUM-POSITION-GIVEN
              (:INDEX (CIRCUM CO-EVENT POSITION))
              (((CIRCUM
                 ((CO-EVENT
                   ((POSITION FRONT)
                    (OPT ((PUNCTUATION ((AFTER ",")))))))))
                (ALT FRONT-CIRCUM
                 (((FRONT-ADVERBIAL-1 GIVEN)
                   (FRONT-ADVERBIAL-2 {^ CIRCUM CO-EVENT}))
                  ((FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})))))
               ((CIRCUM
                 ((CO-EVENT
                   ((POSITION END)
                    (OPT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (ALT END-CIRCUM
                 (((END-ADVERBIAL-4 GIVEN)
                   (END-ADVERBIAL-5 {^ CIRCUM CO-EVENT}))
                  ((END-ADVERBIAL-3 GIVEN)
                   (END-ADVERBIAL-4 {^ CIRCUM CO-EVENT}))
                  ((END-ADVERBIAL-2 GIVEN)
                   (END-ADVERBIAL-3 {^ CIRCUM CO-EVENT}))
                  ((END-ADVERBIAL-1 GIVEN)
                   (END-ADVERBIAL-2 {^ CIRCUM CO-EVENT}))
                  ((END-ADVERBIAL-1 {^ CIRCUM CO-EVENT})))))
               ((CIRCUM
                 ((CO-EVENT
                   ((POSITION HEADER)
                    (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                (ALT HEADER-CIRCUM
                 (((HEADERS ((1 GIVEN)))
                   (HEADERS
                    ((2 {^ ^ CIRCUM CO-EVENT})
                     (2 ((PUNCTUATION ((BEFORE ","))))))))
                  ((HEADERS ((1 {^ ^ CIRCUM CO-EVENT}))))))))))
            ((ALT CIRCUM-POSITION-UNSPECIFIED
              (((END-ADVERBIAL-5 GIVEN)
                (FRONT-ADVERBIAL-2 {^ CIRCUM CO-EVENT})
                (OPT
                 ((CIRCUM
                   ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (END-ADVERBIAL-5 {^ CIRCUM CO-EVENT})
                (OPT
                 ((CIRCUM
                   ((CO-EVENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))
               ((END-ADVERBIAL-4 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                (OPT
                 ((CIRCUM
                   ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CO-EVENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-4 {^ CIRCUM CO-EVENT}))
               ((END-ADVERBIAL-3 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                (OPT
                 ((CIRCUM
                   ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CO-EVENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-3 {^ CIRCUM CO-EVENT}))
               ((END-ADVERBIAL-2 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                (OPT
                 ((CIRCUM
                   ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                (OPT
                 ((CIRCUM
                   ((CO-EVENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ",")))))))))
                (END-ADVERBIAL-2 {^ CIRCUM CO-EVENT}))
               ((END-ADVERBIAL-1 GIVEN)
                (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                (OPT
                 ((CIRCUM
                   ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
               ((END-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                (OPT
                 ((CIRCUM
                   ((CO-EVENT
                     ((SYNT-FUNCT #(UNDER DISJUNCT))
                      (PUNCTUATION ((BEFORE ","))))))))))))))))))
       (ALT RESULT-CIRCUM (:DEMO "Is there a RESULT circumstantial?")
        (((CIRCUM ((RESULT NONE))))
         ((CIRCUM
           ((RESULT GIVEN)
            (RESULT
             ((SYNT-FUNCT DISJUNCT)
              (OPT ((PUNCTUATION ((BEFORE ",")))))
              (ALT CAT-RESULT-DISJUNCT
               (((CAT CLAUSE)
                 (ALT RESULT-MOOD
                  (((MOOD BOUND-ADVERBIAL)
                    (BINDER ((LEX ((ALT (GIVEN "so")))))))
                   ((MOOD TO-INFINITIVE) (BINDER NONE)))))))))))
          (FINAL-ADVERBIAL {^ CIRCUM RESULT}))))
       (ALT HEADER (:INDEX HEADERS)
        (((HEADERS NONE))
         ((HEADERS GIVEN) (HEADERS ((FSET (1 2))))
          (ALT LAST-HEADER
           (((HEADERS ((2 GIVEN)))
             (HEADERS ((2 ((PUNCTUATION ((AFTER "--"))))))))
            ((HEADERS ((1 GIVEN)))
             (HEADERS ((1 ((PUNCTUATION ((AFTER "--"))))))))))
          (ALT NEXT-TO-HEADER
           (((FRONT-ADVERBIAL-1 GIVEN)
             (FRONT-ADVERBIAL-1 ((PUNCTUATION ((CAPITALIZE YES))))))
            ((COMPLEX NONE)
             (SYNT-ROLES
              ((SUBJECT GIVEN)
               (SUBJECT ((PUNCTUATION ((CAPITALIZE YES))))))))
            ((COMPLEX GIVEN)
             (ALT COMPLEX-NEXT-TO-HEADER
              
              (((DISTINCT
                 ((CAR ((SYNT-ROLES
                         ((SUBJECT GIVEN)
                          (SUBJECT
                           ((PUNCTUATION ((CAPITALIZE YES))))))))))))
               ((DISTINCT
                 ((CAR ((DISTINCT
                         ((CAR ((SYNT-ROLES
                                 ((SUBJECT GIVEN)
                                  (SUBJECT
                                   ((PUNCTUATION
                                     ((CAPITALIZE
                                       YES)))))))))))))))))))))))))))
    (RELATERS ((FSET (TIME COND))))
    (ALT TIME-RELATER (:DEMO "Is there a time-relater?")
     (((RELATERS ((TIME NONE))))
      ((RELATERS ((TIME GIVEN))) (FRONT-ADVERBIAL-1 {^ RELATERS TIME})
       (RELATERS
        ((TIME ((CAT ADV) (SYNT-FUNCT CONJUNCT)
                (PUNCTUATION ((AFTER ","))))))))))
    (ALT COND-RELATER (:DEMO "Is there a cond-relater?")
     (((RELATERS ((COND NONE))))
      ((RELATERS ((COND GIVEN))) (FRONT-ADVERBIAL-2 {^ RELATERS COND})
       (RELATERS ((COND ((CAT ADV) (SYNT-FUNCT CONJUNCT))))))))
    (PATTERN
     (DOTS STOP-HEADER DOTS FRONT-ADVERBIAL-1 FRONT-ADVERBIAL-2 DOTS
      START DOTS STOP-KERNEL END-ADVERBIAL-1 END-ADVERBIAL-2
      END-ADVERBIAL-3 END-ADVERBIAL-4 END-ADVERBIAL-5))
    (CSET ((- STOP-HEADER START STOP-KERNEL)))
    (PATTERN (DOTS STOP-KERNEL DOTS (* {^ FINAL-ADVERBIAL})))
    (ALT ADVERB (:INDEX ADVERB)
     (((ADVERB NONE)) ((ADVERB GIVEN) (ADVERB ((CAT ADV))))))
    (ALT SCOPED-DETERMINATION (:INDEX SCOPE)
     (((SCOPE NONE))
      ((SCOPE GIVEN) (SCOPE ((CLAUSE-LEVEL ((SCOPED YES))))))))
    (ALT EMBEDDED-DETERMINATION 
     (((SYNT-FUNCT MAIN-CLAUSE) (EMBEDDED NO))
      ((CONTROL
        (NOT (EQUAL (GDP *INPUT* (ABSOLUTE-PATH '{^ SYNT-FUNCT} PATH))
                    'MAIN-CLAUSE)))
       (EMBEDDED YES))))
    (ALT AGENTLESS (:INDEX (PROCESS VOICE))
     (((PROCESS ((VOICE ACTIVE))))
      ((PROCESS ((VOICE PASSIVE) (AGENTLESS {^ ^ AGENTLESS})))
       (ALT AGENTLESS2 (:INDEX AGENTLESS)
        (((AGENTLESS YES) (SCOPED NO)
          (CSET ((- {^ SYNT-ROLES BY-OBJ})))
          (SYNT-ROLES ((BY-OBJ NONE))))
         ((AGENTLESS NO)
          (OBLIQUE
           ((1 GIVEN)
            (1
             ((REALIZATION {^ ^ ^ SYNT-ROLES BY-OBJ})
              (CSET ((- REALIZATION)))))))
          (SYNT-ROLES
           ((BY-OBJ
             ((NP {^ ^ ^ OBLIQUE 1}) (RELATIVE-EMBEDDED YES)
              (QUESTION-EMBEDDED YES) (SYNT-FUNCT BY-OBJ)))))
          (ALT PASSIVE-PREP
           (((PROCESS ((PASSIVE-PREP GIVEN)))
             (SYNT-ROLES
              ((BY-OBJ ((PREP {^ ^ ^ PROCESS PASSIVE-PREP}))))))
            ((SYNT-ROLES ((BY-OBJ ((PREP ((LEX "by"))))))))))))))))
    (ALT DISPLACED-CONSTITUENT (:INDEX MOOD)
     
     (((MOOD YES-NO)
       (PATTERN (STOP-HEADER DOTS FRONTED-AUX FRONTED-NOT START DOTS)))
      ((MOOD WH)
       (ALT
        (((SCOPE ((SYNT-FUNCT GIVEN))) (SCOPER {^ SCOPE}))
         ((SCOPE ((REALIZATION HEAD))) (SCOPER {^ SCOPE}))
         ((SCOPER {^ SCOPE REALIZATION}))))
       (SCOPER
        ((GAP YES) (CLAUSE-LEVEL ((SCOPED YES)))
         (QUESTION-PRONOUN {^ ^ SCOPE QUESTION-PRONOUN})
         (QUESTION-EMBEDDED {^ ^ SCOPE QUESTION-EMBEDDED})))
       (ALT QUESTION-EMBEDDED (:INDEX (SCOPE QUESTION-EMBEDDED))
        (((SCOPE ((QUESTION-EMBEDDED NO)))
          (QUESTION {^ SCOPER QUESTION-PRONOUN})
          (QUESTION
           ((CAT QUESTION-PRONOUN)
            (RESTRICTIVE {^ ^ SCOPE RESTRICTIVE})
            (ANIMATE {^ ^ SCOPE ANIMATE})
            (POSSESSIVE {^ ^ SCOPE POSSESSIVE})
            (SYNTAX {^ ^ SCOPER SYNTAX})
            (SEMANTICS ((INDEX {^ ^ ^ SCOPER SEMANTICS INDEX})))))
          (ALT
           (((QUESTION ((LEX GIVEN))) (CSET ((- QUESTION))))
            ((CSET ((+ QUESTION)))))))
         ((SCOPE ((QUESTION-EMBEDDED YES))) (CSET ((+ QUESTION)))
          (QUESTION
           ((CAT PP)
            (ALT
             (((PREP {^ ^ SCOPE QUESTION-PREP}) (PREP GIVEN))
              ((PREP {^ ^ SCOPE PREP}) (PREP GIVEN))
              ((PREP {^ ^ SCOPER PREP}) (PREP GIVEN))
              ((PREP ((LEX "of"))))))
            (NP {^ ^ SCOPER QUESTION-PRONOUN})
            (NP
             ((CAT QUESTION-PRONOUN) (RESTRICTIVE {^ ^ ^ RESTRICTIVE})
              (RESTRICTIVE {^ ^ ^ SCOPE RESTRICTIVE})
              (ANIMATE {^ ^ ^ SCOPE ANIMATE})
              (POSSESSIVE {^ ^ ^ SCOPE POSSESSIVE})
              (SYNTAX ((CASE OBJECTIVE)))
              (SEMANTICS {^ ^ ^ SCOPER NP SEMANTICS})))
            (ALT
             (((NP ((LEX GIVEN))) (CSET ((- NP PREP))))
              ((CSET ((+ NP) (- PREP)))))))))))
       (PATTERN
        (STOP-HEADER DOTS QUESTION FRONTED-ADVERB FRONTED-AUX
         FRONTED-NOT START DOTS)))
      ((MOOD RELATIVE)
       (ALT
        (((SCOPE ((SYNT-FUNCT GIVEN))) (SCOPER {^ SCOPE}))
         ((SCOPE ((REALIZATION HEAD))) (SCOPER {^ SCOPE}))
         ((SCOPER {^ SCOPE REALIZATION}))))
       (SCOPER
        ((GAP YES) (CLAUSE-LEVEL ((SCOPED YES)))
         (RELATIVE-MARKER {^ ^ SCOPE RELATIVE-MARKER})
         (RELATIVE-EMBEDDED {^ ^ SCOPE RELATIVE-EMBEDDED})))
       (PATTERN (STOP-HEADER RELATIVE-MARKER DOTS START DOTS))
       (ALT RELATIVE (:INDEX (SCOPER RELATIVE-EMBEDDED))
        (:DEMO "Is the relative clause simple or embedded in a PP?")
        
        (((MOOD SIMPLE-RELATIVE)
          (SCOPER
           ((GAP YES) (RELATIVE-EMBEDDED NO) (CAT SIMPLE-NP)
            (LEX {^ ^ ^ HEAD LEX})
            (SEMANTICS ((INDEX {^ ^ ^ ^ SEMANTICS INDEX})))))
          (RELATIVE-MARKER {^ SCOPER RELATIVE-MARKER})
          (RELATIVE-MARKER
           ((CAT RELATIVE-PRONOUN)
            (RESTRICTIVE {^ ^ SCOPE RESTRICTIVE})
            (ANIMATE {^ ^ SCOPE ANIMATE})
            (POSSESSIVE {^ ^ SCOPE POSSESSIVE})
            (RESTRICTIVE {^ ^ RESTRICTIVE})
            (SYNTAX {^ ^ SCOPER SYNTAX})
            (SEMANTICS {^ ^ SCOPER SEMANTICS})))
          (ALT
           (((RELATIVE-MARKER ((LEX GIVEN)))
             (CSET ((- RELATIVE-MARKER))))
            ((RELATIVE-MARKER
              ((RESTRICTIVE #(UNDER YES)) (ANIMATE NO) (LEX "that")))
             (CSET ((- RELATIVE-MARKER))))
            ((CSET ((+ RELATIVE-MARKER)))))))
         ((MOOD POSSESSIVE-RELATIVE)
          (ALT
           (((SCOPER ((CAT #(UNDER PARTITIVE))))
             (RELATIVE-MARKER
              ((CAT PARTITIVE) (PART {^ ^ SCOPER PART})
               (PART-OF {^ ^ SCOPER PART-OF})
               (PART-OF ((POSSESSOR ((CAT RELATIVE-PRONOUN)))))
               (ALL {^ ^ SCOPER ALL}) (PREP {^ ^ SCOPER PREP}))))
            ((SCOPER ((CAT NP))) (CSET ((+ SCOPER RELATIVE-MARKER)))
             (RELATIVE-MARKER
              ((CAT NP) (LEX {^ ^ SCOPER LEX}) (HEAD {^ ^ SCOPER HEAD})
               (POSSESSOR ((CAT RELATIVE-PRONOUN)))
               (CARDINAL {^ ^ SCOPER CARDINAL})
               (ORDINAL {^ ^ SCOPER ORDINAL})
               (REFERENCE {^ ^ SCOPER REFERENCE})
               (SEMANTICS {^ ^ SCOPER SEMANTICS})
               (SYNTAX {^ ^ SCOPER SYNTAX})
               (DESCRIBER {^ ^ SCOPER DESCRIBER})
               (CLASSIFIER {^ ^ SCOPER CLASSIFIER})
               (QUALIFIER {^ ^ SCOPER QUALIFIER})))))))
         ((MOOD EMBEDDED-RELATIVE) (SCOPER ((RELATIVE-EMBEDDED YES)))
          (SCOPER
           ((NP ((SEMANTICS ((INDEX {^ ^ ^ ^ ^ SEMANTICS INDEX})))))))
          (RELATIVE-MARKER
           ((CAT PP) (PATTERN (PREP NP)) (PREP {^ ^ SCOPER PREP})
            (NP {^ ^ SCOPER RELATIVE-MARKER})
            (NP
             ((CAT RELATIVE-PRONOUN) (SYNTAX ((CASE OBJECTIVE)))
              (RESTRICTIVE {^ ^ ^ SCOPE RESTRICTIVE})
              (ANIMATE {^ ^ ^ SCOPE ANIMATE})
              (POSSESSIVE {^ ^ ^ SCOPE POSSESSIVE})
              (SEMANTICS {^ ^ ^ SCOPER NP SEMANTICS})))))
          (ALT
           (((RELATIVE-MARKER ((NP ((LEX GIVEN)))))
             (CSET ((- RELATIVE-MARKER))))
            ((CSET ((+ RELATIVE-MARKER))))))))))
      ((MOOD DECLARATIVE)) ((MOOD BOUND)) ((MOOD NON-FINITE))))
    (PROCESS ((DATIVE-MOVE {^ ^ DATIVE-MOVE})))
    (ALT DATIVE-MOVE-DEFAULT (:BK-CLASS DATIVE-MOVE)
     (((DATIVE-MOVE YES)
       (OBLIQUE ((3 GIVEN) (3 ((CAT ((ALT (COMMON PROPER)))))))))
      ((PROCESS-TYPE LEXICAL) (DATIVE-MOVE YES)) ((DATIVE-MOVE NO))))
    (PROCESS ((SUBCAT {^ ^ OBLIQUE})))
    (ALT SUBJECT-MOOD
     (:DEMO
      "Is a subject required or does it need a special treatment?")
     (((MOOD ((ALT (DECLARATIVE YES-NO BOUND RELATIVE))))
       (SYNT-ROLES ((SUBJECT GIVEN))))
      ((MOOD WH)
       (ALT SCOPED-SUBJECT
        (((SYNT-ROLES ((SUBJECT GIVEN))))
         ((SCOPE {^ SYNT-ROLES SUBJECT})))))
      ((MOOD ((ALT (PAST-PARTICIPLE VERBLESS))))
       (ALT CONTROLLED-SUBJECT
        (((SYNT-ROLES ((SUBJECT GIVEN))) (CONTROLLED NONE))
         ((CONTROLLED GIVEN) (CONTROLLED ((GAP YES)))
          (CONTROLLED {^ SYNT-ROLES SUBJECT})))))
      ((MOOD PRESENT-PARTICIPLE)
       (ALT PRESENT-PARTICIPLE-SUBJECT
        (((SYNT-ROLES ((SUBJECT GIVEN))) (CONTROLLED NONE)
          (SYNT-FUNCT #(UNDER SYNT-ROLE))
          (SYNT-ROLES
           ((SUBJECT
             ((CAT NP) (GAP NONE)
              (SYNTAX ((CASE ((ALT (POSSESSIVE OBJECTIVE)))))))))))
         ((SYNT-ROLES ((SUBJECT GIVEN))) (CONTROLLED NONE))
         ((CONTROLLED GIVEN) (CONTROLLED ((GAP YES)))
          (CONTROLLED {^ SYNT-ROLES SUBJECT})))))
      ((MOOD TO-INFINITIVE)
       (ALT TO-INFINITIVE-CONTROLLED-SUBJECT
        (((SYNT-ROLES ((SUBJECT GIVEN)))
          (SYNT-ROLES ((SUBJECT ((GAP YES)))))
          (CONTROLLED {^ SYNT-ROLES SUBJECT}))
         ((SYNT-ROLES ((SUBJECT NONE)))))))
      ((MOOD BARE-INFINITIVE)
       (ALT BARE-INFINITIVE-CONTROLLED-SUBJECT
        (((SYNT-ROLES ((SUBJECT GIVEN)))
          (SYNT-ROLES ((SUBJECT ((GAP YES)))))
          (CONTROLLED {^ SYNT-ROLES SUBJECT}))
         ((SYNT-ROLES ((SUBJECT NONE)))))))
      ((MOOD FOR-TO-INFINITIVE)
       (SYNT-ROLES
        ((SUBJECT GIVEN) (SUBJECT ((GAP NONE) (CASE OBJECTIVE))))))
      ((MOOD IMPERATIVE)
       (SYNT-ROLES
        ((ALT IMPERATIVE-SUBJECT
          (((SUBJECT NONE)) ((SUBJECT ((GAP YES)))))))))))
    (ALT SUBJECT-SUBCAT
     (((SYNT-ROLES ((SUBJECT NONE))))
      ((ALT SUBJECT-SUBCAT2 (:INDEX (SYNT-ROLES SUBJECT CAT))
        
        (((SYNT-ROLES ((SUBJECT NONE))))
         ((SYNT-ROLES ((SUBJECT ((CAT NP))))))
         ((SYNT-ROLES ((SUBJECT ((CAT #(UNDER CLAUSE))))))
          (ALT SUBJECT-CLAUSE (:INDEX (PROCESS SUBJECT-CLAUSE))
           (:DEMO "For clausal subjects, what type of clause ~
                     must be used?")
           (((PROCESS ((SUBJECT-CLAUSE INFINITIVE)))
             (SYNT-ROLES
              ((SUBJECT ((MOOD {^ ^ ^ PROCESS SUBJECT-CLAUSE}))))))
            ((PROCESS ((SUBJECT-CLAUSE PRESENT-PARTICIPLE)))
             (SYNT-ROLES
              ((SUBJECT ((MOOD {^ ^ ^ PROCESS SUBJECT-CLAUSE}))))))
            ((PROCESS ((SUBJECT-CLAUSE THAT)))
             (SYNT-ROLES ((SUBJECT ((MOOD BOUND-NOMINAL)))))))))
         ((SYNT-ROLES ((SUBJECT ((CAT #(UNDER LIST)))))))))
       (OPT ((SYNT-ROLES ((SUBJECT ((SYNT-FUNCT SUBJECT))))))))))
    (ALT OBJECT-SUBCAT
     (((SYNT-ROLES ((OBJECT NONE))))
      ((ALT OBJECT-SUBCAT1 (:INDEX (SYNT-ROLES OBJECT CAT))
        
        (((SYNT-ROLES ((OBJECT NONE))))
         ((SYNT-ROLES ((OBJECT ((CAT NP))))))
         ((SYNT-ROLES ((OBJECT ((CAT PP))))))
         ((SYNT-ROLES ((OBJECT ((CAT #(UNDER CLAUSE))))))
          (ALT OBJECT-CLAUSE (:INDEX (PROCESS OBJECT-CLAUSE))
           (:DEMO "For clausal objects, what type of clause ~
                    must be used?")
           (((PROCESS ((OBJECT-CLAUSE INFINITIVE)))
             (SYNT-ROLES ((OBJECT ((MOOD INFINITIVE))))))
            ((PROCESS ((OBJECT-CLAUSE #(UNDER PRESENT-PARTICIPLE))))
             (SYNT-ROLES ((OBJECT ((MOOD PRESENT-PARTICIPLE))))))
            ((PROCESS ((OBJECT-CLAUSE THAT)))
             (SYNT-ROLES ((OBJECT ((MOOD BOUND-NOMINAL))))))
            ((PROCESS ((OBJECT-CLAUSE WH)))
             (SYNT-ROLES ((OBJECT ((MOOD WH)))))))))
         ((SYNT-ROLES ((OBJECT ((CAT #(UNDER LIST)))))))))
       (OPT ((SYNT-ROLES ((OBJECT ((SYNT-FUNCT OBJECT))))))))))
    (SYNT-ROLES
     ((SUBJ-COMP
       ((ALT SUBJ-COMP-CAT1 (:INDEX CAT)
         
         (NONE ((CAT AP)) ((CAT #(UNDER NP))) ((CAT #(UNDER PP)))
          ((CAT #(UNDER LIST)))
          ((CAT #(UNDER VERB))
           (ENDING
            ((ALT
              (#(UNDER PAST-PARTICIPLE)
               #(UNDER PRESENT-PARTICIPLE))))))
          ((CAT #(UNDER ADDRESS))) ((CAT #(UNDER DATE)))
          ((CAT #(UNDER PHRASE))) ((CAT #(UNDER ADV)))))
        (OPT ((SYNT-FUNCT SUBJ-COMP)))))))
    (SYNT-ROLES
     ((OBJ-COMP
       ((ALT OBJ-COMP-CAT1 (:INDEX CAT)
         
         (NONE ((CAT AP)) ((CAT #(UNDER NP))) ((CAT #(UNDER PP)))
          ((CAT #(UNDER LIST)))
          ((CAT #(UNDER VERB))
           (ENDING
            ((ALT
              (#(UNDER PAST-PARTICIPLE)
               #(UNDER PRESENT-PARTICIPLE))))))
          ((CAT #(UNDER ADDRESS))) ((CAT #(UNDER DATE)))
          ((CAT #(UNDER PHRASE))) ((CAT #(UNDER ADV)))))
        (OPT ((SYNT-FUNCT OBJ-COMP)))))))
    (ALT BY-OBJ-CAT
     (((SYNT-ROLES ((BY-OBJ NONE))))
      ((SYNT-ROLES
        ((ALT BY-OBJ-CAT1 (:INDEX (BY-OBJ CAT))
          (((BY-OBJ NONE))
           ((BY-OBJ GIVEN)
            (BY-OBJ
             ((CAT PP) (SYNT-FUNCT BY-OBJ)
              (NP ((CAT NP) (SYNTAX ((CASE OBJECTIVE)))))))))))))))
    (SYNT-ROLES
     ((ALT DATIVE-CAT
       (((DATIVE NONE))
        ((DATIVE GIVEN)
         (DATIVE
          ((CAT PP) ({^ ^ PROCESS DATIVE-PREP} GIVEN)
           (PREP ((LEX {^ ^ ^ ^ PROCESS DATIVE-PREP})))
           (NP ((CAT NP) (SYNTAX ((CASE OBJECTIVE))))))))
        ((DATIVE
          ((CAT PP) (PREP ((LEX "to"))) (SYNT-FUNCT DATIVE)
           (NP ((CAT NP) (SYNTAX ((CASE OBJECTIVE))))))))))))
    (ALT FOCUS
     (((FOCUS NONE))
      ((FOCUS GIVEN)
       (ALT FOCUS-GIVEN
        (((FOCUS ((SYNT-FUNCT GIVEN))) (FOCUS {^ SYNT-ROLES SUBJECT}))
         ((FOCUS ((REALIZATION HEAD))) (FOCUS {^ SYNT-ROLES SUBJECT}))
         ((FOCUS
           ((SYNT-FUNCT NONE)
            (REALIZATION {^ ^ SYNT-ROLES SUBJECT})))))))))
    (VERB
     ((CAT VERB-GROUP) (MODALITY {^ ^ MODALITY}) (ADVERB {^ ^ ADVERB})
      (EPISTEMIC-MODALITY {^ ^ EPISTEMIC-MODALITY})
      (DEONTIC-MODALITY {^ ^ DEONTIC-MODALITY}) (TENSE {^ ^ TENSE})
      (POLARITY {^ ^ POLARITY}) (INSISTENCE {^ ^ INSISTENCE})
      (PERSON {^ ^ SYNT-ROLES SUBJECT PERSON})
      (NUMBER {^ ^ SYNT-ROLES SUBJECT NUMBER})))
    (CSET ((- PARTICLE)))
    (ALT PARTICLE (:DEMO "Does the verb have a particle?")
     
     (((VERB ((PARTICLE NONE))))
      ((VERB ((PARTICLE GIVEN)))
       (PARTICLE ((CAT ADV) (LEX {^ ^ VERB PARTICLE}))))))
    (PATTERN
     (DOTS START {^ SYNT-ROLES SUBJECT} DOTS PROCESS DOTS
      {^ SYNT-ROLES IOBJECT} DOTS {^ SYNT-ROLES OBJECT} DOTS PARTICLE
      DOTS {^ SYNT-ROLES SUBJ-COMP} {^ SYNT-ROLES OBJ-COMP} DOTS
      {^ SYNT-ROLES BY-OBJ} {^ SYNT-ROLES DATIVE} STOP-KERNEL DOTS))
    (ALT SYNT-ROLE-CASE
     (((SYNT-ROLES NONE))
      ((SYNT-ROLES GIVEN)
       (SYNT-ROLES
        ((ALT 
          (((SUBJECT ((SYNTAX ((CASE SUBJECTIVE))))))
           ((SUBJECT ((SYNTAX ((CASE GIVEN))))))))
         (OPT ((OBJECT ((SYNTAX ((CASE OBJECTIVE)))))))
         (OPT ((IOBJECT ((SYNTAX ((CASE OBJECTIVE)))))))))))))
   ((CAT SIMPLE-VERB-GROUP) (GENERIC-CAT VERB-GROUP) (COMPLEX NONE)
    (INTERROGATIVE ((ALT (NONE #(UNDER YES-NO) #(UNDER WH)))))
    (INSISTENCE ((ALT (NO #(UNDER YES)))))
    (ALT VERB-LEXICALIZATION (:DEMO "Lexicalization of verb")
     (((CONCEPT GIVEN)
       (LEXICAL-VERB
        ((CONCEPT {^ ^ CONCEPT}) (SUBCAT {^ ^ SUBCAT}) (LEX {^ ^ LEX})
         (CAT LEX-VERB))))
      ((LEX GIVEN))))
    (ALT VERB-POLARITY (:INDEX POLARITY)
     (((POLARITY POSITIVE) (NOTF NONE))
      ((POLARITY #(UNDER NEGATIVE)) (NOTF ((LEX "not") (CAT ADV))))))
    (TENSED-FEATURE
     ((PERSON {^ ^ PERSON}) (NUMBER {^ ^ NUMBER})
      (ENDING {^ ^ ENDING})))
    (EVENT ((CAT VERB) (LEX {^ ^ LEX})))
    (ALT ONLY-ONE-MODAL
     (((EPISTEMIC-MODALITY NONE) (DEONTIC-MODALITY NONE)
       (MODALITY NONE))
      ((EPISTEMIC-MODALITY GIVEN) (DEONTIC-MODALITY NONE)
       (MODALITY EPISTEMIC))
      ((DEONTIC-MODALITY GIVEN) (EPISTEMIC-MODALITY NONE)
       (MODALITY DEONTIC))))
    (ALT TENSE-SELECTION (:INDEX TENSE) (:DEMO "what is the tense?")
     (((TENSE PRESENT)
       (TPATTERN
        ((:ST :EQUALS :RT0) (:ST :NONE :RT1) (:ET :NONE :RT1)
         (:RT0 :NONE :RT1)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (TIME-FRAME PRESENT)
       (ALT (((SIMPLE YES) (MODALITY NONE)) ((SIMPLE NO))))
       (VERB-ASPECT ROOT) (TENSED-FEATURE ((TENSE PRESENT))))
      ((TENSE PAST)
       (TPATTERN
        ((:RT0 :PRECEDES :ST) (:ST :NONE :RT1) (:ET :NONE :RT1)
         (:RT0 :NONE :RT1)))
       (ALT (((SIMPLE YES) (MODALITY NONE)) ((SIMPLE NO))))
       (TIME-FRAME PAST)
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (TENSED-FEATURE ((TENSE PAST))))
      ((TENSE FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT0) (:ST :NONE :RT1) (:ET :NONE :RT1)
         (:RT0 :NONE :RT1)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (SIMPLE NO) (TIME-FRAME FUTURE) (VERB-ASPECT ROOT))
      ((TENSE PAST-PERFECT) (TIME-FRAME PAST) (SIMPLE NO)
       (TPATTERN
        ((:RT1 :PRECEDES :ST) (:RT0 :PRECEDES :RT1) (:ST :NONE :RT2)
         (:RT1 :NONE :RT2) (:RT0 :NONE :RT2) (:ET :NONE :RT2)))
       (FIRST-VERB {^ HAVE-1}) (TENSED-FEATURE ((TENSE PAST)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT PAST-PARTICIPLE))
      ((TENSE PRESENT-PERFECT) (TIME-FRAME PRESENT) (SIMPLE NO)
       (TPATTERN
        ((:RT0 :PRECEDES :RT1) (:RT1 :EQUALS :ST) (:ST :NONE :RT2)
         (:RT1 :NONE :RT2) (:ET :NONE :RT2) (:RT0 :NONE :RT2)))
       (FIRST-VERB {^ HAVE-1}) (TENSED-FEATURE ((TENSE PRESENT)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT PAST-PARTICIPLE))
      ((TENSE FUTURE-PERFECT) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT0) (:RT0 :PRECEDES :RT1) (:ST :NONE :RT2)
         (:RT1 :NONE :RT2) (:ET :NONE :RT2) (:RT0 :NONE :RT2)))
       (AUX ((LEX "will") (CAT MODAL))) (TENSED-FEATURE {^ AUX})
       (FIRST-VERB {^ AUX}) (HAVE-1 ((ENDING ROOT)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT PAST-PARTICIPLE))
      ((TENSE PAST-PROGRESSIVE) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT0 :PRECEDES :ST) (:RT0 :INCLUDES :ET) (:ST :NONE :RT1)
         (:ET :NONE :RT1) (:RT0 :NONE :RT1)))
       (ASPECT ((ALT ASPECT-7 (EVENT PROCESS)))) (BE-1 ((TENSE PAST)))
       (BE-1 {^ TENSED-FEATURE}) (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE PRESENT-PROGRESSIVE) (SIMPLE NO) (TIME-FRAME PRESENT)
       (TPATTERN
        ((:RT0 :PRECEDES :ST) (:RT0 :INCLUDES :ET) (:ST :NONE :RT1)
         (:ET :NONE :RT1) (:RT0 :NONE :RT1)))
       (ASPECT ((ALT ASPECT-8 (EVENT PROCESS))))
       (BE-1 ((TENSE PRESENT))) (BE-1 {^ TENSED-FEATURE})
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE FUTURE-PROGRESSIVE) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT0) (:RT0 :INCLUDES :ET) (:ST :NONE :RT1)
         (:ET :NONE :RT1) (:RT0 :NONE :RT1)))
       (ASPECT ((ALT ASPECT-9 (EVENT PROCESS))))
       (AUX ((LEX "will") (CAT MODAL))) (BE-1 ((ENDING ROOT)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-10) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT1 :PRECEDES :ST) (:RT1 :PRECEDES :RT0) (:RT1 :NONE :RT2)
         (:ST :NONE :RT2) (:ET :NONE :RT2)))
       (SIMPLE NO)
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT ROOT) (BEG ((TENSE PAST)))
       (BEG {^ TENSED-FEATURE}))
      ((TENSE TENSE-11) (TIME-FRAME PRESENT)
       (TPATTERN
        ((:ST :EQUALS :RT1) (:RT1 :PRECEDES :RT0) (:ST :NONE :RT2)
         (:ET :NONE :RT2) (:RT1 :NONE :RT2) (:RT0 :NONE :RT2)))
       (SIMPLE NO)
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT ROOT) (BEG ((TENSE PRESENT)))
       (BEG {^ TENSED-FEATURE}))
      ((TENSE TENSE-12) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT1) (:RT1 :PRECEDES :RT0) (:ST :NONE :RT2)
         (:ET :NONE :RT2) (:RT1 :NONE :RT2) (:RT0 :NONE :RT2)))
       (SIMPLE NO)
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT ROOT) (BEG ((ENDING ROOT)))
       (AUX ((LEX "will") (CAT MODAL))))
      ((TENSE TENSE-13) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT1 :PRECEDES :ST) (:RT1 :PRECEDES :RT0)
         (:RT0 :PRECEDES :RT2) (:ST :NONE :RT3) (:RT0 :NONE :RT3)
         (:RT1 :NONE :RT3) (:RT2 :NONE :RT3) (:ET :NONE :RT3)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (BEG ((TENSE PAST))) (BEG {^ TENSED-FEATURE})
       (HAVE-2 ((ENDING ROOT))) (VERB-ASPECT PAST-PARTICIPLE))
      ((TENSE TENSE-14) (SIMPLE NO) (TIME-FRAME PRESENT)
       (TPATTERN
        ((:ST :EQUALS :RT1) (:RT1 :PRECEDES :RT0) (:RT0 :PRECEDES :RT2)
         (:ST :NONE :RT3) (:RT0 :NONE :RT3) (:RT1 :NONE :RT3)
         (:RT2 :NONE :RT3)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (BEG ((TENSE PRESENT))) (BEG {^ TENSED-FEATURE})
       (HAVE-2 ((ENDING ROOT))) (VERB-ASPECT PAST-PARTICIPLE))
      ((TENSE TENSE-15) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT1) (:RT1 :PRECEDES :RT0)
         (:RT0 :PRECEDES :RT2) (:ST :NONE :RT3) (:RT0 :NONE :RT3)
         (:RT1 :NONE :RT3) (:RT2 :NONE :RT3)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (AUX ((LEX "will") (CAT MODAL))) (BEG ((ENDING ROOT)))
       (HAVE-2 ((ENDING ROOT))) (VERB-ASPECT PAST-PARTICIPLE))
      ((TENSE TENSE-16) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT1 :PRECEDES :ST) (:RT0 :PRECEDES :RT1) (:RT0 :DURING :ET)
         (:ST :NONE :RT2) (:RT0 :NONE :RT2) (:RT1 :NONE :RT2)))
       (ASPECT ((ALT (PROCESS EVENT)))) (HAVE-1 ((TENSE PAST)))
       (HAVE-1 {^ TENSED-FEATURE}) (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-17) (TIME-FRAME PRESENT) (SIMPLE NO)
       (TPATTERN
        ((:RT1 :EQUALS :ST) (:RT0 :PRECEDES :RT1) (:RT0 :DURING :ET)
         (:ST :NONE :RT2) (:RT0 :NONE :RT2) (:RT1 :NONE :RT2)))
       (ASPECT ((ALT (PROCESS EVENT)))) (HAVE-1 ((TENSE PRESENT)))
       (HAVE-1 {^ TENSED-FEATURE}) (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-18) (TIME-FRAME FUTURE) (SIMPLE NO)
       (TPATTERN
        ((:RT1 :PRECEDES :ST) (:RT0 :PRECEDES :RT1) (:RT0 :DURING :ET)
         (:ST :NONE :RT2) (:RT0 :NONE :RT2) (:RT1 :NONE :RT2)))
       (ASPECT ((ALT (PROCESS EVENT))))
       (AUX ((LEX "will") (CAT MODAL))) (HAVE-1 ((ENDING ROOT)))
       (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-19) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT1 :PRECEDES :ST) (:RT1 :PRECEDES :RT0) (:RT0 :DURING :ET)
         (:ST :NONE :RT2) (:RT0 :NONE :RT2) (:RT1 :NONE :RT2)
         (:ET :NONE :RT2)))
       (ASPECT ((ALT ASPECT-19 (PROCESS EVENT)))) (BEG ((TENSE PAST)))
       (BEG {^ TENSED-FEATURE}) (BE-1 ((ENDING ROOT)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-20) (TIME-FRAME PRESENT) (SIMPLE NO)
       (TPATTERN
        ((:RT1 :EQUALS :ST) (:RT1 :PRECEDES :RT0) (:RT0 :DURING :ET)
         (:ST :NONE :RT2) (:RT0 :NONE :RT2) (:RT1 :NONE :RT2)
         (:ET :NONE :RT2)))
       (ASPECT ((ALT ASPECT-20 (PROCESS EVENT))))
       (BEG ((TENSE PRESENT))) (BEG {^ TENSED-FEATURE})
       (BE-1 ((ENDING ROOT))) (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-21) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT1) (:RT1 :PRECEDES :RT0) (:RT0 :DURING :ET)
         (:ST :NONE :RT2) (:RT0 :NONE :RT2) (:RT1 :NONE :RT2)
         (:ET :NONE :RT2)))
       (ASPECT ((ALT ASPECT-21 (PROCESS EVENT))))
       (AUX ((LEX "will") (CAT MODAL))) (BEG ((ENDING ROOT)))
       (BE-1 ((ENDING ROOT))) (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-22) (SIMPLE NO) (TIME-FRAME PAST)
       (HAVE-1 ((TENSE PAST))) (HAVE-1 {^ TENSED-FEATURE})
       (BEG ((ENDING PAST-PARTICIPLE))) (VERB-ASPECT ROOT))
      ((TENSE TENSE-23) (SIMPLE NO) (TIME-FRAME PRESENT)
       (HAVE-1 ((TENSE PRESENT))) (HAVE-1 {^ TENSED-FEATURE})
       (BEG ((ENDING PAST-PARTICIPLE))) (VERB-ASPECT ROOT))
      ((TENSE TENSE-24) (SIMPLE NO) (TIME-FRAME FUTURE)
       (AUX ((LEX "will") (CAT MODAL))) (HAVE-1 ((ENDING ROOT)))
       (BEG ((ENDING PAST-PARTICIPLE))) (VERB-ASPECT ROOT))
      ((TENSE TENSE-25) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT2 :PRECEDES :ST) (:RT1 :PRECEDES :RT2)
         (:RT1 :PRECEDES :RT0) (:RT0 :PRECEDES :RT3)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT PAST-PARTICIPLE) (HAVE-1 ((TENSE PAST)))
       (HAVE-1 {^ TENSED-FEATURE}) (BEG ((ENDING PAST-PARTICIPLE)))
       (HAVE-2 ((ENDING ROOT))))
      ((TENSE TENSE-26) (SIMPLE NO) (TIME-FRAME PRESENT)
       (TPATTERN
        ((:RT2 :EQUALS :ST) (:RT1 :PRECEDES :RT2) (:RT1 :PRECEDES :RT0)
         (:RT0 :PRECEDES :RT3)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT PAST-PARTICIPLE) (HAVE-1 ((TENSE PRESENT)))
       (HAVE-1 {^ TENSED-FEATURE}) (BEG ((ENDING PAST-PARTICIPLE)))
       (HAVE-2 ((ENDING ROOT))))
      ((TENSE TENSE-27) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT2) (:RT1 :PRECEDES :RT2)
         (:RT1 :PRECEDES :RT0) (:RT0 :PRECEDES :RT3)))
       (ALT ASPECT-CHOICE
        (((ASPECT EVENT) (TPATTERN ((:RT0 :EQUALS :ET))))
         ((ASPECT GIVEN) (ASPECT ((ALT (STATIVE PROCESS))))
          (TPATTERN ((:RT0 :DURING :ET))))))
       (VERB-ASPECT PAST-PARTICIPLE) (AUX ((LEX "will") (CAT MODAL)))
       (HAVE-1 ((ENDING ROOT))) (BEG ((ENDING PAST-PARTICIPLE)))
       (HAVE-2 ((ENDING ROOT))))
      ((TENSE TENSE-28) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT1 :PRECEDES :ST) (:RT1 :PRECEDES :RT0)
         (:RT0 :PRECEDES :RT2) (:RT0 :DURING :ET)))
       (ASPECT ((ALT ASPECT-28 (EVENT PROCESS))))
       (TENSED-FEATURE {^ BEG}) (TENSED-FEATURE ((TENSE PAST)))
       (HAVE-2 ((ENDING ROOT))) (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-29) (SIMPLE NO) (TIME-FRAME PRESENT)
       (TPATTERN
        ((:RT1 :EQUALS :ST) (:RT1 :PRECEDES :RT0) (:RT0 :PRECEDES :RT2)
         (:RT0 :DURING :ET)))
       (ASPECT ((ALT ASPECT-29 (EVENT PROCESS))))
       (BEG ((TENSE PRESENT))) (BEG {^ TENSED-FEATURE})
       (HAVE-2 ((ENDING ROOT))) (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-30) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT1) (:RT1 :PRECEDES :RT0)
         (:RT0 :PRECEDES :RT2) (:RT0 :DURING :ET)))
       (ASPECT ((ALT ASPECT-30 (EVENT PROCESS))))
       (AUX ((LEX "will") (CAT MODAL))) (BEG ((ENDING ROOT)))
       (HAVE-2 ((ENDING ROOT))) (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-31) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT2 :PRECEDES :ST) (:RT1 :PRECEDES :RT2)
         (:RT1 :PRECEDES :RT0) (:RT0 :DURING :ET) (:ST :NONE :RT3)
         (:RT0 :NONE :RT3) (:RT1 :NONE :RT3) (:RT2 :NONE :RT3)
         (:ET :NONE :RT3)))
       (ASPECT ((ALT (PROCESS EVENT)))) (HAVE-1 ((TENSE PAST)))
       (HAVE-1 {^ TENSED-FEATURE}) (BEG ((ENDING PAST-PARTICIPLE)))
       (BE-1 ((ENDING ROOT))) (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-32) (SIMPLE NO) (TIME-FRAME PRESENT)
       (TPATTERN
        ((:RT2 :EQUALS :ST) (:RT1 :PRECEDES :RT2) (:RT1 :PRECEDES :RT0)
         (:RT0 :DURING :ET) (:ST :NONE :RT3) (:RT0 :NONE :RT3)
         (:RT1 :NONE :RT3) (:RT2 :NONE :RT3) (:ET :NONE :RT3)))
       (ASPECT ((ALT (PROCESS EVENT)))) (HAVE-1 ((TENSE PRESENT)))
       (HAVE-1 {^ TENSED-FEATURE}) (BEG ((ENDING PAST-PARTICIPLE)))
       (BE-1 ((ENDING ROOT))) (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-33) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT1) (:RT1 :PRECEDES :RT2)
         (:RT1 :PRECEDES :RT0) (:RT0 :DURING :ET) (:ST :NONE :RT3)
         (:RT0 :NONE :RT3) (:RT1 :NONE :RT3) (:RT2 :NONE :RT3)
         (:ET :NONE :RT3)))
       (ASPECT ((ALT (PROCESS EVENT))))
       (AUX ((LEX "will") (CAT MODAL))) (HAVE-1 ((ENDING ROOT)))
       (BEG ((ENDING PAST-PARTICIPLE))) (BE-1 ((ENDING ROOT)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-34) (SIMPLE NO) (TIME-FRAME PAST)
       (TPATTERN
        ((:RT2 :PRECEDES :ST) (:RT1 :PRECEDES :RT2)
         (:RT1 :PRECEDES :RT0) (:RT0 :PRECEDES :RT3)
         (:RT0 :DURING :ET)))
       (ASPECT ((ALT (PROCESS EVENT)))) (HAVE-1 ((TENSE PAST)))
       (HAVE-1 {^ TENSED-FEATURE}) (HAVE-2 ((ENDING ROOT)))
       (BEG ((ENDING PAST-PARTICIPLE)))
       (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-35) (SIMPLE NO) (TIME-FRAME PRESENT)
       (TPATTERN
        ((:ST :EQUALS :RT2) (:RT1 :PRECEDES :RT2) (:RT1 :PRECEDES :RT0)
         (:RT0 :PRECEDES :RT3) (:RT0 :DURING :ET)))
       (ASPECT ((ALT (PROCESS EVENT)))) (HAVE-1 ((TENSE PRESENT)))
       (HAVE-1 {^ TENSED-FEATURE}) (HAVE-2 ((ENDING ROOT)))
       (BEG ((ENDING PAST-PARTICIPLE)))
       (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))
      ((TENSE TENSE-36) (SIMPLE NO) (TIME-FRAME FUTURE)
       (TPATTERN
        ((:ST :PRECEDES :RT1) (:RT1 :PRECEDES :RT2)
         (:RT1 :PRECEDES :RT0) (:RT0 :PRECEDES :RT3)
         (:RT0 :DURING :ET)))
       (ASPECT ((ALT (PROCESS EVENT))))
       (AUX ((LEX "will") (CAT MODAL))) (HAVE-1 ((ENDING ROOT)))
       (HAVE-2 ((ENDING ROOT))) (BEG ((ENDING PAST-PARTICIPLE)))
       (BE-1 ((ENDING PAST-PARTICIPLE)))
       (VERB-ASPECT PRESENT-PARTICIPLE))))
    (ALT MODALITY (:DEMO "what modality is used w/ this verb?")
     (((MODALITY NONE) %TRACE-OFF%
       (CONTROL (CONTROL-DEMO "No modality in this clause."))
       %TRACE-ON% (TENSED-FEATURE {^ FIRST-VERB})
       (ALT TIME-FRAME (:INDEX TIME-FRAME)
        (((TIME-FRAME PRESENT)) ((TIME-FRAME PAST))
         ((TIME-FRAME FUTURE) (AUX ((LEX "will") (CAT MODAL)))))))
      ((EPISTEMIC-MODALITY FACT) (TENSED-FEATURE {^ FIRST-VERB})
       (ALT (:INDEX TIME-FRAME)
        (((TIME-FRAME PRESENT)) ((TIME-FRAME PAST))
         ((TIME-FRAME FUTURE) (AUX ((LEX "will") (CAT MODAL)))))))
      ((EPISTEMIC-MODALITY INFERENCE) (FIRST-VERB ((ENDING ROOT)))
       (ALT (:INDEX TIME-FRAME)
        (((TIME-FRAME PRESENT) (AUX ((LEX "must") (CAT MODAL))))
         ((TIME-FRAME FUTURE))
         ((TIME-FRAME PAST) (AUX ((LEX "must've") (CAT MODAL)))))))
      ((EPISTEMIC-MODALITY POSSIBLE) (FIRST-VERB ((ENDING ROOT)))
       (ALT (:INDEX TIME-FRAME)
        (((TIME-FRAME PRESENT) (AUX ((LEX "can") (CAT MODAL))))
         ((TIME-FRAME FUTURE) (AUX ((LEX "can") (CAT MODAL))))
         ((TIME-FRAME PAST) (AUX ((LEX "could have")))))))
      ((EPISTEMIC-MODALITY GIVEN) (FIRST-VERB ((ENDING ROOT)))
       (AUX ((CAT MODAL) (LEX {^ ^ EPISTEMIC-MODALITY}))))
      ((DEONTIC-MODALITY DUTY) (FIRST-VERB ((ENDING ROOT)))
       (ALT (:INDEX TIME-FRAME)
        (((TIME-FRAME PRESENT) (AUX ((LEX "must") (CAT MODAL))))
         ((TIME-FRAME FUTURE) (AUX ((LEX "must") (CAT MODAL))))
         ((TIME-FRAME PAST) (AUX ((LEX "must've") (CAT MODAL)))))))
      ((DEONTIC-MODALITY GIVEN) (FIRST-VERB ((ENDING ROOT)))
       (AUX ((CAT MODAL) (LEX {^ ^ DEONTIC-MODALITY}))))
      ((MODALITY GIVEN) (FIRST-VERB ((ENDING ROOT)))
       (AUX ((CAT MODAL) (LEX {^ ^ MODALITY}))))))
    (ALT VOICE-VERB-GROUP (:INDEX VOICE) 
     (((EVENT ((LEX "be")))
       (ALT SIMPLE-BE (:INDEX SIMPLE)
        (((SIMPLE YES) (EVENT {^ TENSED-FEATURE}))
         ((SIMPLE NO) (EVENT ((ENDING {^ ^ VERB-ASPECT})))))))
      ((ALT (((VOICE ACTIVE)) ((COPULA #(UNDER YES)))))
       (ALT SIMPLE-DO (:INDEX SIMPLE)
        (((SIMPLE YES)
          (ALT SIMPLE-POLARITY (:INDEX POLARITY)
           (((POLARITY NEGATIVE) (AUX ((LEX "do") (CAT VERB)))
             (AUX {^ TENSED-FEATURE}) (EVENT ((ENDING ROOT))))
            ((POLARITY POSITIVE)
             (ALT SIMPLE-INTERROGATIVE (:INDEX INTERROGATIVE)
              (((INTERROGATIVE WH)
                ({^ SCOPE}
                 ((SYNT-FUNCT #(UNDER SUBJECT))
                  (CLAUSE-LEVEL ((EMBEDDED NO)))))
                (AUX NONE) (EVENT {^ TENSED-FEATURE}))
               ((INTERROGATIVE INTERROGATIVE)
                (AUX ((LEX "do") (CAT VERB))) (AUX {^ TENSED-FEATURE})
                (EVENT ((ENDING ROOT))))
               ((ALT SIMPLE-INSISTENCE (:INDEX INSISTENCE)
                 (((INSISTENCE NO) (AUX NONE)
                   (EVENT {^ TENSED-FEATURE}))
                  ((INSISTENCE YES) (AUX ((LEX "do") (CAT VERB)))
                   (AUX {^ TENSED-FEATURE})
                   (EVENT ((ENDING ROOT)))))))))))))
         ((SIMPLE NO) (EVENT ((ENDING {^ ^ VERB-ASPECT})))))))
      ((VOICE PASSIVE) (COPULA NO)
       (ALT PASSIVE-SIMPLE (:INDEX SIMPLE)
        (((SIMPLE YES) (EVENT ((ENDING PAST-PARTICIPLE)))
          (BE-2 {^ TENSED-FEATURE}))
         ((SIMPLE NO) (EVENT ((ENDING PAST-PARTICIPLE)))
          (BE-2 ((ENDING {^ ^ VERB-ASPECT})))))))))
    (ALT NOTF-ADVERB-PLACEMENT (:INDEX POLARITY)
     (((POLARITY POSITIVE) (ADVERB NONE))
      ((ALT AUX-NOTF (:INDEX AUX)
        (((AUX GIVEN) (PATTERN (DOTS AUX NOTF ADVERB DOTS)))
         ((AUX NONE)
          (ALT HAVE-1-NOTF (:INDEX HAVE-1)
           (((HAVE-1 GIVEN) (PATTERN (DOTS HAVE-1 NOTF ADVERB DOTS)))
            ((HAVE-1 NONE)
             (ALT BEG-NOTF (:INDEX BEG)
              (((BEG GIVEN) (PATTERN (DOTS BEG NOTF ADVERB DOTS)))
               ((BEG NONE)
                (ALT HAVE-2-NOTF (:INDEX HAVE-2)
                 (((HAVE-2 GIVEN)
                   (PATTERN (DOTS HAVE-2 NOTF ADVERB DOTS)))
                  ((HAVE-2 NONE)
                   (ALT BE-1-NOTF (:INDEX BE-1)
                    (((BE-1 GIVEN)
                      (PATTERN (DOTS BE-1 NOTF ADVERB DOTS)))
                     ((BE-1 NONE)
                      (ALT BE-2-NOTF (:INDEX BE-2)
                       (((BE-2 GIVEN)
                         (PATTERN (DOTS BE-2 NOTF ADVERB DOTS)))
                        ((BE-2 NONE)
                         (PATTERN
                          (DOTS ADVERB EVENT NOTF
                           DOTS)))))))))))))))))))))))
    (ALT
     (((BE-1 NONE) (CSET ((- BE-1))))
      ((BE-1 GIVEN) (BE-1 ((LEX "be") (CAT VERB))))))
    (ALT
     (((BE-2 NONE) (CSET ((- BE-2))))
      ((BE-2 GIVEN) (BE-2 ((LEX "be") (CAT VERB))))))
    (ALT
     (((HAVE-1 NONE) (CSET ((- HAVE-1))))
      ((HAVE-1 GIVEN) (HAVE-1 ((LEX "have") (CAT VERB))))))
    (ALT
     (((HAVE-2 NONE) (CSET ((- HAVE-2))))
      ((HAVE-2 GIVEN) (HAVE-2 ((LEX "have") (CAT VERB))))))
    (ALT
     (((BEG NONE) (CSET ((- BEG GOING-TO))))
      ((BEG GIVEN) (BEG ((LEX "be") (CAT VERB)))
       (GOING-TO ((LEX "going to") (CAT MODAL))))))
    (OPT ((AUX NONE) (CSET ((- AUX)))))
    (ALT PATTERN-INTERROGATIVE (:INDEX INTERROGATIVE)
     (((INTERROGATIVE NONE)
       (PATTERN
        (AUX DOTS HAVE-1 DOTS BEG DOTS GOING-TO DOTS HAVE-2 DOTS BE-1
         DOTS BE-2 DOTS EVENT DOTS)))
      ((INTERROGATIVE INTERROGATIVE) (TENSED-FEATURE ((GAP YES)))
       (ALT AUX-OR-TENSED 
        (((TENSED-FEATURE ((LEX GIVEN)))) ((TENSED-FEATURE {^ AUX}))))
       (ALT NOTF-INTERROGATIVE
        (((NOTF NONE))
         ((NOTF
           ((GAP YES) (LEX {^ ^ ^ FRONTED-NOT LEX})
            (CAT {^ ^ ^ FRONTED-NOT CAT}))))))
       (ALT ADVERB-INTERROGATIVE
        (((ADVERB NONE)) ((AUX GIVEN))
         ((AUX NONE)
          (ADVERB
           ((GAP YES) (LEX {^ ^ ^ FRONTED-ADVERB LEX})
            (CAT {^ ^ ^ FRONTED-ADVERB CAT}))))))
       (PATTERN
        (AUX DOTS HAVE-1 DOTS BEG DOTS GOING-TO DOTS HAVE-2 DOTS BE-1
         DOTS BE-2 DOTS EVENT DOTS))))))
   ((CAT #(UNDER NP))
    (ALT NP-GAP (:IGNORE-WHEN GAP)
     (((GAP NONE)
       (ALT TYPE-OF-NP (:INDEX CAT)
        (((CAT #(UNDER PARTITIVE)) (PATTERN (ALL PART PREP PART-OF))
          (ALT ALL-PARTITIVE (:INDEX ALL)
           (((ALL NONE) (TOTAL NONE))
            ((TOTAL +) (ALL ((CAT PHRASE) (LEX "all"))))))
          (PREP ((CAT PREP) (OPT ((LEX "of")))))
          (PART
           ((ALT PART-CAT (:INDEX CAT)
             (((CAT CARDINAL)) ((CAT COMPOUND-CARDINAL))
              ((CAT ORDINAL)) ((CAT COMPOUND-ORDINAL))
              ((CAT COMMON)
               (ALT
                (((HEAD GIVEN)) ((LEX GIVEN))
                 ((HEAD ((LEX {^ ^ ^ PART-OF HEAD LEX}) (GAP YES)))))))
              ((CAT MEASURE)) ((CAT FRACTION))))))
          (PART-OF
           ((ALT PART-OF-CAT (:INDEX CAT)
             (((CAT COMMON)) ((CAT MEASURE))))))
          (SYNT-FUNCT
           ((ALT NP-FUNCTIONS
             (HEAD #(UNDER SUBJECT) #(UNDER OBJECT) #(UNDER SUBJ-COMP)
              #(UNDER IOBJECT) #(UNDER DATIVE) #(UNDER OBJ-COMP)
              #(UNDER BY-OBJ) #(UNDER PRED-ADJUNCT)
              #(UNDER SENT-ADJUNCT) #(UNDER DISJUNCT)))))
          (OPT
           ((TOTAL #(UNDER +))
            (PART
             ((VALUE GIVEN)
              (CONTROL
               (AND (NUMBERP (GDP *INPUT*
                                  (ABSOLUTE-PATH '{^ VALUE} PATH)))
                    (/= (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH))
                        1)))))
            (PART-OF
             ((CAT ((ALT (#(UNDER COMMON) #(UNDER MEASURE)))))
              (NUMBER PLURAL))))))
         ((CAT #(UNDER TRIVIAL-PROPER)) (PATTERN (HEAD))
          (HEAD ((LEX {^ ^ LEX}) (CAT NOUN))))
         ((CAT #(UNDER MEASURE))
          (QUANTITY
           ((ALT QUANTITY-TYPE
             (((CAT CARDINAL)) ((CAT ORDINAL))
              ((CAT COMPOUND-CARDINAL)) ((CAT COMPOUND-ORDINAL))
              ((CAT FRACTION))))))
          (UNIT ((ALT (((CAT NOUN)) ((CAT NOUN-COMPOUND))))))
          (ALT
           (((QUALIFIER NONE) (PATTERN (QUANTITY UNIT DOTS)))
            ((QUALIFIER ((CAT PP) (SYNT-FUNCT QUALIFIER)))
             (PATTERN (QUANTITY UNIT DOTS QUALIFIER)))))
          (OPT
           ((ALT
             (((QUANTITY
                ((CAT CARDINAL) (VALUE GIVEN)
                 (CONTROL
                  (AND (NUMBERP (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH '{^ VALUE} PATH)))
                       (/= (GDP *INPUT*
                                (ABSOLUTE-PATH '{^ VALUE} PATH))
                           1)))))
               (NUMBER PLURAL))
              ((QUANTITY
                ((CAT COMPOUND-CARDINAL) (NUMERAL ((VALUE GIVEN)))
                 (CONTROL
                  (AND (NUMBERP (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ NUMERAL VALUE}
                                  PATH)))
                       (/= (GDP *INPUT*
                                (ABSOLUTE-PATH
                                 '{^ NUMERAL VALUE}
                                 PATH))
                           1)))))
               (NUMBER PLURAL))))))
          (ALT MEASURE-UNIT-NUMBER
           (((SYNT-FUNCT
              ((ALT NP-FUNCTIONS
                (HEAD #(UNDER SUBJECT) #(UNDER OBJECT)
                 #(UNDER SUBJ-COMP) #(UNDER IOBJECT) #(UNDER DATIVE)
                 #(UNDER OBJ-COMP) #(UNDER BY-OBJ)
                 #(UNDER PRED-ADJUNCT) #(UNDER SENT-ADJUNCT)
                 #(UNDER DISJUNCT)))))
             (UNIT ((NUMBER {^ ^ NUMBER}))))
            ((SYNT-FUNCT #(UNDER CLASSIFIER))
             (UNIT ((NUMBER SINGULAR)))))))
         ((CAT #(UNDER DATE))
          (ALT DAY-NUM
           (((DAY-NUM NONE)
             (ALT DAY-NUM-NONE
              (((DAY-NAME NONE) (DAY-PART NONE) (PATTERN (MONTH YEAR))
                (OPT ((MONTH ((LEX GIVEN) (CAT PHRASE)))))
                (OPT ((YEAR ((VALUE GIVEN) (CAT CARDINAL))))))
               ((YEAR NONE) (MONTH NONE)
                (DAY-NAME ((LEX GIVEN) (CAT PHRASE)))
                (PATTERN (DAY-NAME DAY-PART))
                (OPT ((DAY-PART ((LEX GIVEN) (CAT PHRASE)))))))))
            ((DAY-NUM ((VALUE GIVEN)))
             (ALT DAY-NUM-GIVEN
              (((ALT DAY-NUM-MONTH-REALZ
                 (((MONTH NONE) (DAY-NUM ((CAT ORDINAL)))
                   (PATTERN (DOTS DAY-NAME THE DAY-NUM DOTS))
                   (THE ((CAT PHRASE) (LEX "the"))))
                  ((PATTERN (DAY-NAME MONTH DAY-NUM YEAR DOTS))
                   (DAY-NUM
                    ((VALUE GIVEN) (CAT CARDINAL) (DIGIT YES)
                     (PUNCTUATION ((BEFORE "/")))))
                   (MONTH ((VALUE GIVEN) (CAT CARDINAL) (DIGIT YES)))
                   (OPT
                    ((YEAR
                      ((VALUE GIVEN) (CAT CARDINAL)
                       (PUNCTUATION ((BEFORE "/"))))))))
                  ((MONTH ((LEX GIVEN) (CAT PHRASE)))
                   (ALT MONTH-DAY-NUM-ORDER
                    (((PATTERN (DOTS DAY-NAME MONTH DAY-NUM YEAR DOTS))
                      (DAY-NUM ((CAT ORDINAL) (DIGIT YES)))
                      (MONTH-BEFORE-DAY-NUM YES))
                     ((PATTERN
                       (DAY-NAME THE DAY-NUM OF MONTH YEAR DOTS))
                      (DAY-NUM ((CAT ORDINAL)))
                      (MONTH-BEFORE-DAY-NUM NO)
                      (THE ((CAT PHRASE) (LEX "the")))
                      (OF ((CAT PHRASE) (LEX "of")))))))))
                (ALT DAY-PART-REALZ
                 (((DAY-PART NONE))
                  ((PATTERN (THE DAY-PART OF DOTS))
                   (DAY-PART ((LEX GIVEN) (CAT PHRASE)))
                   (THE ((CAT PHRASE) (LEX "the")))
                   (OF ((CAT PHRASE) (LEX "of"))))
                  ((PATTERN (DOTS PREP DAY-PART))
                   (DAY-PART ((LEX GIVEN) (CAT PHRASE)))
                   (ALT PREP-CHOICE
                    (((DAY-PART ((LEX #(UNDER NIGHT))))
                      (PREP
                       ((CAT PREP) (LEX "at")
                        (PUNCTUATION ((BEFORE ","))))))
                     ((PREP
                       ((CAT PHRASE) (LEX "in the")
                        (PUNCTUATION ((BEFORE ","))))))))))))))
             (OPT ((YEAR ((VALUE GIVEN) (CAT CARDINAL)))))
             (OPT ((DAY-NAME ((LEX GIVEN) (CAT PHRASE)))))))))
         ((CAT #(UNDER ADDRESS))
          (PATTERN
           (NUM SIDE ST-NAME ST-TYPE BLDG-NAME BLDG-TYPE APT APT-NUM
            HOOD QUADRANT PO-BOX PO-BOX-NUM CITY STATE ZIP COUNTRY))
          (ALT ST-NAME
           (((NUM NONE) (ST-NAME NONE) (ST-TYPE NONE)
             (CSET ((- NUM ST-NAME ST-TYPE))))
            ((ST-NAME GIVEN)
             (ALT
              (((ST-NAME ((LEX GIVEN) (CAT PHRASE))))
               ((ST-NAME ((VALUE GIVEN) (CAT ORDINAL))))
               ((ST-NAME ((CAT PERSON-NAME))))
               ((ST-NAME ((CAT DATE))))))
             (ST-TYPE ((LEX GIVEN) (CAT PHRASE)))
             (OPT ((NUM ((VALUE GIVEN) (CAT CARDINAL))))))))
          (ALT HOOD-SIDE-QUADRANT
           (((HOOD NONE) (QUADRANT NONE) (CSET ((- HOOD QUADRANT)))
             (OPT ((SIDE ((LEX GIVEN) (CAT PHRASE))))))
            ((HOOD ((LEX GIVEN) (CAT PHRASE)))
             (ALT
              (((APT-NUM NONE) (ST-NAME NONE))
               ((APT-NUM GIVEN) (HOOD ((PUNCTUATION ((BEFORE ","))))))
               ((APT-NUM NONE) (ST-NAME GIVEN)
                (HOOD ((PUNCTUATION ((BEFORE ","))))))))
             (QUADRANT NONE) (CSET ((- QUADRANT)))
             (OPT ((SIDE ((LEX GIVEN) (CAT PHRASE))))))
            ((QUADRANT ((LEX GIVEN) (CAT PHRASE)))
             (ALT
              (((APT-NUM NONE) (ST-NAME NONE))
               ((APT-NUM GIVEN)
                (QUADRANT ((PUNCTUATION ((BEFORE ","))))))
               ((APT-NUM NONE) (ST-NAME GIVEN)
                (QUADRANT ((PUNCTUATION ((BEFORE ","))))))))
             (HOOD NONE) (SIDE NONE) (CSET ((- HOOD SIDE))))))
          (OPT BLDG
           ((BLDG-NAME ((LEX GIVEN) (CAT PHRASE)))
            (ALT BLDG-TYPE
             (((BLDG-TYPE ((LEX GIVEN) (CAT PHRASE))))
              ((BLDG-TYPE ((LEX "Bldg") (CAT PHRASE))))
              ((BLDG-TYPE ((LEX "Building") (CAT PHRASE))))))))
          (OPT
           ((APT-NUM ((LEX GIVEN) (CAT PHRASE)))
            (APT
             ((ALT APT
               (((CAT PHRASE) (LEX "#") (PUNCTUATION ((BEFORE ","))))
                ((CAT PHRASE) (LEX "apt.")
                 (PUNCTUATION ((BEFORE ","))))
                ((CAT PHRASE) (LEX "room")
                 (PUNCTUATION ((BEFORE ","))))))))))
          (ALT ZIP-POBOX
           (((ZIP NONE) (PO-BOX-NUM NONE)
             (CSET ((- ZIP PO-BOX PO-BOX-NUM))))
            ((ZIP
              ((VALUE GIVEN) (CAT CARDINAL)
               (PUNCTUATION ((BEFORE ",")))))
             (CITY GIVEN) (ALT (((STATE GIVEN)) ((COUNTRY GIVEN))))
             (PO-BOX NONE) (PO-BOX-NUM NONE)
             (CSET ((- PO-BOX-NUM PO-BOX))))
            ((PO-BOX-NUM ((VALUE GIVEN) (CAT CARDINAL)))
             (PO-BOX
              ((CAT PHRASE) (LEX "P.O. Box")
               (PUNCTUATION ((BEFORE ",")))))
             (CITY GIVEN) (ALT (((STATE GIVEN)) ((COUNTRY GIVEN))))
             (ZIP NONE) (CSET ((- ZIP))))))
          (OPT
           ((CITY ((LEX GIVEN) (CAT PHRASE)))
            (ALT CITY
             (((QUADRANT GIVEN))
              ((PO-BOX-NUM GIVEN)
               (CITY ((PUNCTUATION ((BEFORE ","))))))
              ((HOOD GIVEN) (CITY ((PUNCTUATION ((BEFORE ","))))))
              ((APT-NUM GIVEN) (CITY ((PUNCTUATION ((BEFORE ","))))))
              ((ST-NAME GIVEN) (CITY ((PUNCTUATION ((BEFORE ","))))))
              ((QUADRANT NONE) (PO-BOX-NUM NONE) (HOOD NONE)
               (APT-NUM NONE) (ST-NAME NONE))))))
          (OPT
           ((STATE ((LEX GIVEN) (CAT PHRASE)))
            (ALT
             (((CITY GIVEN) (STATE ((PUNCTUATION ((BEFORE ","))))))
              ((PO-BOX-NUM GIVEN)
               (STATE ((PUNCTUATION ((BEFORE ","))))))
              ((HOOD GIVEN) (STATE ((PUNCTUATION ((BEFORE ","))))))
              ((APT-NUM GIVEN) (STATE ((PUNCTUATION ((BEFORE ","))))))
              ((ST-NAME GIVEN) (STATE ((PUNCTUATION ((BEFORE ","))))))
              ((CITY NONE) (PO-BOX-NUM NONE) (HOOD NONE) (APT-NUM NONE)
               (CSET
                ((- CITY PO-BOX-NUM HOOD APT-NUM APT PO-BOX ST-NAME
                    ST-TYPE NUM)))
               (ST-NAME NONE))))))
          (OPT
           ((COUNTRY ((LEX GIVEN) (CAT PHRASE)))
            (ALT
             (((ZIP GIVEN))
              ((CITY GIVEN) (COUNTRY ((PUNCTUATION ((BEFORE ","))))))
              ((STATE GIVEN) (COUNTRY ((PUNCTUATION ((BEFORE ","))))))
              ((PO-BOX-NUM GIVEN)
               (COUNTRY ((PUNCTUATION ((BEFORE ","))))))
              ((HOOD GIVEN) (COUNTRY ((PUNCTUATION ((BEFORE ","))))))
              ((APT-NUM GIVEN)
               (COUNTRY ((PUNCTUATION ((BEFORE ","))))))
              ((ST-NAME GIVEN)
               (COUNTRY ((PUNCTUATION ((BEFORE ","))))))
              ((CITY NONE) (STATE NONE) (PO-BOX-NUM NONE) (HOOD NONE)
               (APT-NUM NONE) (ST-NAME NONE)
               (CSET
                ((- CITY STATE PO-BOX-NUM HOOD APT-NUM APT PO-BOX
                    ST-NAME ST-TYPE NUM)))))))))
         ((CAT #(UNDER NP)) (COMPLEX NONE) (PATTERN (DOTS HEAD DOTS))
          (GENERIC-CAT NP)
          (SYNTAX
           ((FSET
             (ANIMATE GENDER CASE DEFINITE PERSON PARTITIVE NUMBER A-AN
              DISTANCE COUNTABLE))
            (ANIMATE {^ ^ ANIMATE}) (NUMBER {^ ^ NUMBER})
            (GENDER {^ ^ GENDER}) (CASE {^ ^ CASE})
            (PERSON {^ ^ PERSON}) (DEFINITE {^ ^ DEFINITE})
            (A-AN {^ ^ A-AN}) (PARTITIVE {^ ^ PARTITIVE})
            (DISTANCE {^ ^ DISTANCE}) (COUNTABLE {^ ^ COUNTABLE})))
          (INDEX
           ((FSET
             (CONCEPT ANIMATE GENDER PERSON NUMBER REFERENCE-NUMBER
              DENOTATION COUNTABLE))
            (CONCEPT {^ ^ CONCEPT}) (ANIMATE {^ ^ ANIMATE})
            (NUMBER {^ ^ NUMBER}) (GENDER {^ ^ GENDER})
            (PERSON {^ ^ PERSON}) (DENOTATION {^ ^ DENOTATION})
            (REFERENCE-NUMBER {^ ^ REFERENCE-NUMBER})
            (COUNTABLE {^ ^ COUNTABLE})))
          (SEMANTICS
           ((FSET (INDEX DESCRIBER QUALIFIER CLASSIFIER))
            (INDEX
             ((FSET
               (CONCEPT ANIMATE GENDER PERSON NUMBER REFERENCE-NUMBER
                DENOTATION COUNTABLE))
              (CONCEPT {^ ^ ^ CONCEPT}) (ANIMATE {^ ^ ^ ANIMATE})
              (NUMBER {^ ^ ^ NUMBER}) (GENDER {^ ^ ^ GENDER})
              (PERSON {^ ^ ^ PERSON}) (DENOTATION {^ ^ ^ DENOTATION})
              (REFERENCE-NUMBER {^ ^ ^ REFERENCE-NUMBER})
              (COUNTABLE {^ ^ ^ COUNTABLE})))
            (DESCRIBER {^ ^ DESCRIBER}) (QUALIFIER {^ ^ QUALIFIER})
            (CLASSIFIER {^ ^ CLASSIFIER})))
          (REFERENCE
           ((FSET
             (TYPE TOTAL SELECTIVE POSSESSIVE INTERROGATIVE DISTANCE
              QUANTITATIVE EXACT ORIENTATION EVALUATIVE STATUS DEGREE
              COMPARATIVE SUPERLATIVE EVALUATION))
            (TYPE {^ ^ REFERENCE-TYPE}) (STATUS {^ ^ STATUS})
            (DEGREE {^ ^ DEGREE}) (TOTAL {^ ^ TOTAL})
            (SELECTIVE {^ ^ SELECTIVE}) (POSSESSIVE {^ ^ POSSESSIVE})
            (INTERROGATIVE {^ ^ INTERROGATIVE})
            (DISTANCE {^ ^ DISTANCE}) (QUANTITATIVE {^ ^ QUANTITATIVE})
            (EXACT {^ ^ EXACT}) (COMPARATIVE {^ ^ COMPARATIVE})
            (SUPERLATIVE {^ ^ SUPERLATIVE})
            (EVALUATION {^ ^ EVALUATION})
            (ORIENTATION {^ ^ ORIENTATION})
            (EVALUATIVE {^ ^ EVALUATIVE})))
          (HEAD ((LEX {^ ^ LEX})))
          (ALT NP-DETERMINER
           (((DETERMINER ((LEX GIVEN))) (CSET ((- DETERMINER))))
            ((DETERMINER
              ((CAT DET) (DEFINITE {^ ^ SYNTAX DEFINITE})
               (COUNTABLE {^ ^ SYNTAX COUNTABLE})
               (NUMBER {^ ^ SYNTAX NUMBER})
               (QUANTITATIVE {^ ^ REFERENCE QUANTITATIVE})
               (STATUS {^ ^ REFERENCE STATUS})
               (DEGREE {^ ^ REFERENCE DEGREE})
               (EXACT {^ ^ REFERENCE EXACT})
               (COMPARATIVE {^ ^ REFERENCE COMPARATIVE})
               (SUPERLATIVE {^ ^ REFERENCE SUPERLATIVE})
               (EVALUATIVE {^ ^ REFERENCE EVALUATIVE})
               (EVALUATION {^ ^ REFERENCE EVALUATION})
               (TOTAL {^ ^ REFERENCE TOTAL})
               (SELECTIVE {^ ^ REFERENCE SELECTIVE})
               (POSSESSIVE {^ ^ REFERENCE POSSESSIVE})
               (INTERROGATIVE {^ ^ REFERENCE INTERROGATIVE})
               (ORIENTATION {^ ^ REFERENCE ORIENTATION})
               (HEAD-DENOTATION {^ ^ SEMANTICS INDEX DENOTATION})
               (REFERENCE-NUMBER
                {^ ^ SEMANTICS INDEX REFERENCE-NUMBER})
               (PARTITIVE {^ ^ PARTITIVE}))))
            ((DETERMINER NONE))))
          (ALT NP-TYPE (:INDEX CAT)
           (:DEMO "Is this a common noun, a pronoun or a proper noun?")
           (((CAT COMMON) (NP-TYPE COMMON)
             (ALT COMMON-DETERMINER
              (((DETERMINER ((HEAD-CAT COMMON)))
                (DETERMINER ((CAT DET))) (PATTERN (DETERMINER DOTS)))
               ((DETERMINER NONE))))
             (HEAD
              ((CAT NP-HEAD) (SYNT-FUNCT HEAD) (A-AN {^ ^ SYNTAX A-AN})
               (ALT COMMON-HEAD (:INDEX CAT)
                (((LEX GIVEN) (CAT NOUN) (NUMBER {^ ^ SYNTAX NUMBER}))
                 ((GAP GIVEN))
                 ((CAT #(UNDER MEASURE))
                  ({^}
                   ((ALT MEASURE-HEAD-DET
                     (:DEMO
                      "Does an NP with a measure as head take a det?")
                     (((CLASSIFIER GIVEN)
                       (DETERMINER ((HEAD-CAT COMMON))))
                      ((CLASSIFIER NONE) (POSSESSOR GIVEN)
                       (DETERMINER ((HEAD-CAT COMMON))))
                      ((CLASSIFIER NONE) (POSSESSOR NONE)
                       (DETERMINER NONE)))))))
                 ((CAT #(UNDER PARTITIVE)))
                 ((CAT #(UNDER NOUN-COMPOUND))
                  (NUMBER {^ ^ SYNTAX NUMBER}))
                 ((COMPLEX GIVEN) (CAT NP-HEAD)
                  (NUMBER {^ ^ SYNTAX NUMBER})
                  (COMMON ((CAT NOUN))))))))
             (PERSON THIRD)
             (ALT DEFINITE 
              (((DEFINITE NO) (SELECTIVE #(UNDER YES))) ((TOTAL GIVEN))
               ((DEFINITE YES)) ((DEFINITE #(UNDER NO)))))
             (COUNTABLE ((ALT (YES #(UNDER NO))))))
            ((CAT PRONOUN) (NP-TYPE PRONOUN)
             (SEMANTICS ((CLASSIFIER NONE)))
             (ALT PRONOUN-DETERMINER
              (((DETERMINER ((HEAD-CAT PRONOUN)))
                (PATTERN (DETERMINER HEAD DOTS)))
               ((DETERMINER NONE) (PATTERN (HEAD DOTS)))))
             (CSET ((- HEAD)))
             (HEAD
              ((CAT PRONOUN) (GENDER {^ ^ SYNTAX GENDER})
               (NUMBER {^ ^ SYNTAX NUMBER})
               (ANIMATE {^ ^ SYNTAX ANIMATE})
               (PRONOUN-TYPE {^ ^ PRONOUN-TYPE})
               (DISTANCE {^ ^ SYNTAX DISTANCE})
               (PERSON {^ ^ SYNTAX PERSON})
               (RESTRICTIVE {^ ^ RESTRICTIVE})))
             (PATTERN (DETERMINER HEAD DOTS))
             (ALT PRONOUN-TYPE (:INDEX CAT)
              (:DEMO
               "Is this a personal, demonstrative, question or quantified pronoun?")
              (((CAT PERSONAL-PRONOUN) (NP-TYPE PERSONAL-PRONOUN)
                (HEAD ((PRONOUN-TYPE PERSONAL)))
                (SYNTAX
                 ((ALT (:INDEX PERSON) 
                   (((PERSON THIRD))
                    ((PERSON #(UNDER FIRST)) (ANIMATE YES))
                    ((PERSON #(UNDER SECOND)) (ANIMATE YES))))
                  (ALT GENDER (:INDEX GENDER)
                   (((GENDER NEUTER) (ANIMATE NO))
                    ((GENDER MASCULINE) (ANIMATE YES))
                    ((GENDER #(UNDER FEMININE)) (ANIMATE YES))))))
                (SEMANTICS ((DESCRIBER NONE))))
               ((CAT DEMONSTRATIVE-PRONOUN)
                (NP-TYPE DEMONSTRATIVE-PRONOUN)
                (HEAD ((PRONOUN-TYPE DEMONSTRATIVE)))
                (DETERMINER ((DISTANCE NONE)))
                (SYNTAX
                 ((DEFINITE YES) (PERSON THIRD)
                  (DISTANCE ((ALT (FAR #(UNDER NEAR)))))))
                (SEMANTICS ((DESCRIBER NONE))))
               ((CAT RELATIVE-PRONOUN) (NP-TYPE RELATIVE-PRONOUN)
                (DETERMINER ((DISTANCE NONE)))
                (HEAD ((PRONOUN-TYPE RELATIVE)))
                (SYNTAX ((PERSON THIRD))))
               ((CAT QUESTION-PRONOUN) (NP-TYPE QUESTION-PRONOUN)
                (DETERMINER ((DISTANCE NONE)))
                (HEAD ((PRONOUN-TYPE QUESTION)))
                (SYNTAX ((PERSON THIRD)))
                (SEMANTICS ((DESCRIBER NONE))))
               ((CAT QUANTIFIED-PRONOUN) (NP-TYPE QUANTIFIED-PRONOUN)
                (HEAD ((PRONOUN-TYPE QUANTIFIED)))
                (SYNTAX ((PERSON THIRD) (DEFINITE NO)))
                (ALT
                 (((SEMANTICS ((DESCRIBER NONE))))
                  ((SEMANTICS ((DESCRIBER GIVEN)))
                   (PATTERN (HEAD DESCRIBER DOTS))))))))
             (SYNTAX
              ((ALT PRONOUN-CASE
                (:DEMO "Is the pronoun subject, object, possessive ~
                            or reflexive?")
                (((CASE SUBJECTIVE))
                 ((CASE GIVEN)
                  (CASE ((ALT (OBJECTIVE POSSESSIVE REFLEXIVE)))))))))
             (SYNTAX
              ((ALT PARTITIVE-CASE (:INDEX PARTITIVE) 
                (((PARTITIVE NO) (CASE {^ ^ HEAD CASE}))
                 ((PARTITIVE YES) ({^ HEAD CASE} OBJECTIVE)))))))
            ((CAT PROPER) (NP-TYPE PROPER)
             (SYNTAX ((PERSON THIRD) (DEFINITE YES)))
             (ALT PROPER-TYPE (:INDEX CAT)
              (((CAT BASIC-PROPER) (DESCRIBER NONE) (QUALIFIER NONE)
                (CLASSIFIER NONE)
                (ALT BASIC-PROPER-DETERMINER
                 (((DETERMINER NONE) (PATTERN (HEAD)))
                  ((DETERMINER ((HEAD-CAT PROPER)))
                   (PATTERN (DETERMINER HEAD)))))
                (HEAD
                 ((CAT NOUN) (LEX GIVEN) (NUMBER {^ ^ SYNTAX NUMBER})
                  (A-AN {^ ^ SYNTAX A-AN}))))
               ((CAT COMPOUND-PROPER) (CLASSIFIER NONE)
                (HEAD
                 ((ALT COMPOUND-PROPER-CAT
                   (((CAT #(UNDER PERSON-NAME)))
                    ((CAT #(UNDER TEAM-NAME)))))
                  (NUMBER {^ ^ NUMBER})))
                (ANIMATE YES)
                (ALT COMPOUND-PROPER-DETERMINER
                 (((DETERMINER
                    ((HEAD-CAT PROPER)
                     (ALT COMPOUND-PROPER-HEAD-PREMOD
                      ((({^ DESCRIBER} NONE) (HEAD-DESCRIBER NO))
                       ((HEAD-DESCRIBER YES))))))
                   (PATTERN (DETERMINER DESCRIBER HEAD QUALIFIER)))
                  ((DETERMINER NONE)
                   (PATTERN (DESCRIBER HEAD QUALIFIER)))))
                (ALT
                 (((QUALIFIER GIVEN)
                   (QUALIFIER
                    ((CAT CLAUSE) (SYNT-FUNCT QUALIFIER)
                     (RESTRICTIVE ((ALT (NO #(UNDER YES))))))))
                  ((QUALIFIER NONE))))))))))
          (OPT
           ((CARDINAL GIVEN) (DETERMINER ANY)
            (DETERMINER ((CARDINAL {^ ^ CARDINAL})))))
          (OPT
           ((ORDINAL GIVEN) (DETERMINER ANY)
            (DETERMINER ((ORDINAL {^ ^ ORDINAL})))))
          (ALT CARDINAL-NUMBER
           (((CARDINAL ((VALUE GIVEN)))
             (CONTROL
              (AND (NUMBERP (GDP *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ CARDINAL VALUE}
                                  PATH)))
                   (= (GDP *INPUT*
                           (ABSOLUTE-PATH '{^ CARDINAL VALUE} PATH))
                      1)))
             (SYNTAX ((NUMBER SINGULAR))))
            ((CARDINAL ((NUMERAL ((VALUE GIVEN)))))
             (CONTROL
              (AND (NUMBERP (GDP *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ CARDINAL NUMERAL VALUE}
                                  PATH)))
                   (= (GDP *INPUT*
                           (ABSOLUTE-PATH '{^ CARDINAL NUMERAL VALUE}
                                          PATH))
                      1)))
             (SYNTAX ((NUMBER SINGULAR))))
            ((CARDINAL ((VALUE GIVEN)))
             (CONTROL
              (NUMBERP (GDP *INPUT*
                            (ABSOLUTE-PATH '{^ CARDINAL VALUE} PATH))))
             (SYNTAX ((NUMBER PLURAL))))
            ((CARDINAL ((NUMERAL ((VALUE GIVEN)))))
             (CONTROL
              (NUMBERP (GDP *INPUT*
                            (ABSOLUTE-PATH '{^ CARDINAL NUMERAL VALUE}
                                           PATH))))
             (SYNTAX ((NUMBER PLURAL))))
            ((SYNTAX ((NUMBER SINGULAR))))
            ((SYNTAX ((NUMBER #(UNDER DUAL)))))
            ((SYNTAX ((NUMBER #(UNDER PLURAL)))))))
          (ALT FRACTION (:INDEX FRACTION)
           (((FRACTION NONE))
            ((FRACTION GIVEN)
             (DETERMINER
              ((PRE-DET ((TYPE FRACTION)))
               (PRE-DET {^ ^ FRACTION}))))))
          (ALT MULTIPLIER (:INDEX MULTIPLIER)
           (((MULTIPLIER NONE))
            ((MULTIPLIER GIVEN)
             (DETERMINER
              ((PRE-DET ((TYPE MULTIPLIER)))
               (PRE-DET {^ ^ MULTIPLIER}))))))
          (OPT DET-DISTANCE
           ((DETERMINER ((DISTANCE {^ ^ SYNTAX DISTANCE})))))
          (ALT POSSESSOR (:INDEX POSSESSOR)
           (((POSSESSOR GIVEN) (POSSESSIVE YES)
             (POSSESSOR ((SYNTAX ((CASE POSSESSIVE)))))
             (OPT
              ((DETERMINER
                ((POSSESSOR {^ ^ POSSESSOR}) (POSSESSIVE YES))))))
            ((POSSESSOR NONE) (POSSESSIVE NO))
            ((POSSESSOR NIL) (CSET ((- POSSESSOR)))
             (POSSESSIVE #(UNDER YES)))))
          (SEMANTICS
           ((ALT DESCRIBER (:DEMO "Are there describers?")
             (((DESCRIBER NONE))
              ((DESCRIBER GIVEN)
               ({^ PATTERN} (DOTS DESCRIBER DOTS HEAD DOTS))
               (DESCRIBER
                ((ALT DESCRIBER-CAT (:INDEX CAT)
                  (((CAT ADJ))
                   ((CAT AP) (DESCRIBER NONE) (QUALIFIER NONE))
                   ((CAT LIST))
                   ((CAT VERB) (ENDING PAST-PARTICIPLE)
                    (MODIFIER-TYPE OBJECTIVE))
                   ((CAT VERB) (ENDING PRESENT-PARTICIPLE)
                    (MODIFIER-TYPE SUBJECTIVE)))))))))))
          (SEMANTICS
           ((ALT CLASSIFIER (:DEMO "Is there a classifier?")
             (((CLASSIFIER NONE))
              ((CLASSIFIER GIVEN)
               (CLASSIFIER ((SYNT-FUNCT CLASSIFIER)))
               ({^ PATTERN} (DOTS CLASSIFIER HEAD DOTS))
               (CLASSIFIER
                ((ALT CLASSIFIER-CAT (:INDEX CAT)
                  (((CAT NP-HEAD)) ((CAT ADJ)) ((CAT AP))
                   ((CAT TRIVIAL-PROPER)) ((CAT NP)) ((CAT SCORE))
                   ((CAT #(UNDER LIST)))
                   ((CAT #(UNDER VERB)) (ENDING PRESENT-PARTICIPLE)
                    (MODIFIER-TYPE SUBJECTIVE)))))))))))
          (SEMANTICS
           ((ALT QUALIFIER
             (:DEMO "Is there a qualifier? Is it a PP or a clause?")
             (((QUALIFIER NONE))
              ((QUALIFIER GIVEN)
               ({^ PATTERN} (DOTS HEAD DOTS QUALIFIER))
               (QUALIFIER
                ((SYNT-FUNCT QUALIFIER)
                 (ALT QUALIFIER-CAT (:INDEX CAT)
                  (((CAT PP) (RESTRICTIVE YES)
                    (OPT ((PREP ((LEX "of")))))
                    (NP
                     ((SYNTAX {^ ^ SYNTAX}) (SEMANTICS {^ ^ SEMANTICS})
                      (LEX {^ ^ LEX}))))
                   ((CAT #(UNDER LIST))) ((CAT #(UNDER AP)))
                   ((CAT #(UNDER CLAUSE))
                    (ALT CLAUSAL-QUALIFIER (:INDEX MOOD)
                     (((MOOD RELATIVE))
                      ((MOOD PAST-PARTICIPLE) (SUBJECT NONE)
                       (BINDER NONE))
                      ((MOOD PRESENT-PARTICIPLE) (SUBJECT NONE)
                       (BINDER NONE))
                      ((MOOD TO-INFINITIVE) (BINDER NONE))
                      ((CAT #(UNDER CLAUSE)) (MOOD FOR-TO-INFINITIVE)
                       (BINDER NONE)))))))
                 (ALT QUALIFIER-RESTRICTIVE (:INDEX RESTRICTIVE)
                  (((RESTRICTIVE YES) (PUNCTUATION ((BEFORE NONE))))
                   ((RESTRICTIVE NO)
                    (PUNCTUATION ((BEFORE ",") (AFTER ",")))))))))))))
          (ALT NP-CASE (:INDEX (SYNTAX CASE))
           (:DEMO "Is this a possessive NP?")
           (((SYNTAX ((CASE SUBJECTIVE))))
            ((SYNTAX ((CASE GIVEN)))
             (SYNTAX ((CASE ((ALT (OBJECTIVE REFLEXIVE)))))))
            ((SYNTAX ((CASE #(UNDER POSSESSIVE))))
             (FEATURE POSSESSIVE))))))))
      ((GAP #(UNDER YES))
       (ALT TYPE-OF-NP-GAP (:INDEX CAT)
        (((CAT #(UNDER PARTITIVE))) ((CAT #(UNDER TRIVIAL-PROPER)))
         ((CAT #(UNDER MEASURE))) ((CAT #(UNDER DATE)))
         ((CAT #(UNDER ADDRESS)))
         ((CAT #(UNDER NP))
          (SYNTAX
           ((FSET
             (ANIMATE GENDER CASE DEFINITE PERSON PARTITIVE NUMBER A-AN
              DISTANCE COUNTABLE))
            (ANIMATE {^ ^ ANIMATE}) (NUMBER {^ ^ NUMBER})
            (GENDER {^ ^ GENDER}) (CASE {^ ^ CASE})
            (PERSON {^ ^ PERSON}) (DEFINITE {^ ^ DEFINITE})
            (A-AN {^ ^ A-AN}) (PARTITIVE {^ ^ PARTITIVE})
            (DISTANCE {^ ^ DISTANCE}) (COUNTABLE {^ ^ COUNTABLE})))
          (INDEX
           ((FSET
             (CONCEPT ANIMATE GENDER PERSON NUMBER REFERENCE-NUMBER
              DENOTATION COUNTABLE))
            (CONCEPT {^ ^ CONCEPT}) (ANIMATE {^ ^ ANIMATE})
            (NUMBER {^ ^ NUMBER}) (GENDER {^ ^ GENDER})
            (PERSON {^ ^ PERSON}) (DENOTATION {^ ^ DENOTATION})
            (REFERENCE-NUMBER {^ ^ REFERENCE-NUMBER})
            (COUNTABLE {^ ^ COUNTABLE})))
          (SEMANTICS
           ((FSET (INDEX DESCRIBER QUALIFIER CLASSIFIER))
            (INDEX
             ((FSET
               (CONCEPT ANIMATE GENDER PERSON NUMBER REFERENCE-NUMBER
                DENOTATION COUNTABLE))
              (CONCEPT {^ ^ ^ CONCEPT}) (ANIMATE {^ ^ ^ ANIMATE})
              (NUMBER {^ ^ ^ NUMBER}) (GENDER {^ ^ ^ GENDER})
              (PERSON {^ ^ ^ PERSON}) (DENOTATION {^ ^ ^ DENOTATION})
              (REFERENCE-NUMBER {^ ^ ^ REFERENCE-NUMBER})
              (COUNTABLE {^ ^ ^ COUNTABLE})))
            (DESCRIBER {^ ^ DESCRIBER}) (QUALIFIER {^ ^ QUALIFIER})
            (CLASSIFIER {^ ^ CLASSIFIER})))
          (REFERENCE
           ((FSET
             (TYPE TOTAL SELECTIVE POSSESSIVE INTERROGATIVE DISTANCE
              QUANTITATIVE EXACT ORIENTATION EVALUATIVE STATUS DEGREE
              COMPARATIVE SUPERLATIVE EVALUATION))
            (TYPE {^ ^ REFERENCE-TYPE}) (STATUS {^ ^ STATUS})
            (DEGREE {^ ^ DEGREE}) (TOTAL {^ ^ TOTAL})
            (SELECTIVE {^ ^ SELECTIVE}) (POSSESSIVE {^ ^ POSSESSIVE})
            (INTERROGATIVE {^ ^ INTERROGATIVE})
            (DISTANCE {^ ^ DISTANCE}) (QUANTITATIVE {^ ^ QUANTITATIVE})
            (EXACT {^ ^ EXACT}) (COMPARATIVE {^ ^ COMPARATIVE})
            (SUPERLATIVE {^ ^ SUPERLATIVE})
            (EVALUATION {^ ^ EVALUATION})
            (ORIENTATION {^ ^ ORIENTATION})
            (EVALUATIVE {^ ^ EVALUATIVE})))
          (HEAD ((LEX {^ ^ LEX}))) (DETERMINER NONE)
          (ALT NP-TYPE (:INDEX CAT)
           (:DEMO "Is this a common noun, a pronoun or a proper noun?")
           (((CAT COMMON) (NP-TYPE COMMON)
             (ALT COMMON-DETERMINER
              (((DETERMINER ((HEAD-CAT COMMON)))
                (DETERMINER ((CAT DET))) (PATTERN (DETERMINER DOTS)))
               ((DETERMINER NONE))))
             (HEAD
              ((CAT NP-HEAD) (SYNT-FUNCT HEAD) (A-AN {^ ^ SYNTAX A-AN})
               (ALT COMMON-HEAD (:INDEX CAT)
                (((LEX GIVEN) (CAT NOUN) (NUMBER {^ ^ SYNTAX NUMBER}))
                 ((GAP GIVEN))
                 ((CAT #(UNDER MEASURE))
                  ({^}
                   ((ALT MEASURE-HEAD-DET
                     (:DEMO
                      "Does an NP with a measure as head take a det?")
                     (((CLASSIFIER GIVEN)
                       (DETERMINER ((HEAD-CAT COMMON))))
                      ((CLASSIFIER NONE) (POSSESSOR GIVEN)
                       (DETERMINER ((HEAD-CAT COMMON))))
                      ((CLASSIFIER NONE) (POSSESSOR NONE)
                       (DETERMINER NONE)))))))
                 ((CAT #(UNDER PARTITIVE)))
                 ((CAT #(UNDER NOUN-COMPOUND))
                  (NUMBER {^ ^ SYNTAX NUMBER}))
                 ((COMPLEX GIVEN) (CAT NP-HEAD)
                  (NUMBER {^ ^ SYNTAX NUMBER})
                  (COMMON ((CAT NOUN))))))))
             (PERSON THIRD)
             (ALT DEFINITE 
              (((DEFINITE NO) (SELECTIVE #(UNDER YES))) ((TOTAL GIVEN))
               ((DEFINITE YES)) ((DEFINITE #(UNDER NO)))))
             (COUNTABLE ((ALT (YES #(UNDER NO))))))
            ((CAT PRONOUN) (NP-TYPE PRONOUN)
             (SEMANTICS ((CLASSIFIER NONE)))
             (ALT PRONOUN-DETERMINER
              (((DETERMINER ((HEAD-CAT PRONOUN)))
                (PATTERN (DETERMINER HEAD DOTS)))
               ((DETERMINER NONE) (PATTERN (HEAD DOTS)))))
             (CSET ((- HEAD)))
             (HEAD
              ((CAT PRONOUN) (GENDER {^ ^ SYNTAX GENDER})
               (NUMBER {^ ^ SYNTAX NUMBER})
               (ANIMATE {^ ^ SYNTAX ANIMATE})
               (PRONOUN-TYPE {^ ^ PRONOUN-TYPE})
               (DISTANCE {^ ^ SYNTAX DISTANCE})
               (PERSON {^ ^ SYNTAX PERSON})
               (RESTRICTIVE {^ ^ RESTRICTIVE})))
             (PATTERN (DETERMINER HEAD DOTS))
             (ALT PRONOUN-TYPE (:INDEX CAT)
              (:DEMO
               "Is this a personal, demonstrative, question or quantified pronoun?")
              (((CAT PERSONAL-PRONOUN) (NP-TYPE PERSONAL-PRONOUN)
                (HEAD ((PRONOUN-TYPE PERSONAL)))
                (SYNTAX
                 ((ALT (:INDEX PERSON) 
                   (((PERSON THIRD))
                    ((PERSON #(UNDER FIRST)) (ANIMATE YES))
                    ((PERSON #(UNDER SECOND)) (ANIMATE YES))))
                  (ALT GENDER (:INDEX GENDER)
                   (((GENDER NEUTER) (ANIMATE NO))
                    ((GENDER MASCULINE) (ANIMATE YES))
                    ((GENDER #(UNDER FEMININE)) (ANIMATE YES))))))
                (SEMANTICS ((DESCRIBER NONE))))
               ((CAT DEMONSTRATIVE-PRONOUN)
                (NP-TYPE DEMONSTRATIVE-PRONOUN)
                (HEAD ((PRONOUN-TYPE DEMONSTRATIVE)))
                (DETERMINER ((DISTANCE NONE)))
                (SYNTAX
                 ((DEFINITE YES) (PERSON THIRD)
                  (DISTANCE ((ALT (FAR #(UNDER NEAR)))))))
                (SEMANTICS ((DESCRIBER NONE))))
               ((CAT RELATIVE-PRONOUN) (NP-TYPE RELATIVE-PRONOUN)
                (DETERMINER ((DISTANCE NONE)))
                (HEAD ((PRONOUN-TYPE RELATIVE)))
                (SYNTAX ((PERSON THIRD))))
               ((CAT QUESTION-PRONOUN) (NP-TYPE QUESTION-PRONOUN)
                (DETERMINER ((DISTANCE NONE)))
                (HEAD ((PRONOUN-TYPE QUESTION)))
                (SYNTAX ((PERSON THIRD)))
                (SEMANTICS ((DESCRIBER NONE))))
               ((CAT QUANTIFIED-PRONOUN) (NP-TYPE QUANTIFIED-PRONOUN)
                (HEAD ((PRONOUN-TYPE QUANTIFIED)))
                (SYNTAX ((PERSON THIRD) (DEFINITE NO)))
                (ALT
                 (((SEMANTICS ((DESCRIBER NONE))))
                  ((SEMANTICS ((DESCRIBER GIVEN)))
                   (PATTERN (HEAD DESCRIBER DOTS))))))))
             (SYNTAX
              ((ALT PRONOUN-CASE
                (:DEMO "Is the pronoun subject, object, possessive ~
                            or reflexive?")
                (((CASE SUBJECTIVE))
                 ((CASE GIVEN)
                  (CASE ((ALT (OBJECTIVE POSSESSIVE REFLEXIVE)))))))))
             (SYNTAX
              ((ALT PARTITIVE-CASE (:INDEX PARTITIVE) 
                (((PARTITIVE NO) (CASE {^ ^ HEAD CASE}))
                 ((PARTITIVE YES) ({^ HEAD CASE} OBJECTIVE)))))))
            ((CAT PROPER) (NP-TYPE PROPER)
             (SYNTAX ((PERSON THIRD) (DEFINITE YES)))
             (ALT PROPER-TYPE (:INDEX CAT)
              (((CAT BASIC-PROPER) (DESCRIBER NONE) (QUALIFIER NONE)
                (CLASSIFIER NONE)
                (ALT BASIC-PROPER-DETERMINER
                 (((DETERMINER NONE) (PATTERN (HEAD)))
                  ((DETERMINER ((HEAD-CAT PROPER)))
                   (PATTERN (DETERMINER HEAD)))))
                (HEAD
                 ((CAT NOUN) (LEX GIVEN) (NUMBER {^ ^ SYNTAX NUMBER})
                  (A-AN {^ ^ SYNTAX A-AN}))))
               ((CAT COMPOUND-PROPER) (CLASSIFIER NONE)
                (HEAD
                 ((ALT COMPOUND-PROPER-CAT
                   (((CAT #(UNDER PERSON-NAME)))
                    ((CAT #(UNDER TEAM-NAME)))))
                  (NUMBER {^ ^ NUMBER})))
                (ANIMATE YES)
                (ALT COMPOUND-PROPER-DETERMINER
                 (((DETERMINER
                    ((HEAD-CAT PROPER)
                     (ALT COMPOUND-PROPER-HEAD-PREMOD
                      ((({^ DESCRIBER} NONE) (HEAD-DESCRIBER NO))
                       ((HEAD-DESCRIBER YES))))))
                   (PATTERN (DETERMINER DESCRIBER HEAD QUALIFIER)))
                  ((DETERMINER NONE)
                   (PATTERN (DESCRIBER HEAD QUALIFIER)))))
                (ALT
                 (((QUALIFIER GIVEN)
                   (QUALIFIER
                    ((CAT CLAUSE) (SYNT-FUNCT QUALIFIER)
                     (RESTRICTIVE ((ALT (NO #(UNDER YES))))))))
                  ((QUALIFIER NONE))))))))))
          (OPT
           ((CARDINAL GIVEN) (DETERMINER ANY)
            (DETERMINER ((CARDINAL {^ ^ CARDINAL})))))
          (OPT
           ((ORDINAL GIVEN) (DETERMINER ANY)
            (DETERMINER ((ORDINAL {^ ^ ORDINAL})))))
          (ALT CARDINAL-NUMBER
           (((CARDINAL ((VALUE GIVEN)))
             (CONTROL
              (AND (NUMBERP (GDP *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ CARDINAL VALUE}
                                  PATH)))
                   (= (GDP *INPUT*
                           (ABSOLUTE-PATH '{^ CARDINAL VALUE} PATH))
                      1)))
             (SYNTAX ((NUMBER SINGULAR))))
            ((CARDINAL ((NUMERAL ((VALUE GIVEN)))))
             (CONTROL
              (AND (NUMBERP (GDP *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ CARDINAL NUMERAL VALUE}
                                  PATH)))
                   (= (GDP *INPUT*
                           (ABSOLUTE-PATH '{^ CARDINAL NUMERAL VALUE}
                                          PATH))
                      1)))
             (SYNTAX ((NUMBER SINGULAR))))
            ((CARDINAL ((VALUE GIVEN)))
             (CONTROL
              (NUMBERP (GDP *INPUT*
                            (ABSOLUTE-PATH '{^ CARDINAL VALUE} PATH))))
             (SYNTAX ((NUMBER PLURAL))))
            ((CARDINAL ((NUMERAL ((VALUE GIVEN)))))
             (CONTROL
              (NUMBERP (GDP *INPUT*
                            (ABSOLUTE-PATH '{^ CARDINAL NUMERAL VALUE}
                                           PATH))))
             (SYNTAX ((NUMBER PLURAL))))
            ((SYNTAX ((NUMBER SINGULAR))))
            ((SYNTAX ((NUMBER #(UNDER DUAL)))))
            ((SYNTAX ((NUMBER #(UNDER PLURAL))))))))))))))
   ((CAT NP-HEAD) (COMPLEX NONE)
    (ALT NP-HEAD
     (((CAT NOUN) (GENERIC-CAT NOUN))
      ((CAT #(UNDER NOUN-COMPOUND)) (PATTERN (CLASSIFIER HEAD))
       (CLASSIFIER
        ((SYNT-FUNCT CLASSIFIER)
         (ALT
          (((CAT NOUN))
           ((CAT VERB)
            (ENDING ((ALT (PRESENT-PARTICIPLE PAST-PARTICIPLE)))))
           ((CAT ADJ)) ((CAT AP)) ((CAT MEASURE)) ((CAT LIST))
           ((CAT NOUN-COMPOUND))))))
       (HEAD
        ((ALT
          (((CAT NOUN) (NUMBER {^ ^ NUMBER}))
           ((CAT NOUN-COMPOUND) (NUMBER {^ ^ NUMBER})))))))
      ((CAT #(UNDER MEASURE))
       (QUANTITY
        ((ALT QUANTITY-TYPE
          (((CAT CARDINAL)) ((CAT ORDINAL)) ((CAT COMPOUND-CARDINAL))
           ((CAT COMPOUND-ORDINAL)) ((CAT FRACTION))))))
       (UNIT ((ALT (((CAT NOUN)) ((CAT NOUN-COMPOUND))))))
       (ALT
        (((QUALIFIER NONE) (PATTERN (QUANTITY UNIT DOTS)))
         ((QUALIFIER ((CAT PP) (SYNT-FUNCT QUALIFIER)))
          (PATTERN (QUANTITY UNIT DOTS QUALIFIER)))))
       (OPT
        ((ALT
          (((QUANTITY
             ((CAT CARDINAL) (VALUE GIVEN)
              (CONTROL
               (AND (NUMBERP (GDP *INPUT*
                                  (ABSOLUTE-PATH '{^ VALUE} PATH)))
                    (/= (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH))
                        1)))))
            (NUMBER PLURAL))
           ((QUANTITY
             ((CAT COMPOUND-CARDINAL) (NUMERAL ((VALUE GIVEN)))
              (CONTROL
               (AND (NUMBERP (GDP *INPUT*
                                  (ABSOLUTE-PATH
                                   '{^ NUMERAL VALUE}
                                   PATH)))
                    (/= (GDP *INPUT*
                             (ABSOLUTE-PATH '{^ NUMERAL VALUE} PATH))
                        1)))))
            (NUMBER PLURAL))))))
       (ALT MEASURE-UNIT-NUMBER
        (((SYNT-FUNCT
           ((ALT NP-FUNCTIONS
             (HEAD #(UNDER SUBJECT) #(UNDER OBJECT) #(UNDER SUBJ-COMP)
              #(UNDER IOBJECT) #(UNDER DATIVE) #(UNDER OBJ-COMP)
              #(UNDER BY-OBJ) #(UNDER PRED-ADJUNCT)
              #(UNDER SENT-ADJUNCT) #(UNDER DISJUNCT)))))
          (UNIT ((NUMBER {^ ^ NUMBER}))))
         ((SYNT-FUNCT #(UNDER CLASSIFIER))
          (UNIT ((NUMBER SINGULAR)))))))
      ((CAT #(UNDER PARTITIVE)) (PATTERN (ALL PART PREP PART-OF))
       (ALT ALL-PARTITIVE (:INDEX ALL)
        (((ALL NONE) (TOTAL NONE))
         ((TOTAL +) (ALL ((CAT PHRASE) (LEX "all"))))))
       (PREP ((CAT PREP) (OPT ((LEX "of")))))
       (PART
        ((ALT PART-CAT (:INDEX CAT)
          (((CAT CARDINAL)) ((CAT COMPOUND-CARDINAL)) ((CAT ORDINAL))
           ((CAT COMPOUND-ORDINAL))
           ((CAT COMMON)
            (ALT
             (((HEAD GIVEN)) ((LEX GIVEN))
              ((HEAD ((LEX {^ ^ ^ PART-OF HEAD LEX}) (GAP YES)))))))
           ((CAT MEASURE)) ((CAT FRACTION))))))
       (PART-OF
        ((ALT PART-OF-CAT (:INDEX CAT)
          (((CAT COMMON)) ((CAT MEASURE))))))
       (SYNT-FUNCT
        ((ALT NP-FUNCTIONS
          (HEAD #(UNDER SUBJECT) #(UNDER OBJECT) #(UNDER SUBJ-COMP)
           #(UNDER IOBJECT) #(UNDER DATIVE) #(UNDER OBJ-COMP)
           #(UNDER BY-OBJ) #(UNDER PRED-ADJUNCT) #(UNDER SENT-ADJUNCT)
           #(UNDER DISJUNCT)))))
       (OPT
        ((TOTAL #(UNDER +))
         (PART
          ((VALUE GIVEN)
           (CONTROL
            (AND (NUMBERP (GDP *INPUT*
                               (ABSOLUTE-PATH '{^ VALUE} PATH)))
                 (/= (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH))
                     1)))))
         (PART-OF
          ((CAT ((ALT (#(UNDER COMMON) #(UNDER MEASURE)))))
           (NUMBER PLURAL))))))
      ((CAT #(UNDER PERSON-NAME))
       (PATTERN
        (TITLE FIRST-NAME MIDDLE-NAME NICKNAME LAST-NAME DYNASTY))
       (ALT PERSON-NAME-SYNT-FUNCT
        (((SYNT-FUNCT #(UNDER HEAD))) ((SYNT-FUNCT NONE))))
       (ALT PERSON-NAME-DYNASTY
        (((DYNASTY GIVEN) (DYNASTY ((FEATURE {^ ^ FEATURE})))
          (DYNASTY
           ((ALT
             (((CAT #(UNDER ORDINAL)) (DIGIT ROMAN))
              ((FATHER NO) (CAT PHRASE) (LEX "Jr."))
              ((FATHER YES) (CAT PHRASE) (LEX "Sr.")))))))
         ((DYNASTY NONE))))
       (ALT PERSON-NAME-PATTERN
        (((NICKNAME NONE) (MIDDLE-NAME NONE)
          (OPT
           ((TITLE
             ((ALT
               (((LEX GIVEN) (CAT PHRASE)) ((CAT #(UNDER LIST)))))))))
          (ALT
           (((LAST-NAME
              ((LEX GIVEN) (CAT NOUN) (FEATURE {^ ^ FEATURE})))
             (OPT ((FIRST-NAME ((LEX GIVEN) (CAT NOUN))))))
            ((LAST-NAME ((GAP YES)))
             (OPT ((FIRST-NAME ((LEX GIVEN) (CAT NOUN))))))
            ((FIRST-NAME
              ((LEX GIVEN) (CAT NOUN) (FEATURE {^ ^ FEATURE})))))))
         ((NICKNAME ((LEX GIVEN) (CAT NOUN))) (MIDDLE-NAME NONE)
          (DYNASTY NONE) (TITLE NONE)
          (OPT ((FIRST-NAME ((LEX GIVEN) (CAT NOUN)))))
          (ALT
           (((LAST-NAME
              ((LEX GIVEN) (CAT NOUN) (FEATURE {^ ^ FEATURE}))))
            ((LAST-NAME ((GAP YES))))
            ((FIRST-NAME NONE) (NICKNAME ((FEATURE {^ ^ FEATURE})))))))
         ((MIDDLE-NAME ((LEX GIVEN) (CAT NOUN)))
          (FIRST-NAME ((LEX GIVEN) (CAT NOUN)))
          (LAST-NAME ((LEX GIVEN) (CAT NOUN) (FEATURE {^ ^ FEATURE})))
          (NICKNAME NONE)
          (OPT
           ((TITLE
             ((ALT
               (((LEX GIVEN) (CAT PHRASE))
                ((CAT #(UNDER LIST)) (COMMON ((CAT PHRASE))))))))))))))
      ((CAT #(UNDER TEAM-NAME)) (PATTERN (HOME FRANCHISE))
       (ALT (((SYNT-FUNCT #(UNDER HEAD))) ((SYNT-FUNCT NONE))))
       (ALT
        (((FRANCHISE GIVEN)
          (FRANCHISE
           ((CAT NOUN) (NUMBER {^ ^ NUMBER}) (FEATURE {^ ^ FEATURE})))
          ({^ DETERMINER} ANY)
          (ALT (((HOME GIVEN) (HOME ((CAT NOUN)))) ((HOME NONE)))))
         ((HOME GIVEN)
          (HOME ((CAT NOUN) (FEATURE {^ ^ FEATURE}))))))))))
   ((CAT SIMPLE-AP) (COMPLEX NONE) (GENERIC-CAT AP)
    (HEAD
     ((CAT ADJ) (CONCEPT {^ ^ CONCEPT}) (POLARITY {^ ^ POLARITY})
      (COMPARATIVE {^ ^ COMPARATIVE}) (SUPERLATIVE {^ ^ SUPERLATIVE})
      (INFLECTED {^ ^ INFLECTED}) (LEX {^ ^ LEX})))
    (ALT
     (((COMPARATIVE NO) (SUPERLATIVE NO))
      ((COMPARATIVE YES) (SUPERLATIVE NO)
       (ALT
        (((INFLECTED NO) (INTENSIFIER ((CAT PHRASE) (LEX "more"))))
         ((INFLECTED YES)))))
      ((SUPERLATIVE YES) (COMPARATIVE NO)
       (ALT
        (((INFLECTED NO) (INTENSIFIER ((CAT PHRASE) (LEX "most"))))
         ((INFLECTED YES)))))))
    (ALT
     (((CLASSIFIER NONE))
      ((CLASSIFIER GIVEN) (SUPERLATIVE NO)
       (CLASSIFIER
        ((CAT ((ALT (ADJ #(UNDER NP-HEAD)))))
         (SYNT-FUNCT CLASSIFIER))))))
    (ALT
     (((QUALIFIER NONE))
      ((QUALIFIER GIVEN)
       (QUALIFIER
        ((ALT ADJ-QUALIFIER-CAT
          (((CAT PP))
           ((CAT CLAUSE)
            (MOOD
             ((ALT
               (PRESENT-PARTICIPLE TO-INFINITIVE
                BOUND-NOMINAL-DECLARATIVE))))))))))))
    (ALT (((MODIFIER NONE)) ((MODIFIER GIVEN) (MODIFIER ((CAT ADV))))))
    (PATTERN (MODIFIER CLASSIFIER INTENSIFIER HEAD QUALIFIER)))
   ((CAT SIMPLE-PP) (COMPLEX NONE) (GENERIC-CAT PP) (PATTERN (PREP NP))
    (PREP ((CAT PREP) (LEX GIVEN)))
    (NP
     ((ALT
       (((CAT ((ALT (NP #(UNDER DATE))))) (CASE OBJECTIVE))
        ((CAT #(UNDER DATE)))
        ((CAT #(UNDER CLAUSE)) (MOOD PRESENT-PARTICIPLE)))))))
   ((CAT DET) (PATTERN (DOTS DET DOTS DEICTIC2 ORDINAL DOTS))
    (CSET ((- DEICTIC2 ORDINAL CARDINAL QUANTIFIER))) (COMPLEX NONE)
    (GENERIC-CAT DET)
    (ALT QUANTITATIVE (:INDEX QUANTITATIVE)
     (((QUANTITATIVE NO) (EXACT NONE) (ORIENTATION NONE)
       (COMPARATIVE NONE) (SUPERLATIVE NONE) (EVALUATIVE NONE)
       (QUANTIFIER NONE) (CARDINAL NONE))
      ((QUANTITATIVE YES)
       (ALT QUANT-YES (:INDEX EXACT)
        (((EXACT YES) (CARDINAL GIVEN) (QUANTIFIER NONE))
         ((EXACT NO) (CARDINAL NONE) (QUANTIFIER ((CAT PHRASE)))))))))
    (ALT PRE-DET-TOTAL (:INDEX TOTAL)
     (((TOTAL #(UNDER +)) (ALT (((NUMBER PLURAL)) ((COUNTABLE NO))))
       (TOTAL-REALIZED PRE-DET) (PRE-DET ((TYPE TOTAL))))
      ((TOTAL #(UNDER +)) (NUMBER SINGULAR) (COUNTABLE YES)
       (TOTAL-REALIZED DET))
      ((TOTAL #(UNDER -)) (TOTAL-REALIZED DET) (PRE-DET NONE))
      ((TOTAL NONE) (TOTAL-REALIZED NONE))))
    (ALT PRE-DET
     (((PRE-DET NONE))
      ((PRE-DET GIVEN)
       (ALT PRE-DET1 (:INDEX (PRE-DET TYPE))
        (((PRE-DET ((TYPE TOTAL))) (CSET ((- PRE-DET OF)))
          (PRE-DET ((CAT ARTICLE)))
          (ALT
           (((NUMBER #(UNDER DUAL)) (COUNTABLE YES) (QUANTIFIER NONE)
             (PRE-DET ((LEX "both"))))
            ((NUMBER PLURAL) (COUNTABLE YES) (PRE-DET ((LEX "all"))))
            ((NUMBER SINGULAR) (COUNTABLE YES) (PRE-DET ((LEX "all")))
             (DEFINITE YES))
            ((COUNTABLE NO) (PRE-DET ((LEX "all"))))))
          (ALT PRE-DET-TOTAL-POSITION
           (((HEAD-CAT PRONOUN) (ORDINAL NONE) (CARDINAL NONE)
             (ALT PRE-DET-POST-HEAD (:INDEX PARTITIVE)
              (((PATTERN (DET DOTS)) (PARTITIVE NO)
                ({^ PATTERN}
                 (DETERMINER HEAD {^ DETERMINER PRE-DET} DOTS)))
               ((OF ((CAT PREP) (LEX "of"))) (PARTITIVE YES)
                (CSET ((- OF))) (PATTERN (PRE-DET OF DET DOTS))
                (DEICTIC2 NONE)))))
            ((HEAD-CAT ((ALT (COMMON PROPER))))
             (ALT
              (((ALT
                 (((QUANTIFIER GIVEN)) ((CARDINAL GIVEN))
                  ((PARTITIVE #(UNDER YES)))))
                (OF ((CAT PREP) (LEX "of"))) (PARTITIVE YES)
                (CSET ((- OF))) (PATTERN (PRE-DET OF DET DOTS)))
               ((QUANTIFIER NONE) (CARDINAL NONE)
                (PATTERN (PRE-DET DET DOTS)))))))))
         ((PRE-DET ((TYPE MULTIPLIER)))
          (PATTERN (PRE-DET DOTS DET DOTS))
          (ALT
           (((COUNTABLE YES) (NUMBER PLURAL)) ((COUNTABLE NO))
            ((COUNTABLE YES) (NUMBER SINGULAR)
             (HEAD-DENOTATION QUANTITY))))
          (DEFINITE YES)
          (ALT
           (((PRE-DET ((VALUE 1) (CAT PHRASE) (LEX "once"))))
            ((PRE-DET
              ((VALUE 2) (CAT PHRASE)
               (LEX ((RALT ("double" "twice")))))))
            ((PRE-DET
              ((CONTROL
                (NUMBERP (GDP *INPUT*
                              (ABSOLUTE-PATH '{^ VALUE} PATH))))))
             (TIMES ((CAT PHRASE) (LEX "times")))
             (PRE-DET ((CAT CARDINAL))) (CSET ((- TIMES)))
             (PATTERN (PRE-DET TIMES DET DOTS))))))
         ((PRE-DET ((TYPE FRACTION) (CAT FRACTION)))
          (ALT PRE-DET-FRACTION
           (((PARTITIVE YES) (OF ((CAT PREP) (LEX "of")))
             (CSET ((- OF))) (PATTERN (PRE-DET OF DET DOTS)))
            ((PARTITIVE NO) (PATTERN (PRE-DET DET DOTS)))))))))))
    (ALT DEICTIC2
     (((STATUS NONE) (DEICTIC2 NONE))
      ((CONTROL
        (STRINGP (GDP *INPUT* (ABSOLUTE-PATH '{^ STATUS} PATH))))
       (DEICTIC2 ((CAT ADJ) (LEX {^ ^ STATUS}))))
      ((STATUS GIVEN)
       (DEICTIC2
        ((CAT ADJ) (TYPE {^ ^ STATUS})
         (ALT
          (((LEX GIVEN))
           ((TYPE SAME) (LEX ((RALT ("same" "identical")))))
           ((TYPE DIFFERENT) (LEX ((RALT ("other" "different")))))
           ((TYPE MENTIONED)
            (LEX ((RALT ("given" "above" "aforementioned")))))
           ((TYPE SPECIFIC)
            (LEX
             ((RALT
               ("particular" "certain" "specific" "original"
                "special")))))
           ((TYPE USUAL)
            (LEX
             ((RALT
               ("usual" "well-known" "normal" "typical" "habitual"
                "expected")))))
           ((TYPE ENTIRE)
            (LEX ((RALT ("entire" "complete" "whole"))))))))))))
    (ALT ORDINAL
     (((ORDINAL NONE))
      ((ORDINAL GIVEN)
       (ORDINAL ((CAT ((ALT (ORDINAL COMPOUND-ORDINAL))))))
       (DEFINITE YES)
       (ALT
        (((ORDINAL ((VALUE ((ALT (1 + LAST <>)))))) (NUMBER PLURAL)
          (COUNTABLE YES))
         ((CARDINAL NONE) (QUANTIFIER NONE) (NUMBER SINGULAR)
          (COUNTABLE YES)))))))
    (ALT CARDINAL-QUANTIFIER
     (((CARDINAL NONE))
      ((CARDINAL GIVEN) (QUANTIFIER NONE)
       (PATTERN (DOTS DET DOTS CARDINAL))
       (CARDINAL ((CAT ((ALT (CARDINAL COMPOUND-CARDINAL)))))))))
    (ALT QUANTIFIER
     (((QUANTIFIER NONE))
      ((QUANTIFIER ANY) (CARDINAL NONE)
       (QUANTIFIER
        ((CAT PHRASE) (COUNTABLE {^ ^ COUNTABLE})
         (ORIENTATION {^ ^ ORIENTATION}) (DEGREE {^ ^ DEGREE})
         (PARTITIVE {^ ^ PARTITIVE}) (COMPARATIVE {^ ^ COMPARATIVE})
         (SUPERLATIVE {^ ^ SUPERLATIVE}) (EVALUATIVE {^ ^ EVALUATIVE})
         (EVALUATION {^ ^ EVALUATION})))
       (ALT QUANTIFIER1 (:INDEX COUNTABLE) (:ORDER :RANDOM)
        (((COUNTABLE YES) (NUMBER PLURAL)
          (QUANTIFIER
           ((ALT QUANT-COUNT-PLURAL (:INDEX ORIENTATION)
             (((ORIENTATION +)
               (ALT QUANT-COUNT-PLURAL-POS (:INDEX SYSTEM)
                (((SYSTEM CLOSED)
                  (ALT QUANT-CPPOS-EVAL (:INDEX EVALUATIVE)
                   (((EVALUATIVE NO) (EVALUATION NONE)
                     (ALT QUANT-CPPOS-COMP (:INDEX COMPARATIVE)
                      (((COMPARATIVE NO) (SUPERLATIVE NO)
                        (ALT
                         ((({^ DEFINITE} YES) (DEGREE #(UNDER +))
                           (LEX ((RALT ("many" "several")))))
                          (({^ DEFINITE} NO) ({^ FULL-QUANTIFIER} YES)
                           (ALT QUANT-CPPOS-DEGREE (:INDEX DEGREE)
                            (((DEGREE #(UNDER +))
                              (LEX
                               ((RALT
                                 ("a great many" "a good many")))))
                             ((DEGREE #(UNDER -)) (LEX "a few")))))
                          (({^ DEFINITE} NO)
                           ({^ FULL-QUANTIFIER} INDEF)
                           (DEGREE #(UNDER +))
                           (LEX ((RALT ("many" "several"))))))))
                       ((COMPARATIVE YES) (SUPERLATIVE NO)
                        ({^ PRE-DET} NONE) ({^ DISTANCE} NONE)
                        ({^ FULL-QUANTIFIER} INDEF) (LEX "more"))
                       ((SUPERLATIVE YES) (COMPARATIVE NO) (DEGREE +)
                        ({^ PRE-DET} NONE) ({^ DISTANCE} NONE)
                        ({^ FULL-QUANTIFIER} INDEF) (LEX "most")))))
                    ((EVALUATIVE #(UNDER YES))
                     (ALT QUANT-CPPOS-EVAL-DIR (:INDEX EVALUATION)
                      (((EVALUATION +) ({^ DEFINITE} NO)
                        ({^ FULL-QUANTIFIER} YES) (LEX "enough"))
                       ((EVALUATION -) (DEGREE +)
                        ({^ FULL-QUANTIFIER} INDEF)
                        (LEX "too many")))))))
                  (ALT QUANT-PARTITIVE (:INDEX PARTITIVE)
                   (((PARTITIVE YES) ({^ HEAD-CAT} PRONOUN)
                     ({^ INTERROGATIVE} NO) ({^ PRE-DET} NONE)
                     (PATTERN (QUANT-HEAD OF))
                     (QUANT-HEAD ((LEX {^ ^ LEX}) (CAT ARTICLE)))
                     (OF ((CAT PREP) (LEX "of")))
                     (CSET ((- QUANT-HEAD OF))))
                    ((PARTITIVE NO)
                     ({^ HEAD-CAT} ((ALT (COMMON PROPER))))))))
                 ((SYSTEM OPEN) (PARTITIVE YES) (INTERROGATIVE NO)
                  (EVALUATIVE NO) (EVALUATION NONE) (SUPERLATIVE NO)
                  (COMPARATIVE NO) (DEGREE +)
                  (PATTERN (QUANT-MOD QUANT-HEAD OF))
                  (CSET ((- QUANT-MOD QUANT-HEAD OF)))
                  (QUANT-HEAD
                   ((CAT NOUN) (LEX ((ALT (GIVEN "number"))))))
                  (QUANT-MOD
                   ((CAT ADJ)
                    (LEX
                     ((ALT
                       (GIVEN ((RALT ("large" "great" "good")))))))))
                  ({^ HEAD-CASE} OBJECTIVE)
                  (OF ((CAT PREP) (LEX "of")))))))
              ((ORIENTATION #(UNDER -))
               (ALT QUANT-COUNT-PLURAL-NEG (:INDEX SYSTEM)
                (((SYSTEM CLOSED)
                  (ALT QUANT-CPNEG-EVAL (:INDEX EVALUATIVE)
                   (((EVALUATIVE NO) (EVALUATION NONE)
                     (ALT QUANT-CPNEG-COMP (:INDEX COMPARATIVE)
                      (((COMPARATIVE NO) (SUPERLATIVE NO)
                        ({^ FULL-QUANTIFIER} INDEF) (LEX "few"))
                       ((COMPARATIVE YES) (SUPERLATIVE NO)
                        ({^ PRE-DET} NONE) ({^ DISTANCE} NONE)
                        ({^ FULL-QUANTIFIER} INDEF) (LEX "fewer"))
                       ((SUPERLATIVE YES) (COMPARATIVE NO)
                        ({^ PRE-DET} NONE) ({^ DEFINITE} YES)
                        ({^ DISTANCE} NONE) (LEX "fewest")))))
                    ((EVALUATIVE #(UNDER YES))
                     (ALT QUANT-CPNEG-EVAL-DIR (:INDEX EVALUATION)
                      (((EVALUATION +) ({^ DEFINITE} NO)
                        ({^ FULL-QUANTIFIER} YES) (LEX "enough"))
                       ((EVALUATION -) ({^ FULL-QUANTIFIER} INDEF)
                        (LEX "too few")))))))
                  (ALT QUANT-PARTITIVE (:INDEX PARTITIVE)
                   (((PARTITIVE YES) ({^ HEAD-CAT} PRONOUN)
                     ({^ INTERROGATIVE} NO) ({^ PRE-DET} NONE)
                     (PATTERN (QUANT-HEAD OF))
                     (QUANT-HEAD ((LEX {^ ^ LEX}) (CAT ARTICLE)))
                     (OF ((CAT PREP) (LEX "of")))
                     (CSET ((- QUANT-HEAD OF))))
                    ((PARTITIVE NO)
                     ({^ HEAD-CAT} ((ALT (COMMON PROPER))))))))
                 ((SYSTEM OPEN) (EVALUATIVE NO) (EVALUATION NONE)
                  (SUPERLATIVE NO) (COMPARATIVE NO)
                  (PATTERN (QUANT-MOD QUANT-HEAD OF))
                  (CSET ((- QUANT-MOD QUANT-HEAD OF)))
                  (QUANT-HEAD ((CAT NOUN) (LEX "number")))
                  (QUANT-MOD ((CAT ADJ)))
                  (ALT
                   (((DEGREE NONE) (QUANT-MOD ((LEX "small"))))
                    ((DEGREE #(UNDER +)) (QUANT-MOD ((LEX "tiny"))))
                    ((QUANT-MOD ((LEX GIVEN))))))
                  (OF ((CAT PREP) (LEX "of"))))))))))))
         ((COUNTABLE #(UNDER NO))
          (QUANTIFIER
           ((ALT QUANT-MASS (:INDEX SYSTEM)
             (((SYSTEM CLOSED)
               (ALT QUANT-MASS-CLOSED-EVAL (:INDEX EVALUATIVE)
                (((EVALUATIVE NO) (EVALUATION NONE)
                  (ALT QUANT-MASS-CLOSED-COMP (:INDEX COMPARATIVE)
                   (((COMPARATIVE NO) (SUPERLATIVE NO)
                     ({^ ORDINAL} NONE)
                     (ALT QUANT-MASS-CLOSED1 (:INDEX ORIENTATION)
                      (((ORIENTATION +) ({^ DEFINITE} NO)
                        ({^ FULL-QUANTIFIER} YES)
                        (ALT QUANT-MASS+ (:INDEX DEGREE)
                         (((DEGREE NONE) (LEX "some"))
                          ((DEGREE #(UNDER +)) (LEX "much"))
                          ((DEGREE #(UNDER -)) (LEX "a little")))))
                       ((ORIENTATION #(UNDER -))
                        ({^ FULL-QUANTIFIER} INDEF) (LEX "little")))))
                    ((COMPARATIVE YES) (SUPERLATIVE NO)
                     ({^ PRE-DET} NONE) ({^ ORDINAL} NONE)
                     ({^ DEFINITE} NO)
                     (ALT QUANT-MASS-CLOSED2 (:INDEX ORIENTATION)
                      (((ORIENTATION +) ({^ FULL-QUANTIFIER} INDEF)
                        (LEX "more"))
                       ((ORIENTATION #(UNDER -))
                        ({^ FULL-QUANTIFIER} INDEF) (LEX "less")))))
                    ((SUPERLATIVE YES) (COMPARATIVE NO)
                     ({^ PRE-DET} NONE) ({^ ORDINAL} NONE)
                     ({^ FULL-QUANTIFIER} INDEF) (DEGREE +)
                     (ALT QUANT-MASS-CLOSED3 (:INDEX ORIENTATION)
                      (((ORIENTATION +) (LEX "most"))
                       ((ORIENTATION #(UNDER -)) (LEX "least"))))))))
                 ((EVALUATIVE #(UNDER YES))
                  (ALT QUANT-MASS-EVAL-DIR (:INDEX EVALUATION)
                   (((EVALUATION +) ({^ FULL-QUANTIFIER} YES)
                     (LEX "enough"))
                    ((EVALUATION -)
                     (ALT QUANT-MASS-EVAL-NEG (:INDEX ORIENTATION)
                      (((ORIENTATION +) ({^ FULL-QUANTIFIER} INDEF)
                        (LEX "too much"))
                       ((ORIENTATION -) ({^ FULL-QUANTIFIER} INDEF)
                        (LEX "too little"))))))))))
               (ALT QUANT-PARTITIVE (:INDEX PARTITIVE)
                (((PARTITIVE YES) ({^ HEAD-CAT} PRONOUN)
                  ({^ INTERROGATIVE} NO) ({^ PRE-DET} NONE)
                  (PATTERN (QUANT-HEAD OF))
                  (QUANT-HEAD ((LEX {^ ^ LEX}) (CAT ARTICLE)))
                  (OF ((CAT PREP) (LEX "of")))
                  (CSET ((- QUANT-HEAD OF))))
                 ((PARTITIVE NO)
                  ({^ HEAD-CAT} ((ALT (COMMON PROPER))))))))
              ((SYSTEM OPEN) (EVALUATIVE NO) (EVALUATION NONE)
               (SUPERLATIVE NO) (COMPARATIVE NO) (DEGREE +)
               ({^ PARTITIVE} YES) (OF ((CAT PREP) (LEX "of")))
               (PATTERN (QUANT-MOD QUANT-HEAD OF))
               (CSET ((- QUANT-MOD QUANT-HEAD OF)))
               (ALT QUANT-MASS-OPEN (:INDEX ORIENTATION)
                (((ORIENTATION +) ({^ FULL-QUANTIFIER} YES)
                  (QUANT-HEAD ((CAT NOUN) (LEX "deal")))
                  ({^ DEFINITE} NO)
                  (QUANT-MOD
                   ((CAT ADJ)
                    (LEX
                     ((ALT (GIVEN ((RALT ("a great" "a good"))))))))))
                 ((QUANT-HEAD
                   ((CAT NOUN) (LEX ((RALT ("quantity" "amount"))))))
                  (ALT QUANT-MASS-OPEN-PARTITIVE (:INDEX ORIENTATION)
                   (((ORIENTATION +)
                     (QUANT-MOD
                      ((CAT ADJ)
                       (LEX
                        ((ALT
                          (GIVEN
                           ((RALT ("large" "great" "good"))))))))))
                    ((ORIENTATION #(UNDER -))
                     (QUANT-MOD ((CAT ADJ) (LEX "small")))))))))))))))
         ((DEFINITE NO)
          (ALT (((NUMBER PLURAL)) ((COUNTABLE #(UNDER NO)))))
          (PRE-DET NONE) (ORDINAL NONE) (EVALUATIVE NO)
          (EVALUATION NONE) (PARTITIVE YES) (DEGREE #(UNDER +))
          (ORIENTATION +) (FULL-QUANTIFIER YES)
          (QUANTIFIER
           ((SYSTEM OPEN) (ORIENTATION +) (PATTERN (QUANT-HEAD OF))
            (CSET ((- QUANT-HEAD OF)))
            (QUANT-HEAD
             ((CAT PHRASE) (LEX ((RALT ("a lot" "lots" "plenty"))))))
            (OF ((CAT PREP) (LEX "of"))))))))
       (PATTERN (DOTS DET DOTS QUANTIFIER)))))
    (ALT DET-TYPE (:INDEX CAT)
     (:DEMO
      "Is this a demonstrative, possessive or article determiner?")
     (((CAT ARTICLE-DET)
       (ALT (((TOTAL NONE)) ((TOTAL-REALIZED #(UNDER PRE-DET)))))
       (SELECTIVE NONE) (DISTANCE NONE) (INTERROGATIVE NO)
       (POSSESSIVE NO) (DET ((CAT ARTICLE)))
       (ALT ARTICLE-DET (:DEMO "Choose between A, THE and nothing")
        (((DEFINITE YES)
          (ALT ARTICLE-DET-DEFINITE
           (((HEAD-DENOTATION #(UNDER ZERO-ARTICLE-THING))
             (DET ((LEX ""))))
            ((HEAD-CAT PROPER)
             (ALT NUMBER-PROPER (:INDEX NUMBER)
              (((NUMBER SINGULAR)
                (ALT ARTICLE-DET-DESCRIBER
                 (((ALT HEAD-DESCRIBER
                    (((HEAD-DESCRIBER #(UNDER YES))
                      (DET ((LEX "the"))))
                     ((DET ((LEX ""))))))))))
               ((NUMBER PLURAL)
                (FULL-QUANTIFIER ((ALT (NONE #(UNDER INDEF)))))
                (DET ((LEX "the")))))))
            ((HEAD-CAT PRONOUN)
             (ALT
              (((QUANTIFIER GIVEN)
                (FULL-QUANTIFIER ((ALT (NONE #(UNDER INDEF)))))
                (DET ((LEX "the"))))
               ((QUANTIFIER NONE) (DET ((LEX ""))))
               ((QUANTIFIER GIVEN) (FULL-QUANTIFIER #(UNDER YES))
                (DET ((LEX "")))))))
            ((COUNTABLE #(UNDER NO))
             (ALT
              (((PRE-DET ((TYPE #(UNDER MULTIPLIER))))
                (DET ((LEX "the"))))
               ((PRE-DET ((TYPE #(UNDER FRACTION))))
                (DET ((LEX "the"))))
               ((DET ((LEX "")))))))
            ((HEAD-CAT COMMON) (COUNTABLE YES)
             (HEAD-DENOTATION ARTICLE-THING)
             (FULL-QUANTIFIER ((ALT (NONE #(UNDER INDEF)))))
             (DET ((LEX "the"))))
            ((FULL-QUANTIFIER #(UNDER YES)) (DET ((LEX "")))))))
         ((DEFINITE #(UNDER NO)) (COUNTABLE YES)
          (ALT ARTICLE-DET-INDEFINITE
           (((FULL-QUANTIFIER ((ALT (#(UNDER YES) #(UNDER INDEF)))))
             (DET ((LEX ""))))
            ((NUMBER SINGULAR) (FULL-QUANTIFIER NONE) (CARDINAL NONE)
             (DET ((LEX "a"))))
            ((PARTITIVE #(UNDER YES)) (FULL-QUANTIFIER NONE)
             (CARDINAL NONE) (DET ((LEX "a"))))
            ((CARDINAL GIVEN) (NUMBER SINGULAR) (DET ((LEX ""))))
            ((NUMBER #(UNDER PLURAL)) (PARTITIVE NO)
             (DET ((LEX "")))))))
         ((COUNTABLE #(UNDER NO)) (DEFINITE NO)
          (ALT PARTITIVE-MASS (:INDEX PARTITIVE)
           (((PARTITIVE #(UNDER YES)) (FULL-QUANTIFIER NONE)
             (ALT
              (((HEAD-CAT ((ALT (COMMON PROPER)))))
               ((HEAD-CAT PRONOUN) (QUANTIFIER GIVEN))))
             (DET ((LEX "a"))))
            ((FULL-QUANTIFIER ((ALT (#(UNDER YES) #(UNDER INDEF)))))
             (DET ((LEX ""))))
            ((PARTITIVE NO) (DET ((LEX ""))))))))))
      ((CAT POSSESSIVE-DET) (POSSESSIVE #(UNDER YES)) (DEFINITE YES)
       (TOTAL NONE) (SELECTIVE NONE) (INTERROGATIVE NO) (DISTANCE NONE)
       (REFERENCE SPECIFIC) (POSSESSOR {^ DET})
       (ALT POSSESSIVE-DET
        (((POSSESSOR ((CAT #(UNDER RELATIVE-PRONOUN))))
          (CSET ((- POSSESSOR DET))) (POSSESSOR ((LEX "whose"))))
         ((CSET ((- POSSESSOR DET)))
          (POSSESSOR
           ((CAT #(UNDER PRONOUN))
            (ALT (:INDEX PERSON)
             (((PERSON #(UNDER FIRST))
               (ALT (:INDEX NUMBER)
                (((NUMBER SINGULAR) (LEX "my"))
                 ((NUMBER PLURAL) (LEX "our")))))
              ((PERSON #(UNDER SECOND)) (LEX "your"))
              ((PERSON THIRD)
               (ALT POSS-PRON-NUM (:INDEX NUMBER)
                (((NUMBER SINGULAR)
                  (ALT (:INDEX GENDER)
                   (((GENDER #(UNDER MASCULINE)) (LEX "his"))
                    ((GENDER #(UNDER FEMININE)) (LEX "her"))
                    ((GENDER NEUTER) (LEX "its")))))
                 ((NUMBER #(UNDER PLURAL)) (LEX "their"))))))))))
         ((POSSESSOR
           ((CAT ((ALT (COMMON PROPER))))
            (PUNCTUATION ((AFTER "*apostrophe*")))
            (SYNTAX ((CASE POSSESSIVE)))))))))
      ((CAT QUESTION-DET) (INTERROGATIVE #(UNDER YES)) (TOTAL NONE)
       (DISTANCE NONE)
       (ALT QUESTION-DET (:INDEX POSSESSIVE)
        (((POSSESSIVE NO) (SELECTIVE YES)
          (DET ((CAT ARTICLE) (LEX "which"))))
         ((POSSESSIVE NO) (SELECTIVE NO)
          (DET ((CAT ARTICLE) (LEX "what"))))
         ((POSSESSIVE YES) (DEFINITE YES)
          (ALT
           (((POSSESSOR NONE)) ((POSSESSOR ((CAT #(UNDER PRONOUN)))))))
          (CSET ((- POSSESSOR))) (DET ((CAT ARTICLE) (LEX "whose"))))
         ((POSSESSIVE YES) (DEFINITE YES) (POSSESSOR GIVEN)
          (DET {^ POSSESSOR})
          (POSSESSOR
           ((CAT ((ALT (COMMON PROPER)))) (SYNTAX ((CASE POSSESSIVE)))
            (PUNCTUATION ((AFTER "*apostrophe*")))
            (CSET ((- DETERMINER)))
            (DETERMINER
             ((DET ((LEX "which") (CAT ARTICLE))) (PATTERN (DET DOTS))
              (POSSESSIVE NO) (INTERROGATIVE YES)
              (SELECTIVE YES)))))))))
      ((CAT DEMONSTRATIVE-DET) (DEFINITE YES) (TOTAL NONE)
       (SELECTIVE NONE) (INTERROGATIVE NO) (POSSESSIVE NO)
       (DISTANCE GIVEN) (REFERENCE SPECIFIC) (DET ((CAT ARTICLE)))
       (ALT DEMONSTRATIVE-DET (:INDEX DISTANCE)
        (:DEMO "Is this a reference to a near or to a far object?")
        (((DISTANCE NEAR)
          (ALT (:INDEX NUMBER)
           (((NUMBER SINGULAR) (DET ((LEX "this"))))
            ((PARTITIVE #(UNDER YES)) (DET ((LEX "this"))))
            ((NUMBER PLURAL) (PARTITIVE NO) (DET ((LEX "these")))))))
         ((DISTANCE #(UNDER FAR))
          (ALT (:INDEX NUMBER)
           (((NUMBER SINGULAR) (DET ((LEX "that"))))
            ((PARTITIVE #(UNDER YES)) (DET ((LEX "that"))))
            ((NUMBER PLURAL) (PARTITIVE NO)
             (DET ((LEX "those"))))))))))
      ((CAT QUANTIFIER-DET) (INTERROGATIVE NO) (DISTANCE NONE)
       (POSSESSIVE NO) (DEFINITE NO) (REFERENCE NON-SPECIFIC)
       (DET ((CAT ARTICLE)))
       (ALT QUANTIFIER-DET (:INDEX TOTAL)
        (((TOTAL +) (TOTAL-REALIZED DET) (COUNTABLE YES)
          (ALT QUANT-TOTAL-NUMBER+ (:INDEX NUMBER)
           (((NUMBER SINGULAR) (REFERENCE-NUMBER PLURAL)
             (DET ((LEX ((ALT ("each" "every")))))))
            ((NUMBER #(UNDER DUAL)) (QUANTIFIER NONE)
             (DET ((LEX "both"))))
            ((NUMBER PLURAL) (DET ((LEX "all")))))))
         ((TOTAL #(UNDER -)) (TOTAL-REALIZED DET)
          (ALT QUANT-TOTAL-NUMBER- (:INDEX NUMBER)
           (((REFERENCE-NUMBER #(UNDER DUAL)) (NUMBER SINGULAR)
             (DET ((LEX "neither"))))
            ((NUMBER SINGULAR) (DET ((LEX "no"))))
            ((NUMBER PLURAL) (DET ((LEX "no")))))))
         ((TOTAL GIVEN) (TOTAL-REALIZED PRE-DET) (DET ((LEX ""))))
         ((TOTAL NONE)
          (ALT QUANT-PARTIAL (:INDEX SELECTIVE)
           (((SELECTIVE YES) (REFERENCE-NUMBER PLURAL) (COUNTABLE YES)
             (ALT QUANT-PARTIAL-SEL (:INDEX REFERENCE-NUMBER)
              (((NUMBER SINGULAR) (REFERENCE-NUMBER #(UNDER DUAL))
                (COUNTABLE YES) (DET ((LEX "either"))))
               ((NUMBER SINGULAR) (DET ((LEX "one"))))
               ((REFERENCE-NUMBER PLURAL)
                (DET ((LEX ((ALT ("some" "any"))))))))))
            ((SELECTIVE NO)
             (ALT QUANT-PARTIAL-NON-SEL (:INDEX COUNTABLE)
              (((COUNTABLE YES) (NUMBER PLURAL)
                (EVALUATIVE #(UNDER YES)) (DET ((LEX "enough"))))
               ((COUNTABLE YES) (NUMBER SINGULAR)
                (FULL-QUANTIFIER NONE)
                (HEAD-CAT ((ALT (COMMON PROPER)))) (PARTITIVE NO)
                (DET ((LEX "a"))))
               ((COUNTABLE #(UNDER NO)) (EVALUATIVE #(UNDER YES))
                (DET ((LEX "enough"))))
               ((COUNTABLE #(UNDER NO)) (DEGREE +) (EVALUATIVE NO)
                (DET ((LEX "much"))))
               ((COUNTABLE #(UNDER NO)) (DET ((LEX "some"))))))))))))
       (ALT QUANT-DET-PARTITIVE (:INDEX PARTITIVE)
        (((PARTITIVE NO) (HEAD-CAT ((ALT (COMMON PROPER))))
          (QUANTIFIER NONE))
         ((PARTITIVE YES) (HEAD-CAT PRONOUN) (COUNTABLE NO)
          (OF ((CAT PREP) (LEX "of"))) (PATTERN (DOTS DET OF DOTS))
          (CSET ((- OF))))))))))
   ((CAT FRACTION)
    (CONTROL (NUMBERP (GDP *INPUT* (ABSOLUTE-PATH '{^ NUM} PATH))))
    (CONTROL (NUMBERP (GDP *INPUT* (ABSOLUTE-PATH '{^ DEN} PATH))))
    (DIGIT ((ALT (NO YES)))))
   ((CAT LIST) (ELEMENTS {^ DISTINCT}) (CSET ((- SEMR KIND)))
    (ALT LIST (:DEMO "How many elements are there in the list?")
     (((ELEMENTS NONE))
      ((ELEMENTS ((CAR GIVEN) (CDR NONE))) (FIRST {^ ELEMENTS CAR})
       (CSET (FIRST)) (PATTERN (FIRST)))
      ((FIRST {^ ELEMENTS CAR}) (FIRST GIVEN)
       (REST ((CAT LIST) (ELEMENTS {^ ^ ELEMENTS CDR})
              (ELEMENTS GIVEN)))
       (CSET (FIRST REST)) (PATTERN (FIRST REST))))))
   ((CAT #(UNDER COMPLEX)) (DISTINCT GIVEN)
    (ALT CONJ-TYPE (:INDEX COMPLEX)
     (((COMPLEX CONJUNCTION) (CONJUNCTION ((CAT CONJ))))
      ((COMPLEX APPOSITION) (RESTRICTIVE ((ALT (NO YES)))))))
    (COMMON ((CAT {^ ^ CAT})))
    (ALT COMPLEX-POPULATE-COMMON (:INDEX CAT)
     (((CAT CLAUSE)
       (COMMON
        ((GENERIC-MOOD {^ ^ GENERIC-MOOD}) (MOOD {^ GENERIC-MOOD})
         (SCOPE {^ ^ SCOPE}) (RESTRICTIVE {^ ^ RESTRICTIVE}))))
      ((CAT NP) (COMMON ((SYNTAX ((CASE {^ ^ ^ SYNTAX CASE}))))))
      ((CAT VERB-GROUP)) ((CAT AP)) ((CAT ORDINAL)) ((CAT CARDINAL))
      ((CAT PP)) ((CAT NP-HEAD)) ((CAT PARTITIVE)) ((CAT ADJ))))
    (ALT LIST (:DEMO "How many conjuncts are there: 0, 1, 2, or more?")
     (((DISTINCT ((CAR NONE))) (CSET NIL))
      ((DISTINCT ((CDR ((CAR NONE))))) (NUMBER {CONSTITUENT NUMBER})
       (CONSTITUENT ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
       (CONSTITUENT ((GENERIC-CAT {^ ^ COMMON CAT})))
       (CONSTITUENT
        ((ALT CONSTITUENT-CAT (:INDEX CAT)
          (((CAT CLAUSE) (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
            (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
           ((CAT NP) (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
           ((CAT VERB-GROUP)) ((CAT AP)) ((CAT PP)) ((CAT NP-HEAD))
           ((CAT PARTITIVE)) ((CAT CARDINAL)) ((CAT ORDINAL))
           ((CAT ADJ))))))
       (CONSTITUENT {^ DISTINCT CAR}) (PATTERN (CONSTITUENT))
       (CSET ((= CONSTITUENT) (- COMMON))))
      ((DISTINCT ((CDR ((CDR ((CAR NONE)))))))
       (OPT ((CONJUNCTION ((CAT CONJ) (LEX "and")))))
       (CONSTITUENT1 {^ DISTINCT CAR})
       (CONSTITUENT2 {^ DISTINCT CDR CAR})
       (CONSTITUENT1 ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
       (CONSTITUENT2 ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
       (CONSTITUENT1 ((GENERIC-CAT {^ ^ COMMON CAT})))
       (CONSTITUENT2 ((GENERIC-CAT {^ ^ COMMON CAT})))
       (CONSTITUENT1
        ((ALT CONSTITUENT-CAT (:INDEX CAT)
          (((CAT CLAUSE) (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
            (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
           ((CAT NP) (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
           ((CAT VERB-GROUP)) ((CAT AP)) ((CAT PP)) ((CAT NP-HEAD))
           ((CAT PARTITIVE)) ((CAT CARDINAL)) ((CAT ORDINAL))
           ((CAT ADJ))))))
       (CONSTITUENT2
        ((ALT CONSTITUENT-CAT (:INDEX CAT)
          (((CAT CLAUSE) (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
            (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
           ((CAT NP) (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
           ((CAT VERB-GROUP)) ((CAT AP)) ((CAT PP)) ((CAT NP-HEAD))
           ((CAT PARTITIVE)) ((CAT CARDINAL)) ((CAT ORDINAL))
           ((CAT ADJ))))))
       (ALT COMPLEX-TYPE (:INDEX COMPLEX)
        (((COMPLEX CONJUNCTION)
          (CONSTITUENT1 ((PUNCTUATION ((AFTER ((ALT (GIVEN NONE))))))))
          (PATTERN
           (DOTS START CONSTITUENT1 CONJUNCTION CONSTITUENT2
            STOP-KERNEL DOTS)))
         ((COMPLEX APPOSITION)
          (ALT APPOSITION-RESTRICTIVE
           (((RESTRICTIVE NO)
             (CONSTITUENT1 ((PUNCTUATION ((AFTER ","))))))
            ((RESTRICTIVE YES)
             (CONSTITUENT1 ((PUNCTUATION ((AFTER NONE))))))
            ((CONSTITUENT1 ((PUNCTUATION ((AFTER GIVEN))))))))
          (PATTERN
           (DOTS START CONSTITUENT1 CONSTITUENT2 STOP-KERNEL DOTS)))))
       (CSET
        ((+ CONSTITUENT1 CONSTITUENT2) (- COMMON START STOP-KERNEL)))
       (OPT
        ((CAT #(UNDER CLAUSE))
         (ALT VERB-ELLIPSIS 
          (:IGNORE-WHEN
           (({^ CONSTITUENT1 COMPLEX} GIVEN)
            ({^ CONSTITUENT2 COMPLEX} GIVEN)))
          ((({^ CONSTITUENT1 PROCESS LEX} GIVEN)
            ({^ CONSTITUENT2 PROCESS LEX} GIVEN)
            ({^ CONSTITUENT1 PROCESS LEX}
             {^ ^ ^ ^ CONSTITUENT2 PROCESS LEX})
            ({^ CONSTITUENT2 PROCESS GAP} YES) (VERBAL-ELLIPSIS YES))
           ((VERBAL-ELLIPSIS NO))))
         (ALT SUBJECT-ELLIPSIS
          (:IGNORE-WHEN
           (({^ CONSTITUENT1 COMPLEX} GIVEN)
            ({^ CONSTITUENT2 COMPLEX} GIVEN)))
          ((({^ CONSTITUENT1 SYNT-ROLES SUBJECT SEMANTICS}
             {^ ^ ^ ^ ^ CONSTITUENT2 SYNT-ROLES SUBJECT SEMANTICS})
            ({^ CONSTITUENT2 SYNT-ROLES SUBJECT GAP} YES)
            (SUBJECT-ELLIPSIS YES))
           ((SUBJECT-ELLIPSIS NO)))))))
      ((DISTINCT ((CDR ((CDR ((CAR GIVEN))))))) (NUMBER PLURAL)
       (CONSTITUENT {^ DISTINCT CAR})
       (CONSTITUENT ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
       (CONSTITUENT
        ((ALT CONSTITUENT-CAT (:INDEX CAT)
          (((CAT CLAUSE) (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
            (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
           ((CAT NP) (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
           ((CAT VERB-GROUP)) ((CAT AP)) ((CAT PP)) ((CAT NP-HEAD))
           ((CAT PARTITIVE)) ((CAT CARDINAL)) ((CAT ORDINAL))
           ((CAT ADJ))))
         (PUNCTUATION ((AFTER ((ALT (GIVEN ","))))))))
       (REST ((CAT {^ ^ CAT}) (COMPLEX {^ ^ COMPLEX})
              (COMMON {^ ^ COMMON}) (RESTRICTIVE {^ ^ RESTRICTIVE})
              (CONJUNCTION {^ ^ CONJUNCTION})
              (DISTINCT {^ ^ DISTINCT CDR})))
       (PATTERN (DOTS START CONSTITUENT REST STOP-KERNEL DOTS))
       (CSET ((+ CONSTITUENT REST) (- COMMON START STOP-KERNEL))))))
    (OPT COMPLEX-CLAUSE-ADVERBIAL
     ((CAT #(UNDER CLAUSE))
      (ALT PREDICATE-MODIFIERS (:INDEX PRED-MODIF)
       (((PRED-MODIF NONE))
        ((PRED-MODIF GIVEN)
         (PRED-MODIF
          ((FSET
            (SCORE MANNER MEANS INSTRUMENT COMPARISON MATTER DIRECTION
             DISTANCE LOCATION PATH ORIGIN DESTINATION DURATION))))
         (ALT SCORE (:DEMO "Is there a score role?")
          (((PRED-MODIF ((SCORE NONE))))
           ((PRED-MODIF ((SCORE ((CAT #(UNDER SCORE))))))
            (END-ADVERBIAL-1 {^ PRED-MODIF SCORE}))))
         (ALT MANNER-PRED-MODIF
          (:DEMO "Is there a MANNER predicate-modifier?")
          (((PRED-MODIF ((MANNER NONE))))
           ((PRED-MODIF
             ((MANNER GIVEN)
              (MANNER
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-MANNER-PRED-ADJUNCT
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "with")))))))
                  ((CAT ADV))))))))
            (ALT MAP-MANNER-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF MANNER}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF MANNER}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF MANNER}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF MANNER}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF MANNER})))))))
         (ALT MEANS-PRED-MODIF
          (:DEMO "Is there a MEANS predicate-modifier?")
          (((PRED-MODIF ((MEANS NONE))))
           ((PRED-MODIF
             ((MEANS GIVEN)
              (MEANS
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-MEANS-PRED-ADJUNCT (:INDEX CAT)
                 (((CAT ADV))
                  ((CAT PP) (NP ((DETERMINER NONE)))
                   (PREP ((LEX ((ALT (GIVEN "by")))))))))))))
            (ALT MAP-MEANS-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF MEANS}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF MEANS}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF MEANS}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF MEANS}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF MEANS})))))))
         (ALT INSTRUMENT-PRED-MODIF
          (:DEMO "Is there a INSTRUMENT predicate-modifier?")
          (((PRED-MODIF ((INSTRUMENT NONE))))
           ((PRED-MODIF
             ((INSTRUMENT GIVEN)
              (INSTRUMENT
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "with which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-INSTRUMENT-PRED-ADJUNCT
                 (((CAT PP)
                   (ALT INSTRUMENT-POLARITY
                    (((INSTR-POLARITY +)
                      (PREP ((LEX ((ALT (GIVEN "with")))))))
                     ((INSTR-POLARITY -)
                      (PREP
                       ((LEX ((ALT (GIVEN "without"))))))))))))))))
            (ALT MAP-INSTRUMENT-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF INSTRUMENT}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF INSTRUMENT}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF INSTRUMENT}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF INSTRUMENT}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF INSTRUMENT})))))))
         (ALT COMPARISON-PRED-MODIF
          (:DEMO "Is there a COMPARISON predicate-modifier?")
          (((PRED-MODIF ((COMPARISON NONE))))
           ((PRED-MODIF
             ((COMPARISON GIVEN)
              (COMPARISON
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-COMPARISON-PRED-ADJUNCT (:INDEX CAT)
                 (((CAT CLAUSE)
                   (MOOD
                    ((ALT
                      (BOUND-ADVERBIAL PRESENT-PARTICIPLE
                       PAST-PARTICIPLE TO-INFINITIVE VERBLESS))))
                   (BINDER ((LEX ((ALT (GIVEN "as if")))))))))))))
            (ALT MAP-COMPARISON-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF COMPARISON}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF COMPARISON}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF COMPARISON}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF COMPARISON}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF COMPARISON})))))))
         (ALT MATTER-PRED-MODIF
          (:DEMO "Is there a MATTER predicate-modifier?")
          (((PRED-MODIF ((MATTER NONE))))
           ((PRED-MODIF
             ((MATTER GIVEN)
              (MATTER
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "about"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "what"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "about which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-MATTER-PRED-ADJUNCT
                 (((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "about")))))))))))))
            (ALT MAP-MATTER-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF MATTER}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF MATTER}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF MATTER}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF MATTER}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF MATTER})))))))
         (ALT DIRECTION-PRED-MODIF
          (:DEMO "Is there a DIRECTION predicate-modifier?")
          (((PRED-MODIF ((DIRECTION NONE))))
           ((PRED-MODIF
             ((DIRECTION GIVEN)
              (DIRECTION
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "towards"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-DIRECTION-PRED-ADJUNCT (:INDEX CAT)
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "towards")))))))
                  ((CAT ADV)) ((CAT COMMON))))))))
            (ALT MAP-DIRECTION-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF DIRECTION}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF DIRECTION}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF DIRECTION}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF DIRECTION}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF DIRECTION})))))))
         (ALT DISTANCE-PRED-MODIF
          (:DEMO "Is there a DISTANCE predicate-modifier?")
          (((PRED-MODIF ((DISTANCE NONE))))
           ((PRED-MODIF
             ((DISTANCE GIVEN)
              (DISTANCE
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how far"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-DISTANCE-PRED-ADJUNCT
                 (((CAT ((ALT (MEASURE COMMON)))))))))))
            (ALT MAP-DISTANCE-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF DISTANCE}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF DISTANCE}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF DISTANCE}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF DISTANCE}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF DISTANCE})))))))
         (ALT LOCATION-PRED-MODIF
          (:DEMO "Is there a LOCATION predicate-modifier?")
          (((PRED-MODIF ((LOCATION NONE))))
           ((PRED-MODIF
             ((LOCATION GIVEN)
              (LOCATION
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "where"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-LOCATION-PRED-ADJUNCT (:INDEX CAT)
                 (((CAT PP)
                   (ALT
                    (((PREP ((LEX GIVEN))))
                     ((DISTINCT ((CAR ((PREP ((LEX GIVEN)))))))))))
                  ((CAT ADV))
                  ((CAT CLAUSE)
                   (MOOD
                    ((ALT LOCATION-MOOD (BOUND-ADVERBIAL VERBLESS))))
                   (BINDER ((LEX ((ALT (GIVEN "where")))))))))))))
            (ALT MAP-LOCATION-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF LOCATION}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF LOCATION}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF LOCATION}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF LOCATION}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF LOCATION})))))))
         (ALT PATH-PRED-MODIF
          (:DEMO "Is there a PATH predicate-modifier?")
          (((PRED-MODIF ((PATH NONE))))
           ((PRED-MODIF
             ((PATH GIVEN)
              (PATH
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "towards"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-PATH-PRED-ADJUNCT
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "via")))))))))))))
            (ALT MAP-PATH-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF PATH}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF PATH}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF PATH}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF PATH}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF PATH})))))))
         (ALT ORIGIN-PRED-MODIF
          (:DEMO "Is there a ORIGIN predicate-modifier?")
          (((PRED-MODIF ((ORIGIN NONE))))
           ((PRED-MODIF
             ((ORIGIN GIVEN)
              (ORIGIN
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "from"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-ORIGIN-PRED-ADJUNCT
                 (((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "from")))))))))))))
            (ALT MAP-ORIGIN-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF ORIGIN}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF ORIGIN}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF ORIGIN}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF ORIGIN}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF ORIGIN})))))))
         (ALT DESTINATION-PRED-MODIF
          (:DEMO "Is there a DESTINATION predicate-modifier?")
          (((PRED-MODIF ((DESTINATION NONE))))
           ((PRED-MODIF
             ((DESTINATION GIVEN)
              (DESTINATION
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "to"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-DESTINATION-PRED-ADJUNCT (:INDEX CAT)
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "to")))))))
                  ((CAT ADV))
                  ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                   (BINDER ((LEX ((ALT (GIVEN "where")))))))))))))
            (ALT MAP-DESTINATION-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF DESTINATION}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF DESTINATION}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF DESTINATION}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF DESTINATION}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF DESTINATION})))))))
         (ALT DURATION-PRED-MODIF
          (:DEMO "Is there a DURATION predicate-modifier?")
          (((PRED-MODIF ((DURATION NONE))))
           ((PRED-MODIF
             ((DURATION GIVEN)
              (DURATION
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "for"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how long"))))))
                (RELATIVE-MARKER
                 ((LEX ((ALT (GIVEN "during which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT PRED-ADJUNCT)
                (ALT CAT-DURATION-PRED-ADJUNCT (:INDEX CAT)
                 (((CAT COMMON)) ((CAT MEASURE)) ((CAT ADV))))))))
            (ALT MAP-DURATION-PRED-ADJUNCT
             (((END-ADVERBIAL-4 GIVEN)
               (END-ADVERBIAL-5 {^ PRED-MODIF DURATION}))
              ((END-ADVERBIAL-3 GIVEN)
               (END-ADVERBIAL-4 {^ PRED-MODIF DURATION}))
              ((END-ADVERBIAL-2 GIVEN)
               (END-ADVERBIAL-3 {^ PRED-MODIF DURATION}))
              ((END-ADVERBIAL-1 GIVEN)
               (END-ADVERBIAL-2 {^ PRED-MODIF DURATION}))
              ((END-ADVERBIAL-1 {^ PRED-MODIF DURATION}))))))))))
      (ALT CIRCUMSTANTIALS (:INDEX CIRCUM)
       (((CIRCUM NONE))
        ((CIRCUM GIVEN)
         (CIRCUM
          ((FSET
            (LOCATION DISTANCE ORIGIN TIME DURATION FREQUENCY CO-EVENT
             REASON RESULT PURPOSE BEHALF CONDITION
             CONCESSIVE-CONDITION CONCESSION CONTRAST EXCEPTION
             INCLUSION SUBSTITUTION ADDITION ACCOMPANIMENT OPPOSITION
             MANNER MEANS COMPARISON MATTER STANDARD PERSPECTIVE TO-LOC
             FROM-LOC AT-LOC ON-LOC IN-LOC))))
         (ALT MANNER-CIRCUM (:DEMO "Is there a MANNER circumstantial?")
          (((CIRCUM ((MANNER NONE))))
           ((CIRCUM
             ((MANNER GIVEN)
              (MANNER
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-MANNER-SENT-ADJUNCT
                 (((CAT ADV))
                  ((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "with")))))))))))))
            (ALT MAP-MANNER-SENT-ADJUNCT
             (((CIRCUM ((MANNER ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM MANNER POSITION))
                (((CIRCUM
                   ((MANNER
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM MANNER}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})))))
                 ((CIRCUM
                   ((MANNER
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM MANNER}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM MANNER}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM MANNER}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM MANNER}))
                    ((END-ADVERBIAL-1 {^ CIRCUM MANNER})))))
                 ((CIRCUM
                   ((MANNER
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM MANNER})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM MANNER}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM MANNER})
                  (OPT
                   ((CIRCUM
                     ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM MANNER})
                  (OPT
                   ((CIRCUM
                     ((MANNER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                  (OPT
                   ((CIRCUM
                     ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MANNER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM MANNER}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                  (OPT
                   ((CIRCUM
                     ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MANNER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM MANNER}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                  (OPT
                   ((CIRCUM
                     ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MANNER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM MANNER}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MANNER})
                  (OPT
                   ((CIRCUM
                     ((MANNER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM MANNER})
                  (OPT
                   ((CIRCUM
                     ((MANNER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT ACCOMPANIMENT-CIRCUM
          (:DEMO "Is there a ACCOMPANIMENT circumstantial?")
          (((CIRCUM ((ACCOMPANIMENT NONE))))
           ((CIRCUM
             ((ACCOMPANIMENT GIVEN)
              (ACCOMPANIMENT
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "with"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "who"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "whom"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-ACCOMPANIMENT-SENT-ADJUNCT
                 (((CAT PP)
                   (ALT ACCOMPANIMENT-POLARITY
                    (((ACCOMP-POLARITY +)
                      (PREP ((LEX ((ALT WITH (GIVEN "with")))))))
                     ((ACCOMP-POLARITY -)
                      (PREP
                       ((LEX ((ALT WITHOUT (GIVEN "without")))))))))
                   (NP ((CASE OBJECTIVE))))))))))
            (ALT MAP-ACCOMPANIMENT-SENT-ADJUNCT
             (((CIRCUM ((ACCOMPANIMENT ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM ACCOMPANIMENT POSITION))
                (((CIRCUM
                   ((ACCOMPANIMENT
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})))))
                 ((CIRCUM
                   ((ACCOMPANIMENT
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM ACCOMPANIMENT}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM ACCOMPANIMENT}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM ACCOMPANIMENT}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT}))
                    ((END-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})))))
                 ((CIRCUM
                   ((ACCOMPANIMENT
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM ACCOMPANIMENT})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM ACCOMPANIMENT}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT})
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM ACCOMPANIMENT})
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM ACCOMPANIMENT}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM ACCOMPANIMENT}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM ACCOMPANIMENT}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM ACCOMPANIMENT})
                  (OPT
                   ((CIRCUM
                     ((ACCOMPANIMENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT OPPOSITION-CIRCUM
          (:DEMO "Is there a OPPOSITION circumstantial?")
          (((CIRCUM ((OPPOSITION NONE))))
           ((CIRCUM
             ((OPPOSITION GIVEN)
              (OPPOSITION
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "against"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "who"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "whom"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-OPPOSITION-SENT-ADJUNCT
                 (((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "against")))))))))))))
            (ALT MAP-OPPOSITION-SENT-ADJUNCT
             (((CIRCUM ((OPPOSITION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM OPPOSITION POSITION))
                (((CIRCUM
                   ((OPPOSITION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM OPPOSITION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})))))
                 ((CIRCUM
                   ((OPPOSITION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM OPPOSITION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM OPPOSITION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM OPPOSITION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM OPPOSITION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM OPPOSITION})))))
                 ((CIRCUM
                   ((OPPOSITION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM OPPOSITION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM OPPOSITION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM OPPOSITION})
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM OPPOSITION})
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM OPPOSITION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM OPPOSITION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM OPPOSITION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM OPPOSITION})
                  (OPT
                   ((CIRCUM
                     ((OPPOSITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT MATTER-CIRCUM (:DEMO "Is there a MATTER circumstantial?")
          (((CIRCUM ((MATTER NONE))))
           ((CIRCUM
             ((MATTER GIVEN)
              (MATTER
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-MATTER-DISJUNCT
                 (((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "concerning")))))))))))))
            (ALT MAP-MATTER-DISJUNCT
             (((CIRCUM ((MATTER ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM MATTER POSITION))
                (((CIRCUM
                   ((MATTER
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM MATTER}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})))))
                 ((CIRCUM
                   ((MATTER
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM MATTER}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM MATTER}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM MATTER}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM MATTER}))
                    ((END-ADVERBIAL-1 {^ CIRCUM MATTER})))))
                 ((CIRCUM
                   ((MATTER
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM MATTER})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM MATTER}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM MATTER})
                  (OPT
                   ((CIRCUM
                     ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM MATTER})
                  (OPT
                   ((CIRCUM
                     ((MATTER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                  (OPT
                   ((CIRCUM
                     ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MATTER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM MATTER}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                  (OPT
                   ((CIRCUM
                     ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MATTER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM MATTER}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                  (OPT
                   ((CIRCUM
                     ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MATTER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM MATTER}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MATTER})
                  (OPT
                   ((CIRCUM
                     ((MATTER ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM MATTER})
                  (OPT
                   ((CIRCUM
                     ((MATTER
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT STANDARD-CIRCUM
          (:DEMO "Is there a STANDARD circumstantial?")
          (((CIRCUM ((STANDARD NONE))))
           ((CIRCUM
             ((STANDARD GIVEN)
              (STANDARD
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-STANDARD-DISJUNCT
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for")))))))))))))
            (ALT MAP-STANDARD-DISJUNCT
             (((CIRCUM ((STANDARD ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM STANDARD POSITION))
                (((CIRCUM
                   ((STANDARD
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM STANDARD}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})))))
                 ((CIRCUM
                   ((STANDARD
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM STANDARD}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM STANDARD}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM STANDARD}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM STANDARD}))
                    ((END-ADVERBIAL-1 {^ CIRCUM STANDARD})))))
                 ((CIRCUM
                   ((STANDARD
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM STANDARD})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM STANDARD}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM STANDARD})
                  (OPT
                   ((CIRCUM
                     ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM STANDARD})
                  (OPT
                   ((CIRCUM
                     ((STANDARD
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                  (OPT
                   ((CIRCUM
                     ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((STANDARD
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM STANDARD}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                  (OPT
                   ((CIRCUM
                     ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((STANDARD
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM STANDARD}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                  (OPT
                   ((CIRCUM
                     ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((STANDARD
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM STANDARD}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM STANDARD})
                  (OPT
                   ((CIRCUM
                     ((STANDARD ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM STANDARD})
                  (OPT
                   ((CIRCUM
                     ((STANDARD
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT PERSPECTIVE-CIRCUM
          (:DEMO "Is there a PERSPECTIVE circumstantial?")
          (((CIRCUM ((PERSPECTIVE NONE))))
           ((CIRCUM
             ((PERSPECTIVE GIVEN)
              (PERSPECTIVE
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-PERSPECTIVE-DISJUNCT
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "as")))))))))))))
            (ALT MAP-PERSPECTIVE-DISJUNCT
             (((CIRCUM ((PERSPECTIVE ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM PERSPECTIVE POSITION))
                (((CIRCUM
                   ((PERSPECTIVE
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})))))
                 ((CIRCUM
                   ((PERSPECTIVE
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM PERSPECTIVE}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM PERSPECTIVE}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM PERSPECTIVE}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE}))
                    ((END-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})))))
                 ((CIRCUM
                   ((PERSPECTIVE
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM PERSPECTIVE})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM PERSPECTIVE}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE})
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM PERSPECTIVE})
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM PERSPECTIVE}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM PERSPECTIVE}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM PERSPECTIVE}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM PERSPECTIVE})
                  (OPT
                   ((CIRCUM
                     ((PERSPECTIVE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT BEHALF-CIRCUM (:DEMO "Is there a BEHALF circumstantial?")
          (((CIRCUM ((BEHALF NONE))))
           ((CIRCUM
             ((BEHALF GIVEN)
              (BEHALF
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "for"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "who"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "whom"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-BEHALF-SENT-ADJUNCT
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for")))))))))))))
            (ALT MAP-BEHALF-SENT-ADJUNCT
             (((CIRCUM ((BEHALF ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM BEHALF POSITION))
                (((CIRCUM
                   ((BEHALF
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM BEHALF}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})))))
                 ((CIRCUM
                   ((BEHALF
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM BEHALF}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM BEHALF}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM BEHALF}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM BEHALF}))
                    ((END-ADVERBIAL-1 {^ CIRCUM BEHALF})))))
                 ((CIRCUM
                   ((BEHALF
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM BEHALF})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM BEHALF}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM BEHALF})
                  (OPT
                   ((CIRCUM
                     ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM BEHALF})
                  (OPT
                   ((CIRCUM
                     ((BEHALF
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                  (OPT
                   ((CIRCUM
                     ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((BEHALF
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM BEHALF}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                  (OPT
                   ((CIRCUM
                     ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((BEHALF
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM BEHALF}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                  (OPT
                   ((CIRCUM
                     ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((BEHALF
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM BEHALF}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM BEHALF})
                  (OPT
                   ((CIRCUM
                     ((BEHALF ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM BEHALF})
                  (OPT
                   ((CIRCUM
                     ((BEHALF
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT DISTANCE-CIRCUM
          (:DEMO "Is there a DISTANCE circumstantial?")
          (((CIRCUM ((DISTANCE NONE))))
           ((CIRCUM
             ((DISTANCE GIVEN)
              (DISTANCE
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how far"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-DISTANCE-SENT-ADJUNCT
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for"))))))
                   (NP ((CAT ((ALT (COMMON MEASURE)))))))))))))
            (ALT MAP-DISTANCE-SENT-ADJUNCT
             (((CIRCUM ((DISTANCE ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM DISTANCE POSITION))
                (((CIRCUM
                   ((DISTANCE
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM DISTANCE}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})))))
                 ((CIRCUM
                   ((DISTANCE
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM DISTANCE}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM DISTANCE}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM DISTANCE}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM DISTANCE}))
                    ((END-ADVERBIAL-1 {^ CIRCUM DISTANCE})))))
                 ((CIRCUM
                   ((DISTANCE
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM DISTANCE})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM DISTANCE}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM DISTANCE})
                  (OPT
                   ((CIRCUM
                     ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM DISTANCE})
                  (OPT
                   ((CIRCUM
                     ((DISTANCE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                  (OPT
                   ((CIRCUM
                     ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((DISTANCE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM DISTANCE}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                  (OPT
                   ((CIRCUM
                     ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((DISTANCE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM DISTANCE}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                  (OPT
                   ((CIRCUM
                     ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((DISTANCE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM DISTANCE}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                  (OPT
                   ((CIRCUM
                     ((DISTANCE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM DISTANCE})
                  (OPT
                   ((CIRCUM
                     ((DISTANCE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT LOCATION-CIRCUM
          (:DEMO "Is there a LOCATION circumstantial?")
          (((CIRCUM ((LOCATION NONE))))
           ((CIRCUM
             ((LOCATION GIVEN)
              (LOCATION
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "where"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "where"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-LOCATION-SENT-ADJUNCT (:INDEX CAT)
                 (((CAT PP)
                   (ALT
                    (((PREP ((LEX GIVEN))))
                     ((DISTINCT ((CAR ((PREP ((LEX GIVEN)))))))))))
                  ((CAT ADV)) ((CAT ADDRESS))))))))
            (ALT MAP-LOCATION-SENT-ADJUNCT
             (((CIRCUM ((LOCATION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM LOCATION POSITION))
                (((CIRCUM
                   ((LOCATION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM LOCATION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})))))
                 ((CIRCUM
                   ((LOCATION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM LOCATION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM LOCATION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM LOCATION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM LOCATION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM LOCATION})))))
                 ((CIRCUM
                   ((LOCATION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM LOCATION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM LOCATION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM LOCATION})
                  (OPT
                   ((CIRCUM
                     ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM LOCATION})
                  (OPT
                   ((CIRCUM
                     ((LOCATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                  (OPT
                   ((CIRCUM
                     ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((LOCATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM LOCATION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                  (OPT
                   ((CIRCUM
                     ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((LOCATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM LOCATION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                  (OPT
                   ((CIRCUM
                     ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((LOCATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM LOCATION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM LOCATION})
                  (OPT
                   ((CIRCUM
                     ((LOCATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM LOCATION})
                  (OPT
                   ((CIRCUM
                     ((LOCATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT DURATION-CIRCUM
          (:DEMO "Is there a DURATION circumstantial?")
          (((CIRCUM ((DURATION NONE))))
           ((CIRCUM
             ((DURATION GIVEN)
              (DURATION
               ((QUESTION-PREP ((LEX ((ALT (GIVEN "for"))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how long"))))))
                (RELATIVE-MARKER
                 ((LEX ((ALT (GIVEN "during which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-DURATION-SENT-ADJUNCT (:INDEX CAT)
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for"))))))
                   (NP ((CAT ((ALT (COMMON MEASURE)))))))
                  ((CAT CLAUSE)
                   (MOOD
                    ((ALT DURATION-MOOD
                      (BOUND-ADVERBIAL PRESENT-PARTICIPLE
                       PAST-PARTICIPLE VERBLESS))))
                   (BINDER ((LEX GIVEN))))))))))
            (ALT MAP-DURATION-SENT-ADJUNCT
             (((CIRCUM ((DURATION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM DURATION POSITION))
                (((CIRCUM
                   ((DURATION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM DURATION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})))))
                 ((CIRCUM
                   ((DURATION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM DURATION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM DURATION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM DURATION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM DURATION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM DURATION})))))
                 ((CIRCUM
                   ((DURATION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM DURATION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM DURATION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM DURATION})
                  (OPT
                   ((CIRCUM
                     ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM DURATION})
                  (OPT
                   ((CIRCUM
                     ((DURATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                  (OPT
                   ((CIRCUM
                     ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((DURATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM DURATION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                  (OPT
                   ((CIRCUM
                     ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((DURATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM DURATION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                  (OPT
                   ((CIRCUM
                     ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((DURATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM DURATION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM DURATION})
                  (OPT
                   ((CIRCUM
                     ((DURATION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM DURATION})
                  (OPT
                   ((CIRCUM
                     ((DURATION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT FREQUENCY-CIRCUM
          (:DEMO "Is there a FREQUENCY circumstantial?")
          (((CIRCUM ((FREQUENCY NONE))))
           ((CIRCUM
             ((FREQUENCY GIVEN)
              (FREQUENCY
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how often"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN "at which"))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-FREQUENCY-SENT-ADJUNCT (:INDEX CAT)
                 (((CAT PP) (PREP ((LEX GIVEN)))) ((CAT NP))
                  ((CAT ADV))))))))
            (ALT MAP-FREQUENCY-SENT-ADJUNCT
             (((CIRCUM ((FREQUENCY ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM FREQUENCY POSITION))
                (((CIRCUM
                   ((FREQUENCY
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM FREQUENCY}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})))))
                 ((CIRCUM
                   ((FREQUENCY
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM FREQUENCY}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM FREQUENCY}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM FREQUENCY}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM FREQUENCY}))
                    ((END-ADVERBIAL-1 {^ CIRCUM FREQUENCY})))))
                 ((CIRCUM
                   ((FREQUENCY
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM FREQUENCY})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM FREQUENCY}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM FREQUENCY})
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM FREQUENCY})
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM FREQUENCY}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM FREQUENCY}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM FREQUENCY}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM FREQUENCY})
                  (OPT
                   ((CIRCUM
                     ((FREQUENCY
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT TIME-CIRCUM (:DEMO "Is there a TIME circumstantial?")
          (((CIRCUM ((TIME NONE))))
           ((CIRCUM
             ((TIME GIVEN)
              (TIME ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                     (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "when"))))))
                     (RELATIVE-MARKER ((LEX ((ALT (GIVEN "when"))))))
                     (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                     (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                     (SYNT-FUNCT SENT-ADJUNCT)
                     (ALT CAT-TIME-SENT-ADJUNCT (:INDEX CAT)
                      (((CAT PP) (PREP ((LEX GIVEN)))) ((CAT NP))
                       ((CAT ADV)) ((CAT DATE))
                       ((CAT CLAUSE)
                        (MOOD
                         ((ALT TIME-MOOD
                           (BOUND-ADVERBIAL PRESENT-PARTICIPLE
                            PAST-PARTICIPLE VERBLESS))))
                        (BINDER ((LEX ((ALT (GIVEN "when")))))))
                       ((CAT LIST))))))))
            (ALT MAP-TIME-SENT-ADJUNCT
             (((CIRCUM ((TIME ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM TIME POSITION))
                (((CIRCUM
                   ((TIME ((POSITION FRONT)
                           (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM TIME}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM TIME})))))
                 ((CIRCUM
                   ((TIME ((POSITION END)
                           (OPT
                            ((SYNT-FUNCT #(UNDER DISJUNCT))
                             (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM TIME}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM TIME}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM TIME}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM TIME}))
                    ((END-ADVERBIAL-1 {^ CIRCUM TIME})))))
                 ((CIRCUM
                   ((TIME ((POSITION HEADER)
                           (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM TIME})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM TIME}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM TIME})
                  (OPT
                   ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM TIME})
                  (OPT
                   ((CIRCUM
                     ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                             (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                  (OPT
                   ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                             (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM TIME}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                  (OPT
                   ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                             (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM TIME}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                  (OPT
                   ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                             (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM TIME}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM TIME})
                  (OPT
                   ((CIRCUM ((TIME ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM TIME})
                  (OPT
                   ((CIRCUM
                     ((TIME ((SYNT-FUNCT #(UNDER DISJUNCT))
                             (PUNCTUATION ((BEFORE
                                            ","))))))))))))))))))
         (ALT MEANS-CIRCUM (:DEMO "Is there a MEANS circumstantial?")
          (((CIRCUM ((MEANS NONE))))
           ((CIRCUM
             ((MEANS GIVEN)
              (MEANS
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-MEANS-SENT-ADJUNCT
                 (((CAT CLAUSE)
                   (MOOD
                    ((ALT MEANS-MOOD
                      (PRESENT-PARTICIPLE PAST-PARTICIPLE))))
                   (BINDER ((LEX ((ALT (GIVEN "by")))))))
                  ((CAT PP) (NP ((DETERMINER NONE)))
                   (PREP ((LEX ((ALT (GIVEN "by")))))))))))))
            (ALT MAP-MEANS-SENT-ADJUNCT
             (((CIRCUM ((MEANS ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM MEANS POSITION))
                (((CIRCUM
                   ((MEANS
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM MEANS}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})))))
                 ((CIRCUM
                   ((MEANS
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM MEANS}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM MEANS}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM MEANS}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM MEANS}))
                    ((END-ADVERBIAL-1 {^ CIRCUM MEANS})))))
                 ((CIRCUM
                   ((MEANS
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM MEANS})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM MEANS}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM MEANS})
                  (OPT
                   ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM MEANS})
                  (OPT
                   ((CIRCUM
                     ((MEANS
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                  (OPT
                   ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MEANS
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM MEANS}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                  (OPT
                   ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MEANS
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM MEANS}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                  (OPT
                   ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((MEANS
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM MEANS}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM MEANS})
                  (OPT
                   ((CIRCUM ((MEANS ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM MEANS})
                  (OPT
                   ((CIRCUM
                     ((MEANS
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT REASON-CIRCUM (:DEMO "Is there a reason adverbial?")
          (((CIRCUM ((REASON NONE))))
           ((CIRCUM ((REASON GIVEN)))
            (ALT SINCE-BECAUSE
             (((CIRCUM
                ((REASON
                  ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                   (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "why"))))))
                   (RELATIVE-MARKER ((LEX ((ALT (GIVEN "why"))))))
                   (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                   (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))))
                 (REASON
                  ((ALT BECAUSE-CAT
                    (((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                      (BINDER ((LEX ((ALT (GIVEN "because")))))))
                     ((CAT PP)
                      (PREP
                       ((LEX ((ALT (GIVEN "because of")))))))))))))
               (ALT MAP-REASON-SENT-ADJUNCT
                (((CIRCUM ((REASON ((POSITION GIVEN)))))
                  (ALT CIRCUM-POSITION-GIVEN
                   (:INDEX (CIRCUM REASON POSITION))
                   (((CIRCUM
                      ((REASON
                        ((POSITION FRONT)
                         (OPT ((PUNCTUATION ((AFTER ",")))))))))
                     (ALT FRONT-CIRCUM
                      (((FRONT-ADVERBIAL-1 GIVEN)
                        (FRONT-ADVERBIAL-2 {^ CIRCUM REASON}))
                       ((FRONT-ADVERBIAL-1 {^ CIRCUM REASON})))))
                    ((CIRCUM
                      ((REASON
                        ((POSITION END)
                         (OPT
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (ALT END-CIRCUM
                      (((END-ADVERBIAL-4 GIVEN)
                        (END-ADVERBIAL-5 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-3 GIVEN)
                        (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-2 GIVEN)
                        (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-1 GIVEN)
                        (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-1 {^ CIRCUM REASON})))))
                    ((CIRCUM
                      ((REASON
                        ((POSITION HEADER)
                         (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                     (ALT HEADER-CIRCUM
                      (((HEADERS ((1 GIVEN)))
                        (HEADERS
                         ((2 {^ ^ CIRCUM REASON})
                          (2 ((PUNCTUATION ((BEFORE ","))))))))
                       ((HEADERS ((1 {^ ^ CIRCUM REASON}))))))))))
                 ((ALT CIRCUM-POSITION-UNSPECIFIED
                   (((END-ADVERBIAL-5 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))))))))
              ((CIRCUM
                ((REASON
                  ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                   (BINDER
                    ((CAT #(UNDER CONJ)) (LEX #(UNDER SINCE))))))))
               (ALT MAP-REASON-DISJUNCT
                (((CIRCUM ((REASON ((POSITION GIVEN)))))
                  (ALT CIRCUM-POSITION-GIVEN
                   (:INDEX (CIRCUM REASON POSITION))
                   (((CIRCUM
                      ((REASON
                        ((POSITION FRONT)
                         (OPT ((PUNCTUATION ((AFTER ",")))))))))
                     (ALT FRONT-CIRCUM
                      (((FRONT-ADVERBIAL-1 GIVEN)
                        (FRONT-ADVERBIAL-2 {^ CIRCUM REASON}))
                       ((FRONT-ADVERBIAL-1 {^ CIRCUM REASON})))))
                    ((CIRCUM
                      ((REASON
                        ((POSITION END)
                         (OPT
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (ALT END-CIRCUM
                      (((END-ADVERBIAL-4 GIVEN)
                        (END-ADVERBIAL-5 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-3 GIVEN)
                        (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-2 GIVEN)
                        (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-1 GIVEN)
                        (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                       ((END-ADVERBIAL-1 {^ CIRCUM REASON})))))
                    ((CIRCUM
                      ((REASON
                        ((POSITION HEADER)
                         (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                     (ALT HEADER-CIRCUM
                      (((HEADERS ((1 GIVEN)))
                        (HEADERS
                         ((2 {^ ^ CIRCUM REASON})
                          (2 ((PUNCTUATION ((BEFORE ","))))))))
                       ((HEADERS ((1 {^ ^ CIRCUM REASON}))))))))))
                 ((ALT CIRCUM-POSITION-UNSPECIFIED
                   (((END-ADVERBIAL-5 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-4 {^ CIRCUM REASON}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-3 {^ CIRCUM REASON}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-2 {^ CIRCUM REASON}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 {^ CIRCUM REASON})
                     (OPT
                      ((CIRCUM
                        ((REASON
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE
                                          ",")))))))))))))))))))))
         (ALT PURPOSE-CIRCUM
          (:DEMO "Is there a PURPOSE circumstantial?")
          (((CIRCUM ((PURPOSE NONE))))
           ((CIRCUM
             ((PURPOSE GIVEN)
              (PURPOSE
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "why"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-PURPOSE-SENT-ADJUNCT (:INDEX CAT)
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "for")))))))
                  ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                   (BINDER ((LEX ((ALT (GIVEN "so")))))))
                  ((CAT CLAUSE)
                   (MOOD ((ALT (TO-INFINITIVE FOR-TO-INFINITIVE))))
                   (BINDER
                    ((LEX ((ALT (GIVEN "in order" NONE)))))))))))))
            (ALT MAP-PURPOSE-SENT-ADJUNCT
             (((CIRCUM ((PURPOSE ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM PURPOSE POSITION))
                (((CIRCUM
                   ((PURPOSE
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM PURPOSE}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})))))
                 ((CIRCUM
                   ((PURPOSE
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM PURPOSE}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM PURPOSE}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM PURPOSE}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM PURPOSE}))
                    ((END-ADVERBIAL-1 {^ CIRCUM PURPOSE})))))
                 ((CIRCUM
                   ((PURPOSE
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM PURPOSE})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM PURPOSE}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM PURPOSE})
                  (OPT
                   ((CIRCUM
                     ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM PURPOSE})
                  (OPT
                   ((CIRCUM
                     ((PURPOSE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                  (OPT
                   ((CIRCUM
                     ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((PURPOSE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM PURPOSE}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                  (OPT
                   ((CIRCUM
                     ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((PURPOSE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM PURPOSE}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                  (OPT
                   ((CIRCUM
                     ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((PURPOSE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM PURPOSE}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                  (OPT
                   ((CIRCUM
                     ((PURPOSE ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM PURPOSE})
                  (OPT
                   ((CIRCUM
                     ((PURPOSE
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT ADDITION-CIRCUM (:DEMO "Is there a addition adverbial?")
          (((CIRCUM ((ADDITION NONE))))
           ((CIRCUM ((ADDITION GIVEN)))
            (ALT ADDITION-CAT
             (((CIRCUM
                ((ADDITION
                  ((CAT CLAUSE) (MOOD PRESENT-PARTICIPLE)
                   (BINDER ((LEX ((ALT (GIVEN "in addition to"))))))
                   (QUESTION-PREP
                    ((LEX ((ALT (GIVEN "in addition to"))))))
                   (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "what"))))))
                   (RELATIVE-MARKER ((LEX ((ALT (GIVEN "which"))))))
                   (QUESTION-EMBEDDED ((ALT (GIVEN YES))))
                   (RELATIVE-EMBEDDED ((ALT (GIVEN YES))))))))
               (ALT MAP-ADDITION-SENT-ADJUNCT
                (((CIRCUM ((ADDITION ((POSITION GIVEN)))))
                  (ALT CIRCUM-POSITION-GIVEN
                   (:INDEX (CIRCUM ADDITION POSITION))
                   (((CIRCUM
                      ((ADDITION
                        ((POSITION FRONT)
                         (OPT ((PUNCTUATION ((AFTER ",")))))))))
                     (ALT FRONT-CIRCUM
                      (((FRONT-ADVERBIAL-1 GIVEN)
                        (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                       ((FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                    ((CIRCUM
                      ((ADDITION
                        ((POSITION END)
                         (OPT
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (ALT END-CIRCUM
                      (((END-ADVERBIAL-4 GIVEN)
                        (END-ADVERBIAL-5 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-3 GIVEN)
                        (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-2 GIVEN)
                        (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-1 GIVEN)
                        (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                    ((CIRCUM
                      ((ADDITION
                        ((POSITION HEADER)
                         (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                     (ALT HEADER-CIRCUM
                      (((HEADERS ((1 GIVEN)))
                        (HEADERS
                         ((2 {^ ^ CIRCUM ADDITION})
                          (2 ((PUNCTUATION ((BEFORE ","))))))))
                       ((HEADERS ((1 {^ ^ CIRCUM ADDITION}))))))))))
                 ((ALT CIRCUM-POSITION-UNSPECIFIED
                   (((END-ADVERBIAL-5 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))))))))
              ((CIRCUM ((ADDITION ((CAT PP)))))
               (ALT MAP-ADDITION-DISJUNCT
                (((CIRCUM ((ADDITION ((POSITION GIVEN)))))
                  (ALT CIRCUM-POSITION-GIVEN
                   (:INDEX (CIRCUM ADDITION POSITION))
                   (((CIRCUM
                      ((ADDITION
                        ((POSITION FRONT)
                         (OPT ((PUNCTUATION ((AFTER ",")))))))))
                     (ALT FRONT-CIRCUM
                      (((FRONT-ADVERBIAL-1 GIVEN)
                        (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                       ((FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                    ((CIRCUM
                      ((ADDITION
                        ((POSITION END)
                         (OPT
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (ALT END-CIRCUM
                      (((END-ADVERBIAL-4 GIVEN)
                        (END-ADVERBIAL-5 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-3 GIVEN)
                        (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-2 GIVEN)
                        (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-1 GIVEN)
                        (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                       ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})))))
                    ((CIRCUM
                      ((ADDITION
                        ((POSITION HEADER)
                         (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                     (ALT HEADER-CIRCUM
                      (((HEADERS ((1 GIVEN)))
                        (HEADERS
                         ((2 {^ ^ CIRCUM ADDITION})
                          (2 ((PUNCTUATION ((BEFORE ","))))))))
                       ((HEADERS ((1 {^ ^ CIRCUM ADDITION}))))))))))
                 ((ALT CIRCUM-POSITION-UNSPECIFIED
                   (((END-ADVERBIAL-5 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ","))))))))))
                    ((END-ADVERBIAL-4 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-4 {^ CIRCUM ADDITION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-3 {^ CIRCUM ADDITION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE ",")))))))))
                     (END-ADVERBIAL-2 {^ CIRCUM ADDITION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION ((PUNCTUATION ((AFTER ","))))))))))
                    ((END-ADVERBIAL-1 {^ CIRCUM ADDITION})
                     (OPT
                      ((CIRCUM
                        ((ADDITION
                          ((SYNT-FUNCT #(UNDER DISJUNCT))
                           (PUNCTUATION ((BEFORE
                                          ",")))))))))))))))))))))
         (ALT COMPARISON-CIRCUM
          (:DEMO "Is there a COMPARISON circumstantial?")
          (((CIRCUM ((COMPARISON NONE))))
           ((CIRCUM
             ((COMPARISON GIVEN)
              (COMPARISON
               ((QUESTION-PREP ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-PRONOUN ((LEX ((ALT (GIVEN "how"))))))
                (RELATIVE-MARKER ((LEX ((ALT (GIVEN NONE))))))
                (QUESTION-EMBEDDED ((ALT (GIVEN NO))))
                (RELATIVE-EMBEDDED ((ALT (GIVEN NO))))
                (SYNT-FUNCT SENT-ADJUNCT)
                (ALT CAT-COMPARISON-SENT-ADJUNCT (:INDEX CAT)
                 (((CAT PP)
                   (ALT COMPAR-POLARITY
                    (((COMP-POLARITY +)
                      (PREP
                       ((LEX ((ALT COMPAR-PREP+ (GIVEN "like")))))))
                     ((COMP-POLARITY -)
                      (PREP
                       ((LEX
                         ((ALT COMPAR-PREP-
                           (GIVEN "unlike"))))))))))))))))
            (ALT MAP-COMPARISON-SENT-ADJUNCT
             (((CIRCUM ((COMPARISON ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM COMPARISON POSITION))
                (((CIRCUM
                   ((COMPARISON
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM COMPARISON}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})))))
                 ((CIRCUM
                   ((COMPARISON
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM COMPARISON}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM COMPARISON}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM COMPARISON}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM COMPARISON}))
                    ((END-ADVERBIAL-1 {^ CIRCUM COMPARISON})))))
                 ((CIRCUM
                   ((COMPARISON
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM COMPARISON})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM COMPARISON}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM COMPARISON})
                  (OPT
                   ((CIRCUM
                     ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM COMPARISON})
                  (OPT
                   ((CIRCUM
                     ((COMPARISON
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                  (OPT
                   ((CIRCUM
                     ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((COMPARISON
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM COMPARISON}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                  (OPT
                   ((CIRCUM
                     ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((COMPARISON
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM COMPARISON}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                  (OPT
                   ((CIRCUM
                     ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((COMPARISON
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM COMPARISON}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                  (OPT
                   ((CIRCUM
                     ((COMPARISON ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM COMPARISON})
                  (OPT
                   ((CIRCUM
                     ((COMPARISON
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT CONCESSION-CIRCUM
          (:DEMO "Is there a CONCESSION circumstantial?")
          (((CIRCUM ((CONCESSION NONE))))
           ((CIRCUM
             ((CONCESSION GIVEN)
              (CONCESSION
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-CONCESSION-DISJUNCT (:INDEX CAT)
                 (((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "in spite of")))))))
                  ((CAT CLAUSE)
                   (MOOD
                    ((ALT CONCESSION-MOOD
                      (BOUND-ADVERBIAL PRESENT-PARTICIPLE
                       PAST-PARTICIPLE VERBLESS))))
                   (BINDER ((LEX ((ALT (GIVEN "although")))))))))))))
            (ALT MAP-CONCESSION-DISJUNCT
             (((CIRCUM ((CONCESSION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM CONCESSION POSITION))
                (((CIRCUM
                   ((CONCESSION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM CONCESSION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})))))
                 ((CIRCUM
                   ((CONCESSION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM CONCESSION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM CONCESSION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM CONCESSION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM CONCESSION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM CONCESSION})))))
                 ((CIRCUM
                   ((CONCESSION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM CONCESSION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM CONCESSION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM CONCESSION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM CONCESSION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONCESSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM CONCESSION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONCESSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM CONCESSION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONCESSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM CONCESSION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM CONCESSION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT CONTRAST-CIRCUM
          (:DEMO "Is there a CONTRAST circumstantial?")
          (((CIRCUM ((CONTRAST NONE))))
           ((CIRCUM
             ((CONTRAST GIVEN)
              (CONTRAST
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-CONTRAST-DISJUNCT (:INDEX CAT)
                 (((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "in contrast to")))))))
                  ((CAT CLAUSE) (MOOD BOUND-ADVERBIAL)
                   (BINDER ((LEX ((ALT (GIVEN "whereas")))))))))))))
            (ALT MAP-CONTRAST-DISJUNCT
             (((CIRCUM ((CONTRAST ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM CONTRAST POSITION))
                (((CIRCUM
                   ((CONTRAST
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM CONTRAST}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})))))
                 ((CIRCUM
                   ((CONTRAST
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM CONTRAST}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM CONTRAST}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM CONTRAST}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM CONTRAST}))
                    ((END-ADVERBIAL-1 {^ CIRCUM CONTRAST})))))
                 ((CIRCUM
                   ((CONTRAST
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM CONTRAST})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM CONTRAST}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM CONTRAST})
                  (OPT
                   ((CIRCUM
                     ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM CONTRAST})
                  (OPT
                   ((CIRCUM
                     ((CONTRAST
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                  (OPT
                   ((CIRCUM
                     ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONTRAST
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM CONTRAST}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                  (OPT
                   ((CIRCUM
                     ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONTRAST
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM CONTRAST}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                  (OPT
                   ((CIRCUM
                     ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONTRAST
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM CONTRAST}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                  (OPT
                   ((CIRCUM
                     ((CONTRAST ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM CONTRAST})
                  (OPT
                   ((CIRCUM
                     ((CONTRAST
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT EXCEPTION-CIRCUM
          (:DEMO "Is there a EXCEPTION circumstantial?")
          (((CIRCUM ((EXCEPTION NONE))))
           ((CIRCUM
             ((EXCEPTION GIVEN)
              (EXCEPTION
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-EXCEPTION-DISJUNCT (:INDEX CAT)
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "except")))))))
                  ((CAT CLAUSE) (MOOD PRESENT-PARTICIPLE)
                   (BINDER ((LEX ((ALT (GIVEN "except")))))))))))))
            (ALT MAP-EXCEPTION-DISJUNCT
             (((CIRCUM ((EXCEPTION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM EXCEPTION POSITION))
                (((CIRCUM
                   ((EXCEPTION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM EXCEPTION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})))))
                 ((CIRCUM
                   ((EXCEPTION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM EXCEPTION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM EXCEPTION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM EXCEPTION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM EXCEPTION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM EXCEPTION})))))
                 ((CIRCUM
                   ((EXCEPTION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM EXCEPTION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM EXCEPTION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM EXCEPTION})
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM EXCEPTION})
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM EXCEPTION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM EXCEPTION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM EXCEPTION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM EXCEPTION})
                  (OPT
                   ((CIRCUM
                     ((EXCEPTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT SUBSTITUTION-CIRCUM
          (:DEMO "Is there a SUBSTITUTION circumstantial?")
          (((CIRCUM ((SUBSTITUTION NONE))))
           ((CIRCUM
             ((SUBSTITUTION GIVEN)
              (SUBSTITUTION
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-SUBSTITUTION-DISJUNCT (:INDEX CAT)
                 (((CAT PP)
                   (PREP ((LEX ((ALT (GIVEN "instead of")))))))
                  ((CAT CLAUSE)
                   (MOOD ((ALT (PRESENT-PARTICIPLE BARE-INFINITIVE))))
                   (BINDER
                    ((LEX ((ALT (GIVEN "rather than")))))))))))))
            (ALT MAP-SUBSTITUTION-DISJUNCT
             (((CIRCUM ((SUBSTITUTION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM SUBSTITUTION POSITION))
                (((CIRCUM
                   ((SUBSTITUTION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})))))
                 ((CIRCUM
                   ((SUBSTITUTION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM SUBSTITUTION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM SUBSTITUTION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM SUBSTITUTION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})))))
                 ((CIRCUM
                   ((SUBSTITUTION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM SUBSTITUTION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM SUBSTITUTION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION})
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM SUBSTITUTION})
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM SUBSTITUTION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM SUBSTITUTION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM SUBSTITUTION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM SUBSTITUTION})
                  (OPT
                   ((CIRCUM
                     ((SUBSTITUTION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT CONDITION-CIRCUM
          (:DEMO "Is there a CONDITION circumstantial?")
          (((CIRCUM ((CONDITION NONE))))
           ((CIRCUM
             ((CONDITION GIVEN)
              (CONDITION
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-CONDITION-DISJUNCT
                 (((CAT CLAUSE)
                   (MOOD
                    ((ALT CONDITION-MOOD
                      (BOUND-ADVERBIAL PAST-PARTICIPLE VERBLESS))))
                   (ALT COND-POLARITY (:INDEX POLARITY)
                    (((COND-POLARITY +)
                      (BINDER ((LEX ((ALT (GIVEN "if")))))))
                     ((COND-POLARITY -)
                      (BINDER
                       ((LEX ((ALT (GIVEN "unless"))))))))))))))))
            (ALT MAP-CONDITION-DISJUNCT
             (((CIRCUM ((CONDITION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM CONDITION POSITION))
                (((CIRCUM
                   ((CONDITION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM CONDITION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})))))
                 ((CIRCUM
                   ((CONDITION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM CONDITION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM CONDITION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM CONDITION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM CONDITION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM CONDITION})))))
                 ((CIRCUM
                   ((CONDITION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM CONDITION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM CONDITION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM CONDITION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM CONDITION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM CONDITION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONDITION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT CONCESSIVE-CONDITION-CIRCUM
          (:DEMO "Is there a CONCESSIVE-CONDITION circumstantial?")
          (((CIRCUM ((CONCESSIVE-CONDITION NONE))))
           ((CIRCUM
             ((CONCESSIVE-CONDITION GIVEN)
              (CONCESSIVE-CONDITION
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-CONCESSIVE-CONDITION-DISJUNCT
                 (((CAT CLAUSE)
                   (MOOD
                    ((ALT CONCESSIVE-CONDITION-MOOD
                      (BOUND-ADVERBIAL PAST-PARTICIPLE
                       PRESENT-PARTICIPLE VERBLESS))))
                   (BINDER ((LEX ((ALT (GIVEN "even if")))))))))))))
            (ALT MAP-CONCESSIVE-CONDITION-DISJUNCT
             (((CIRCUM ((CONCESSIVE-CONDITION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM CONCESSIVE-CONDITION POSITION))
                (((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2
                      {^ CIRCUM CONCESSIVE-CONDITION}))
                    ((FRONT-ADVERBIAL-1
                      {^ CIRCUM CONCESSIVE-CONDITION})))))
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM CONCESSIVE-CONDITION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM CONCESSIVE-CONDITION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM CONCESSIVE-CONDITION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM CONCESSIVE-CONDITION}))
                    ((END-ADVERBIAL-1
                      {^ CIRCUM CONCESSIVE-CONDITION})))))
                 ((CIRCUM
                   ((CONCESSIVE-CONDITION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM CONCESSIVE-CONDITION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS
                      ((1 {^ ^ CIRCUM CONCESSIVE-CONDITION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM CONCESSIVE-CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM CONCESSIVE-CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM CONCESSIVE-CONDITION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM CONCESSIVE-CONDITION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM CONCESSIVE-CONDITION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM CONCESSIVE-CONDITION})
                  (OPT
                   ((CIRCUM
                     ((CONCESSIVE-CONDITION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT INCLUSION-CIRCUM
          (:DEMO "Is there a INCLUSION circumstantial?")
          (((CIRCUM ((INCLUSION NONE))))
           ((CIRCUM
             ((INCLUSION GIVEN)
              (INCLUSION
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-INCLUSION-DISJUNCT (:INDEX CAT)
                 (((CAT PP) (PREP ((LEX ((ALT (GIVEN "including")))))))
                  ((CAT CLAUSE)
                   (BINDER ((LEX ((ALT (GIVEN "including"))))))
                   (MOOD PRESENT-PARTICIPLE))
                  ((CAT CLAUSE)
                   (BINDER ((LEX ((ALT (GIVEN "including"))))))
                   (MOOD VERBLESS))))))))
            (ALT MAP-INCLUSION-DISJUNCT
             (((CIRCUM ((INCLUSION ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM INCLUSION POSITION))
                (((CIRCUM
                   ((INCLUSION
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM INCLUSION}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})))))
                 ((CIRCUM
                   ((INCLUSION
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM INCLUSION}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM INCLUSION}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM INCLUSION}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM INCLUSION}))
                    ((END-ADVERBIAL-1 {^ CIRCUM INCLUSION})))))
                 ((CIRCUM
                   ((INCLUSION
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM INCLUSION})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM INCLUSION}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM INCLUSION})
                  (OPT
                   ((CIRCUM
                     ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM INCLUSION})
                  (OPT
                   ((CIRCUM
                     ((INCLUSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                  (OPT
                   ((CIRCUM
                     ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((INCLUSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM INCLUSION}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                  (OPT
                   ((CIRCUM
                     ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((INCLUSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM INCLUSION}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                  (OPT
                   ((CIRCUM
                     ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((INCLUSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM INCLUSION}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                  (OPT
                   ((CIRCUM
                     ((INCLUSION ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM INCLUSION})
                  (OPT
                   ((CIRCUM
                     ((INCLUSION
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT CO-EVENT-CIRCUM
          (:DEMO "Is there a CO-EVENT circumstantial?")
          (((CIRCUM ((CO-EVENT NONE))))
           ((CIRCUM
             ((CO-EVENT GIVEN)
              (CO-EVENT
               ((SYNT-FUNCT DISJUNCT)
                (ALT CAT-CO-EVENT-DISJUNCT
                 (((CAT CLAUSE)
                   (ALT CO-EVENT-HABITUAL (:INDEX HABITUAL)
                    (((HABITUAL NONE)
                      (MOOD
                       ((ALT CO-EVENT-MOOD
                         (PRESENT-PARTICIPLE PAST-PARTICIPLE
                          VERBLESS))))
                      (BINDER
                       ((ALT CO-EVENT-BINDER (NONE ((LEX GIVEN)))))))
                     ((HABITUAL #(UNDER YES))
                      (MOOD
                       ((ALT CO-EVENT-HABITUAL-MOOD
                         (BOUND-ADVERBIAL VERBLESS))))
                      (BINDER
                       ((LEX ((ALT (GIVEN "whenever"))))))))))))))))
            (ALT MAP-CO-EVENT-DISJUNCT
             (((CIRCUM ((CO-EVENT ((POSITION GIVEN)))))
               (ALT CIRCUM-POSITION-GIVEN
                (:INDEX (CIRCUM CO-EVENT POSITION))
                (((CIRCUM
                   ((CO-EVENT
                     ((POSITION FRONT)
                      (OPT ((PUNCTUATION ((AFTER ",")))))))))
                  (ALT FRONT-CIRCUM
                   (((FRONT-ADVERBIAL-1 GIVEN)
                     (FRONT-ADVERBIAL-2 {^ CIRCUM CO-EVENT}))
                    ((FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})))))
                 ((CIRCUM
                   ((CO-EVENT
                     ((POSITION END)
                      (OPT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (ALT END-CIRCUM
                   (((END-ADVERBIAL-4 GIVEN)
                     (END-ADVERBIAL-5 {^ CIRCUM CO-EVENT}))
                    ((END-ADVERBIAL-3 GIVEN)
                     (END-ADVERBIAL-4 {^ CIRCUM CO-EVENT}))
                    ((END-ADVERBIAL-2 GIVEN)
                     (END-ADVERBIAL-3 {^ CIRCUM CO-EVENT}))
                    ((END-ADVERBIAL-1 GIVEN)
                     (END-ADVERBIAL-2 {^ CIRCUM CO-EVENT}))
                    ((END-ADVERBIAL-1 {^ CIRCUM CO-EVENT})))))
                 ((CIRCUM
                   ((CO-EVENT
                     ((POSITION HEADER)
                      (CAT ((ALT HEADER-CAT (ADDRESS DATE))))))))
                  (ALT HEADER-CIRCUM
                   (((HEADERS ((1 GIVEN)))
                     (HEADERS
                      ((2 {^ ^ CIRCUM CO-EVENT})
                       (2 ((PUNCTUATION ((BEFORE ","))))))))
                    ((HEADERS ((1 {^ ^ CIRCUM CO-EVENT}))))))))))
              ((ALT CIRCUM-POSITION-UNSPECIFIED
                (((END-ADVERBIAL-5 GIVEN)
                  (FRONT-ADVERBIAL-2 {^ CIRCUM CO-EVENT})
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (END-ADVERBIAL-5 {^ CIRCUM CO-EVENT})
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))
                 ((END-ADVERBIAL-4 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-3 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-4 {^ CIRCUM CO-EVENT}))
                 ((END-ADVERBIAL-3 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-2 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-3 {^ CIRCUM CO-EVENT}))
                 ((END-ADVERBIAL-2 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 GIVEN) (FRONT-ADVERBIAL-1 GIVEN)
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ",")))))))))
                  (END-ADVERBIAL-2 {^ CIRCUM CO-EVENT}))
                 ((END-ADVERBIAL-1 GIVEN)
                  (FRONT-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT ((PUNCTUATION ((AFTER ","))))))))))
                 ((END-ADVERBIAL-1 {^ CIRCUM CO-EVENT})
                  (OPT
                   ((CIRCUM
                     ((CO-EVENT
                       ((SYNT-FUNCT #(UNDER DISJUNCT))
                        (PUNCTUATION ((BEFORE ","))))))))))))))))))
         (ALT RESULT-CIRCUM (:DEMO "Is there a RESULT circumstantial?")
          (((CIRCUM ((RESULT NONE))))
           ((CIRCUM
             ((RESULT GIVEN)
              (RESULT
               ((SYNT-FUNCT DISJUNCT)
                (OPT ((PUNCTUATION ((BEFORE ",")))))
                (ALT CAT-RESULT-DISJUNCT
                 (((CAT CLAUSE)
                   (ALT RESULT-MOOD
                    (((MOOD BOUND-ADVERBIAL)
                      (BINDER ((LEX ((ALT (GIVEN "so")))))))
                     ((MOOD TO-INFINITIVE) (BINDER NONE)))))))))))
            (FINAL-ADVERBIAL {^ CIRCUM RESULT}))))
         (ALT HEADER (:INDEX HEADERS)
          (((HEADERS NONE))
           ((HEADERS GIVEN) (HEADERS ((FSET (1 2))))
            (ALT LAST-HEADER
             (((HEADERS ((2 GIVEN)))
               (HEADERS ((2 ((PUNCTUATION ((AFTER "--"))))))))
              ((HEADERS ((1 GIVEN)))
               (HEADERS ((1 ((PUNCTUATION ((AFTER "--"))))))))))
            (ALT NEXT-TO-HEADER
             (((FRONT-ADVERBIAL-1 GIVEN)
               (FRONT-ADVERBIAL-1 ((PUNCTUATION ((CAPITALIZE YES))))))
              ((COMPLEX NONE)
               (SYNT-ROLES
                ((SUBJECT GIVEN)
                 (SUBJECT ((PUNCTUATION ((CAPITALIZE YES))))))))
              ((COMPLEX GIVEN)
               (ALT COMPLEX-NEXT-TO-HEADER
                
                (((DISTINCT
                   ((CAR ((SYNT-ROLES
                           ((SUBJECT GIVEN)
                            (SUBJECT
                             ((PUNCTUATION ((CAPITALIZE YES))))))))))))
                 ((DISTINCT
                   ((CAR ((DISTINCT
                           ((CAR ((SYNT-ROLES
                                   ((SUBJECT GIVEN)
                                    (SUBJECT
                                     ((PUNCTUATION
                                       ((CAPITALIZE
                                         YES)))))))))))))))))))))))))))
      (RELATERS ((FSET (TIME COND))))
      (ALT TIME-RELATER (:DEMO "Is there a time-relater?")
       (((RELATERS ((TIME NONE))))
        ((RELATERS ((TIME GIVEN)))
         (FRONT-ADVERBIAL-1 {^ RELATERS TIME})
         (RELATERS
          ((TIME ((CAT ADV) (SYNT-FUNCT CONJUNCT)
                  (PUNCTUATION ((AFTER ","))))))))))
      (ALT COND-RELATER (:DEMO "Is there a cond-relater?")
       (((RELATERS ((COND NONE))))
        ((RELATERS ((COND GIVEN)))
         (FRONT-ADVERBIAL-2 {^ RELATERS COND})
         (RELATERS ((COND ((CAT ADV) (SYNT-FUNCT CONJUNCT))))))))
      (PATTERN
       (DOTS STOP-HEADER DOTS FRONT-ADVERBIAL-1 FRONT-ADVERBIAL-2 DOTS
        START DOTS STOP-KERNEL END-ADVERBIAL-1 END-ADVERBIAL-2
        END-ADVERBIAL-3 END-ADVERBIAL-4 END-ADVERBIAL-5))
      (ALT MOOD (:INDEX MOOD)
       (:DEMO "Deciding between mood finite and non-finite")
       (((MOOD FINITE)
         (ALT FINITE (:INDEX MOOD)
          (:DEMO
           "Is the clause declarative, interrogative, relative or subordinate?")
          (((MOOD DECLARATIVE) (GENERIC-MOOD DECLARATIVE)
            (PATTERN
             ({^ HEADERS 1} {^ HEADERS 2} STOP-HEADER DOTS START
              DOTS)))
           ((MOOD INTERROGATIVE) (GENERIC-MOOD INTERROGATIVE)
            (SCOPE ((GAP YES)))
            (ALT (((MOOD WH) (DATIVE-MOVE NO)) ((MOOD YES-NO))))
            (PROCESS ((INTERROGATIVE {^ ^ MOOD})))
            (CSET ((- FRONTED-AUX)))
            (ALT AUX 
             (((FRONTED-AUX
                ((PERSON {^ ^ VERB TENSED-FEATURE PERSON})
                 (NUMBER {^ ^ VERB TENSED-FEATURE NUMBER})
                 (ENDING {^ ^ VERB TENSED-FEATURE ENDING})
                 (TENSE {^ ^ VERB TENSED-FEATURE TENSE})
                 (CAT {^ ^ VERB TENSED-FEATURE CAT})
                 (LEX {^ ^ VERB TENSED-FEATURE LEX})))))))
           ((MOOD BOUND) (GENERIC-MOOD DECLARATIVE)
            (PATTERN (STOP-HEADER DOTS BINDER DOTS START DOTS))
            (BINDER ((CAT CONJ)))
            (ALT BOUND-MOODS (:INDEX MOOD)
             (((MOOD BOUND-NOMINAL)
               (BINDER ((LEX ((ALT (GIVEN "that" "whether" "if"))))))
               (ALT BOUND-SCOPED (:INDEX SCOPED) 
                (((SCOPED NO))
                 ((SCOPED #(UNDER YES)) (BINDER ((GAP YES))))))
               (ALT MOOD-BOUND-NOMINAL (:INDEX MOOD)
                (((MOOD BOUND-NOMINAL-DECLARATIVE))
                 ((MOOD BOUND-NOMINAL-SUBJUNCTIVE) (MODALITY NONE)
                  (EPISTEMIC-MODALITY NONE) (DEONTIC-MODALITY NONE)
                  (PROCESS ((ENDING ROOT)))))))
              ((MOOD BOUND-ADVERBIAL)))))
           ((MOOD RELATIVE) (GENERIC-MOOD RELATIVE)
            (SCOPE ((GAP YES)))))))
        ((MOOD NON-FINITE) (MODALITY NONE) (EPISTEMIC-MODALITY NONE)
         (DEONTIC-MODALITY NONE)
         (ALT NON-FINITE-MOODS (:INDEX MOOD)
          (((MOOD IMPERATIVE) (GENERIC-MOOD IMPERATIVE)
            (PROCESS ((ENDING ROOT) (VOICE ACTIVE)))
            (INNERMOST-ROLE ((ALT (NONE ((GAP YES))))))
            (PATTERN (STOP-HEADER DOTS START DOTS)))
           ((PATTERN (STOP-HEADER BINDER DOTS START DOTS))
            (GENERIC-MOOD EMBEDDED-MOOD)
            (ALT NON-FINITE-BINDER
             (((BINDER NONE)) ((BINDER ((CAT CONJ))))))
            (ALT EMBEDDED-MOODS (:INDEX MOOD)
             (((MOOD PRESENT-PARTICIPLE)
               (PROCESS ((ENDING PRESENT-PARTICIPLE))))
              ((MOOD PAST-PARTICIPLE)
               (PROCESS
                ((ENDING PAST-PARTICIPLE) (TENSED-FEATURE ((GAP YES)))
                 (VOICE PASSIVE))))
              ((MOOD VERBLESS) (PROCESS ((TYPE ASCRIPTIVE) (GAP YES))))
              ((MOOD #(UNDER BARE-INFINITIVE))
               (PROCESS ((ENDING ROOT))))
              ((MOOD INFINITIVE) (PROCESS ((ENDING INFINITIVE)))
               (ALT INFINITIVE
                (((MOOD #(UNDER FOR-TO-INFINITIVE))
                  (PATTERN (STOP-HEADER DOTS FOR START DOTS))
                  (FOR ((CAT PREP) (LEX "for"))))
                 ((MOOD INFINITIVE)))))))))))))
      (CSET ((- STOP-HEADER START STOP-KERNEL)))
      (PATTERN (DOTS (* FINAL-ADVERBIAL))))))
   ((CAT ADJ))
   ((CAT ADV) (GENERIC-CAT ADV) (COMPLEX NONE)
    (ALT ADV-TYPE (:INDEX CAT)
     (((CAT #(UNDER DETENSIFIER))
       (LEX ((RALT ("quite" "pretty" "rather" "somehow")))))
      ((CAT #(UNDER INTENSIFIER)) (LEX ((RALT ("very" "extremely")))))
      ((CAT #(UNDER ADV-P)) (PATTERN (HEAD COMPL)) (CSET (COMPL))
       (HEAD ((CAT ADV))))
      ((CAT ADV)))))
   ((CAT PHRASE)) ((CAT ARTICLE)) ((CAT PRONOUN))
   ((CAT SIMPLE-CARDINAL) (COMPLEX NONE)
    (ALT CARDINAL-VALUE
     (((VALUE GIVEN)
       (CONTROL
        (AND (INTEGERP (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH)))
             (> (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH)) 0)
             (< (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH)) 11)))
       (DIGIT NO))
      ((DIGIT YES)) ((DIGIT #(UNDER ROMAN))))))
   ((CAT SIMPLE-ORDINAL) (COMPLEX NONE)
    (ALT
     (((VALUE GIVEN)
       (CONTROL
        (AND (INTEGERP (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH)))
             (> (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH)) 0)
             (< (GDP *INPUT* (ABSOLUTE-PATH '{^ VALUE} PATH)) 11)))
       (DIGIT NO))
      ((VALUE +) (LEX ((RALT ("next" "following" "subsequent")))))
      ((VALUE -) (LEX ((RALT ("preceding")))))
      ((VALUE <>) (LEX "other")) ((VALUE LAST) (LEX "last"))
      ((DIGIT YES)) ((DIGIT #(UNDER ROMAN))))))
   ((CAT COMPOUND-CARDINAL) (VALUE {^ NUMERAL VALUE})
    (NUMERAL ((CAT CARDINAL)))
    (ALT COMPOUND-CARDINAL-CAT
     (((COMPLEMENT ((CAT ADJ))) (PATTERN (NUMERAL COMPLEMENT)))
      ((COMPLEMENT ((CAT PP))) (PATTERN (NUMERAL))
       ({^}
        ((ALT COMPOUND-CARDINAL-MATRIX-CAT
          (((CAT #(UNDER COMMON))
            (PATTERN (DOTS HEAD {^ CARDINAL COMPLEMENT} DOTS)))
           ((CAT #(UNDER MEASURE))
            (PATTERN (DOTS UNIT {^ QUANTITY COMPLEMENT} DOTS)))))))))))
   ((CAT COMPOUND-ORDINAL) (VALUE {^ NUMERAL VALUE})
    (NUMERAL ((CAT ORDINAL)))
    (ALT COMPOUND-ORDINAL-CAT
     (((COMPLEMENT ((CAT ADJ))) (PATTERN (NUMERAL COMPLEMENT)))
      ((COMPLEMENT ((CAT PP))) (PATTERN (NUMERAL))
       ({^}
        ((ALT COMPOUND-ORDINAL-MATRIX-CAT
          (((CAT #(UNDER COMMON))
            (PATTERN (DOTS HEAD {^ ORDINAL COMPLEMENT} DOTS)))
           ((PATTERN (DOTS UNIT {^ QUANTITY COMPLEMENT} DOTS))
            (CAT #(UNDER MEASURE)))))))))))
   ((CAT #(UNDER SCORE)) (WIN ((CAT CARDINAL) (DIGIT YES)))
    (LOSE ((CAT CARDINAL) (DIGIT YES))) (TO ((CAT PHRASE) (LEX "-")))
    (PATTERN (WIN TO LOSE))))))) 