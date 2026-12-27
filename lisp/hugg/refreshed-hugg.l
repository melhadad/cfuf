(SETQ *U-GRAMMAR* '((ALT TOP (:INDEX CAT)
              (((CAT CLAUSE) (COMPLEX NONE) (PROCESS {^ PROC})
                (PROCESS-TYPE {^ PROCESS TYPE})
                (PARTIC {^ PARTICIPANTS})
                (ALT TRANSITIVITY
                 (((PROCESS-TYPE SIMPLE-PROCESS)
                   (PROC
                    ((TYPE ((ALT (MATERIAL EXISTENTIAL ASCRIPTIVE))))))
                   (ALT SIMPLE-PROCESS
                    (((PROCESS-TYPE MATERIAL)
                      (PARTICIPANTS ((FSET (AGENT AFFECTED))))
                      (ALT MATERIAL-SIMPLE
                       (((PROCESS ((AGENTIVE YES)))
                         (PARTIC ((AGENT GIVEN) (AGENT ((CAT NP)))))
                         (ALT
                          (((PROC ((EFFECTIVE YES)))
                            (PARTIC ((AFFECTED ((CAT NP))))))
                           ((PROC ((EFFECTIVE NO)))
                            (PARTIC ((AFFECTED NONE))))))
                         (ALT VOICE-MATERIAL
                          (((VOICE ACTIVE)
                            (PARTIC
                             ((AGENT ((SYNT-FUNCTION SUBJECT)))))
                            (SYNT-ROLES ((SUBJECT {^ ^ PARTIC AGENT})))
                            (OPT
                             (({^ ^ ^ PROC EFFECTIVE} YES)
                              (SYNT-ROLES
                               ((OBJECT {^ ^ PARTIC AFFECTED})))
                              (PARTIC
                               ((AFFECTED
                                 ((SYNT-FUNCTION OBJECT))))))))
                           ((VOICE PASSIVE)))))
                        ((PROCESS ((AGENTIVE NO) (EFFECTIVE YES)))
                         (PARTIC ((AGENT NONE)))))))
                     ((PROCESS-TYPE RELATION)
                      (PROC ((LEX ((ALT ("hyh" GIVEN))))))
                      (ALT MODE
                       (((PROCESS ((TYPE ASCRIPTIVE) (MODE EQUATIVE)))
                         (PARTIC ((FSET (IDENTIFIED IDENTIFIER)))))
                        ((PROCESS
                          ((TYPE ASCRIPTIVE) (MODE ATTRIBUTIVE)))
                         (PARTIC ((FSET (CARRIER ATTRIBUTE)))))
                        ((PROCESS ((TYPE EXISTENTIAL)))
                         (PARTIC ((LOCATED GIVEN)))
                         (PARTIC ((FSET (LOCATED LOCATION)))))))
                      (ALT RELATIONAL-SIMPLE
                       (((PROCESS-TYPE ASCRIPTIVE)
                         (ALT ASCRIPTIVE-MODE
                          (((PROC ((MODE ATTRIBUTIVE)))
                            (PARTIC
                             ((CARRIER GIVEN) (ATTRIBUTE GIVEN)))
                            (SYNT-ROLES
                             ((SUBJECT {^ ^ PARTIC CARRIER})
                              (OBJECT {^ ^ PARTIC ATTRIBUTE})))
                            (SYNT-ROLES
                             ((OBJECT
                               ((GENDER {^ ^ SUBJECT GENDER})
                                (NUMBER {^ ^ SUBJECT NUMBER})))))
                            (PARTIC
                             ((CARRIER
                               ((CAT NP) (SYNT-FUNCTION SUBJECT)))
                              (ATTRIBUTE ((CAT AP) (DEFINITE NO))))))
                           ((PROC ((MODE EQUATIVE)))
                            (PARTIC
                             ((IDENTIFIER GIVEN) (IDENTIFIED GIVEN)))
                            (SYNT-ROLES
                             ((SUBJECT {^ ^ PARTIC IDENTIFIED})
                              (OBJECT {^ ^ PARTIC IDENTIFIER})))
                            (PARTIC
                             ((IDENTIFIER ((CAT NP)))
                              (IDENTIFIED
                               ((SYNT-FUNCTION SUBJECT) (CAT NP))))))))
                         (ALT ASCRIPTIVE-EQUATIVE-PROCESS
                          (((PROC ((TYPE ASCRIPTIVE) (MODE EQUATIVE)))
                            (PARTIC
                             ((IDENTIFIED
                               ((ALT
                                 (((CAT PRONOUN)
                                   (ALT
                                    (((CAT PERSONAL-PRONOUN)
                                      ({^ ^ PROC COPULA} NO))
                                     ((CAT DEMONSTRATIVE-PRONOUN)
                                      ({^ ^ PROC COPULA} YES)))))
                                  ((CAT PROPER)
                                   (ALT
                                    ((({^ IDENTIFIER DEFINITE} YES)
                                      ({^ ^ PROC COPULA} YES))
                                     (({^ ^ ^ PROC COPULA} NO)))))
                                  ((CAT COMMON)
                                   (ALT
                                    ((({^ IDENTIFIER DEFINITE} YES)
                                      ({^ ^ PROC COPULA} NO))
                                     (({^ IDENTIFIER DEFINITE} NO)
                                      (ALT
                                       (((DEFINITE YES)
                                         ({^ ^ PROC COPULA} YES))
                                        ((DEFINITE NO)
                                         ({^ ^ PROC COPULA} YES)))))
                                     ((POSSESSOR GIVEN)
                                      (POSSESSOR-STYLE INFLECTED)
                                      ({^ IDENTIFIER DEFINITE} NO)
                                      ({^ ^ PROC COPULA} NO))))))))))))
                           ((PROC ((MODE ATTRIBUTIVE)))
                            (PARTIC
                             ((CARRIER
                               ((ALT
                                 (((DEFINITE NO)
                                   ({^ ^ ^ PROC COPULA} YES))
                                  (({^ ^ ^ TENSE} PAST)
                                   ({^ ^ ^ PROC COPULA} YES))
                                  ((DEFINITE YES)
                                   ({^ ^ ^ PROC COPULA} NO)))))))))
                           ((PROC ((MODE NONE)))))))
                        ((PROCESS-TYPE LOCATIVE)
                         (ALT LOCATIVE-MODE
                          (((PROC ((TYPE EXISTENTIAL)))
                            (PARTIC ((LOCATED GIVEN)))
                            (SYNT-ROLES
                             ((SUBJECT {^ ^ PARTIC LOCATED})))
                            (PARTIC
                             ((LOCATED ((SYNT-FUNCTION SUBJECT))))))
                           ((PROC ((TYPE NONE)))))))))))))
                  ((PROCESS-TYPE COMPOSITE))))
                (VERB {^ PROC})
                (PROC
                 ((CAT VP) (POLARITY {^ ^ POLARITY})
                  (V
                   ((LEX {^ ^ LEX}) (CAT VERB)
                    (PERSON {^ ^ ^ SYNT-ROLES SUBJECT PERSON})
                    (NUMBER {^ ^ ^ SYNT-ROLES SUBJECT NUMBER})
                    (GENDER {^ ^ ^ SYNT-ROLES SUBJECT GENDER})))))
                (ALT CIRCUM
                 (((CIRCUM NONE))
                  ((CIRCUM GIVEN)
                   (CIRCUM
                    ((CAT PHRASE)
                     (OPT MANNER
                      ((MANNER GIVEN)
                       (MANNER
                        ((CAT PP) (PREP ((LEX ((ALT ("b" GIVEN))))))
                         (NP ((CAT NP)))))))
                     (OPT LOCATION
                      ((LOCATION GIVEN)
                       (LOCATION ((CAT PP) (NP ((CAT NP)))))))
                     (OPT TIME
                      ((TIME GIVEN) (TIME ((CAT PP) (NP ((CAT NP)))))))
                     (PATTERN (MANNER TIME LOCATION)))))))
                (RALT CLAUSE-ORDER
                 (:DEMO "What is the order of the clause?")
                 (((CLAUSE-ORDER SUBJ-VERB)
                   (PATTERN
                    ({^ SYNT-ROLES SUBJECT} {^ PROC}
                     {^ SYNT-ROLES OBJECT} {^ CIRCUM})))
                  ((CLAUSE-ORDER VERB-SUBJ)
                   (PATTERN
                    ({^ PROC} {^ SYNT-ROLES SUBJECT}
                     {^ SYNT-ROLES OBJECT} {^ CIRCUM})))
                  ((CLAUSE-ORDER #(UNDER EXISTENTIAL))
                   (PATTERN
                    ({^ CIRCUM LOCATION} {^ PROC}
                     {^ SYNT-ROLES SUBJECT} {^ CIRCUM MANNER}
                     {^ CIRCUM TIME})))
                  ((CLAUSE-ORDER TIME-VSO)
                   (PATTERN
                    ({^ CIRCUM TIME} {^ PROC} {^ SYNT-ROLES SUBJECT}
                     {^ SYNT-ROLES OBJECT} {^ CIRCUM MANNER}
                     {^ CIRCUM LOCATION})))
                  ((CLAUSE-ORDER LOCATION-SVO)
                   (PATTERN
                    ({^ CIRCUM LOCATION} {^ SYNT-ROLES SUBJECT}
                     {^ PROC} {^ SYNT-ROLES OBJECT} {^ CIRCUM MANNER}
                     {^ CIRCUM TIME}))))))
               ((CAT #(UNDER NP))
                (ALT NP-GAP
                 (((GAP NONE)
                   (ALT TYPE-OF-NP (:INDEX CAT)
                    (((CAT #(UNDER NP)) (COMPLEX NONE) (GENERIC-CAT NP)
                      (ALT FUNCTIONAL-MODIFIERS
                       (((MODIFIERS NONE))
                        ((MODIFIERS GIVEN)
                         (MODIFIERS
                          ((OPT ATTRIBUTE
                            ((ATTRIBUTE GIVEN)
                             (ATTRIBUTE
                              ((CAT AP) (REALIZE-FUNCTION-AS DESCRIBER)
                               (ALT
                                REALIZE-ATTRIBUTE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS ATTRIBUTE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-ATTRIBUTE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ATTRIBUTE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ATTRIBUTE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ATTRIBUTE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ATTRIBUTE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ATTRIBUTE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ATTRIBUTE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS ATTRIBUTE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      ATTRIBUTE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ATTRIBUTE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ATTRIBUTE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ATTRIBUTE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ATTRIBUTE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ATTRIBUTE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ATTRIBUTE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS ATTRIBUTE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS ATTRIBUTE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS ATTRIBUTE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS ATTRIBUTE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-ATTRIBUTE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS ATTRIBUTE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS ATTRIBUTE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS ATTRIBUTE})))))))))))
                           (OPT PURPOSE
                            ((PURPOSE GIVEN)
                             (PURPOSE
                              ((CAT NP)
                               (ALT
                                REALIZE-PURPOSE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS PURPOSE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP ((ALT ("l" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-PURPOSE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PURPOSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PURPOSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PURPOSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PURPOSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PURPOSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PURPOSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS PURPOSE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      PURPOSE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PURPOSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PURPOSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PURPOSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PURPOSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PURPOSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PURPOSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS PURPOSE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS PURPOSE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS PURPOSE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS PURPOSE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-PURPOSE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS PURPOSE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS PURPOSE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS PURPOSE})))))))))))
                           (OPT MATERIAL
                            ((MATERIAL GIVEN)
                             (MATERIAL
                              ((CAT NP) (COUNTABLE NO)
                               (ALT
                                REALIZE-MATERIAL
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS MATERIAL}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP ((ALT ("m" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-MATERIAL-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MATERIAL})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATERIAL RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MATERIAL})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATERIAL RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MATERIAL})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATERIAL RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MATERIAL})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      MATERIAL-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MATERIAL})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATERIAL RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MATERIAL})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATERIAL RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MATERIAL})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATERIAL RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MATERIAL})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MATERIAL FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS MATERIAL}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS MATERIAL REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-MATERIAL-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS MATERIAL})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS MATERIAL})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS MATERIAL})))))))))))
                           (OPT OWNER
                            ((OWNER GIVEN)
                             (OWNER
                              ((CAT NP) (POSSESSIVE-FUNCTION YES)
                               (ALT
                                REALIZE-OWNER
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS OWNER}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-OWNER-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS OWNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS OWNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS OWNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS OWNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS OWNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS OWNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS OWNER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      OWNER-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS OWNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS OWNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS OWNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS OWNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS OWNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS OWNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS OWNER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS OWNER FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS OWNER}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS OWNER REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-OWNER-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS OWNER})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS OWNER})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS OWNER})))))))))))
                           (OPT HUMAN-RELATOR
                            ((HUMAN-RELATOR GIVEN)
                             (HUMAN-RELATOR
                              ((POSSESSIVE-FUNCTION YES)
                               (ALT
                                REALIZE-HUMAN-RELATOR
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS HUMAN-RELATOR}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-HUMAN-RELATOR-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS HUMAN-RELATOR})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      HUMAN-RELATOR-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HUMAN-RELATOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS HUMAN-RELATOR})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS HUMAN-RELATOR FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS HUMAN-RELATOR}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS HUMAN-RELATOR REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-HUMAN-RELATOR-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS HUMAN-RELATOR})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS HUMAN-RELATOR})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS HUMAN-RELATOR})))))))))))
                           (OPT PART-OF
                            ((PART-OF GIVEN)
                             (PART-OF
                              ((ALT
                                REALIZE-PART-OF
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS PART-OF}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("wm" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-PART-OF-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PART-OF})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PART-OF RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PART-OF})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PART-OF RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PART-OF})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PART-OF RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS PART-OF})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      PART-OF-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PART-OF})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PART-OF RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PART-OF})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PART-OF RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PART-OF})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PART-OF RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS PART-OF})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS PART-OF FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS PART-OF}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS PART-OF REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-PART-OF-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS PART-OF})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS PART-OF})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS PART-OF})))))))))))
                           (OPT HAS-PART
                            ((HAS-PART GIVEN)
                             (HAS-PART
                              ((CAT NP) (POSSESSIVE-FUNCTION YES)
                               (ALT
                                REALIZE-HAS-PART
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS HAS-PART}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-HAS-PART-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HAS-PART})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HAS-PART RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HAS-PART})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HAS-PART RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HAS-PART})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HAS-PART RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS HAS-PART})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      HAS-PART-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HAS-PART})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HAS-PART RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HAS-PART})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HAS-PART RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS HAS-PART})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS HAS-PART RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS HAS-PART})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS HAS-PART FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS HAS-PART}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS HAS-PART REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-HAS-PART-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS HAS-PART})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS HAS-PART})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS HAS-PART})))))))))))
                           (OPT CONTENT
                            ((CONTENT GIVEN)
                             (CONTENT
                              ((CAT NP)
                               (ALT
                                REALIZE-CONTENT
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS CONTENT}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("wm" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-CONTENT-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONTENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONTENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONTENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONTENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONTENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONTENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS CONTENT})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      CONTENT-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONTENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONTENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONTENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONTENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONTENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONTENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS CONTENT})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CONTENT FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS CONTENT}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS CONTENT REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-CONTENT-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS CONTENT})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS CONTENT})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS CONTENT})))))))))))
                           (OPT CONFIG-UNITS
                            ((CONFIG-UNITS GIVEN)
                             (CONFIG-UNITS
                              ((NUMBER PLURAL) (CAT NP)
                               (ALT
                                REALIZE-CONFIG-UNITS
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS CONFIG-UNITS}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-CONFIG-UNITS-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS CONFIG-UNITS})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      CONFIG-UNITS-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CONFIG-UNITS RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS CONFIG-UNITS})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CONFIG-UNITS FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS CONFIG-UNITS}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS CONFIG-UNITS REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-CONFIG-UNITS-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS CONFIG-UNITS})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS CONFIG-UNITS})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS CONFIG-UNITS})))))))))))
                           (OPT TYPE
                            ((TYPE GIVEN)
                             (TYPE
                              ((ALT
                                (((CAT #(UNDER AP))
                                  (REALIZE-FUNCTION-AS DESCRIBER))
                                 ((CAT NP)
                                  (REALIZE-FUNCTION-AS
                                   ((ALT (CLASSIFIER QUALIFIER)))))))
                               (ALT
                                REALIZE-TYPE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS TYPE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-TYPE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS TYPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS TYPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS TYPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS TYPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS TYPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS TYPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS TYPE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      TYPE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS TYPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS TYPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS TYPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS TYPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS TYPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS TYPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS TYPE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS TYPE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS TYPE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS TYPE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-TYPE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS TYPE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS TYPE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS TYPE})))))))))))
                           (OPT AUTHOR
                            ((AUTHOR GIVEN)
                             (AUTHOR
                              ((CAT PROPER)
                               (REALIZE-FUNCTION-AS
                                ((ALT (CLASSIFIER QUALIFIER))))
                               (ALT
                                REALIZE-AUTHOR
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS AUTHOR}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-AUTHOR-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS AUTHOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS AUTHOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS AUTHOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS AUTHOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS AUTHOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS AUTHOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS AUTHOR})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      AUTHOR-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS AUTHOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS AUTHOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS AUTHOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS AUTHOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS AUTHOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS AUTHOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS AUTHOR})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS AUTHOR FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS AUTHOR}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS AUTHOR REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-AUTHOR-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS AUTHOR})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS AUTHOR})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS AUTHOR})))))))))))
                           (OPT MANUFACTURER
                            ((MANUFACTURER GIVEN)
                             (MANUFACTURER
                              ((CAT PROPER)
                               (REALIZE-FUNCTION-AS
                                ((ALT (CLASSIFIER QUALIFIER))))
                               (ALT
                                REALIZE-MANUFACTURER
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS MANUFACTURER}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-MANUFACTURER-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MANUFACTURER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANUFACTURER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MANUFACTURER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANUFACTURER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MANUFACTURER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANUFACTURER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS MANUFACTURER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      MANUFACTURER-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MANUFACTURER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANUFACTURER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MANUFACTURER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANUFACTURER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MANUFACTURER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANUFACTURER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS MANUFACTURER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MANUFACTURER FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS MANUFACTURER}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS MANUFACTURER REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-MANUFACTURER-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS MANUFACTURER})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS MANUFACTURER})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS MANUFACTURER})))))))))))
                           (OPT PRODUCER
                            ((PRODUCER GIVEN)
                             (PRODUCER
                              ((ALT
                                (((CAT #(UNDER PRONOUN))
                                  (POSSESSIVE-FUNCTION YES))
                                 ((CAT NP))))
                               (ALT
                                REALIZE-PRODUCER
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS PRODUCER}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-PRODUCER-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PRODUCER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PRODUCER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PRODUCER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PRODUCER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PRODUCER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PRODUCER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS PRODUCER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      PRODUCER-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PRODUCER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PRODUCER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PRODUCER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PRODUCER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS PRODUCER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS PRODUCER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS PRODUCER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS PRODUCER FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS PRODUCER}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS PRODUCER REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-PRODUCER-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS PRODUCER})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS PRODUCER})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS PRODUCER})))))))))))
                           (OPT LOCATION
                            ((LOCATION GIVEN)
                             (LOCATION
                              ((ALT
                                LOCATIVE-RELATION
                                (((LOCATIVE-RELATION NONE)
                                  (ALT
                                   (((CAT #(UNDER AP)))
                                    ((CAT #(UNDER ADJ))
                                     (DEFINITE NO))))
                                  (REALIZE-FUNCTION-AS DESCRIBER))
                                 ((LOCATIVE-RELATION IN)
                                  (FUNCTIONAL-PREP ((ALT ("b" GIVEN))))
                                  (ALT
                                   (((REALIZE-FUNCTION-AS QUALIFIER))
                                    ((REALIZE-FUNCTION-AS
                                      CLASSIFIER)))))
                                 ((LOCATIVE-RELATION ON)
                                  (REALIZE-FUNCTION-AS QUALIFIER)
                                  (FUNCTIONAL-PREP "wal"))
                                 ((LOCATIVE-RELATION UNDER)
                                  (REALIZE-FUNCTION-AS QUALIFIER)
                                  (FUNCTIONAL-PREP "mtaHat"))
                                 ((LOCATIVE-RELATION NEAR)
                                  (REALIZE-FUNCTION-AS QUALIFIER)
                                  (FUNCTIONAL-PREP "leyad"))
                                 ((LOCATIVE-RELATION BEFORE)
                                  (REALIZE-FUNCTION-AS QUALIFIER)
                                  (FUNCTIONAL-PREP "lfney"))
                                 ((LOCATIVE-RELATION BEHIND)
                                  (REALIZE-FUNCTION-AS QUALIFIER)
                                  (FUNCTIONAL-PREP "AHarey"))
                                 ((LOCATIVE-RELATION DISTANCE)
                                  (REALIZE-FUNCTION-AS DESCRIBER))))
                               (ALT
                                REALIZE-LOCATION
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS LOCATION}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("in" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-LOCATION-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS LOCATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS LOCATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS LOCATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS LOCATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS LOCATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS LOCATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS LOCATION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      LOCATION-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS LOCATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS LOCATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS LOCATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS LOCATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS LOCATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS LOCATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS LOCATION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS LOCATION FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS LOCATION}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS LOCATION REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-LOCATION-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS LOCATION})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS LOCATION})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS LOCATION})))))))))))
                           (OPT INSTRUMENT
                            ((INSTRUMENT GIVEN)
                             (INSTRUMENT
                              ((ALT
                                (((CAT #(UNDER AP))
                                  (REALIZE-FUNCTION-AS CLASSIFIER))
                                 ((REALIZE-FUNCTION-AS QUALIFIER))))
                               (ALT
                                REALIZE-INSTRUMENT
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS INSTRUMENT}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-INSTRUMENT-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INSTRUMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INSTRUMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INSTRUMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INSTRUMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INSTRUMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INSTRUMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS INSTRUMENT})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      INSTRUMENT-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INSTRUMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INSTRUMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INSTRUMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INSTRUMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INSTRUMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INSTRUMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS INSTRUMENT})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS INSTRUMENT FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS INSTRUMENT}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS INSTRUMENT REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-INSTRUMENT-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS INSTRUMENT})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS INSTRUMENT})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS INSTRUMENT})))))))))))
                           (OPT CAUSE
                            ((CAUSE GIVEN)
                             (CAUSE
                              ((CAT NP)
                               (ALT
                                (((REALIZE-FUNCTION-AS QUALIFIER))
                                 ((REALIZE-FUNCTION-AS CLASSIFIER))))
                               (ALT
                                REALIZE-CAUSE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS CAUSE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-CAUSE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS CAUSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS CAUSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS CAUSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS CAUSE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      CAUSE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS CAUSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS CAUSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS CAUSE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS CAUSE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CAUSE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS CAUSE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS CAUSE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-CAUSE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS CAUSE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS CAUSE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS CAUSE})))))))))))
                           (OPT CAUSED-BY
                            ((CAUSED-BY GIVEN)
                             (CAUSED-BY
                              ((CAT NP)
                               (ALT
                                (((REALIZE-FUNCTION-AS QUALIFIER))
                                 ((REALIZE-FUNCTION-AS CLASSIFIER))))
                               (ALT
                                REALIZE-CAUSED-BY
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS CAUSED-BY}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-CAUSED-BY-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CAUSED-BY})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSED-BY RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CAUSED-BY})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSED-BY RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CAUSED-BY})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSED-BY RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS CAUSED-BY})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      CAUSED-BY-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CAUSED-BY})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSED-BY RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CAUSED-BY})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSED-BY RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS CAUSED-BY})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS CAUSED-BY RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS CAUSED-BY})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS CAUSED-BY FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS CAUSED-BY}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS CAUSED-BY REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-CAUSED-BY-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS CAUSED-BY})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS CAUSED-BY})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS CAUSED-BY})))))))))))
                           (OPT INCLUSION
                            ((INCLUSION GIVEN)
                             (INCLUSION
                              ((CAT NP) (REALIZE-FUNCTION-AS QUALIFIER)
                               (ALT
                                (((POLARITY +)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("wm" GIVEN)))))
                                 ((POLARITY -)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("bly" GIVEN)))))))
                               (ALT
                                REALIZE-INCLUSION
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS INCLUSION}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-INCLUSION-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INCLUSION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INCLUSION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INCLUSION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INCLUSION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INCLUSION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INCLUSION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS INCLUSION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      INCLUSION-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INCLUSION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INCLUSION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INCLUSION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INCLUSION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS INCLUSION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS INCLUSION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS INCLUSION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS INCLUSION FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS INCLUSION}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS INCLUSION REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-INCLUSION-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS INCLUSION})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS INCLUSION})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS INCLUSION})))))))))))
                           (OPT ACCOMPANIMENT
                            ((ACCOMPANIMENT GIVEN)
                             (ACCOMPANIMENT
                              ((CAT NP) (REALIZE-FUNCTION-AS QUALIFIER)
                               (ALT
                                (((POLARITY +)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("wm" GIVEN)))))
                                 ((POLARITY -)
                                  (FUNCTIONAL-PREP "bly"))))
                               (ALT
                                REALIZE-ACCOMPANIMENT
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS ACCOMPANIMENT}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("wm" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-ACCOMPANIMENT-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS ACCOMPANIMENT})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      ACCOMPANIMENT-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ACCOMPANIMENT RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS ACCOMPANIMENT})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS ACCOMPANIMENT FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS ACCOMPANIMENT}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS ACCOMPANIMENT REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-ACCOMPANIMENT-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS ACCOMPANIMENT})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS ACCOMPANIMENT})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS ACCOMPANIMENT})))))))))))
                           (OPT MANNER
                            ((MANNER GIVEN)
                             (MANNER
                              ((OPT
                                ((CAT AP)
                                 (REALIZE-FUNCTION-AS DESCRIBER)))
                               (ALT
                                REALIZE-MANNER
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS MANNER}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP ((ALT ("b" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-MANNER-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MANNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MANNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MANNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MANNER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      MANNER-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MANNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MANNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MANNER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MANNER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MANNER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MANNER FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS MANNER}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS MANNER REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-MANNER-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS MANNER})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS MANNER})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS MANNER})))))))))))
                           (OPT MEASURE
                            ((MEASURE GIVEN)
                             (MEASURE
                              ((REALIZE-FUNCTION-AS QUALIFIER)
                               (FUNCTIONAL-PREP "Sel")
                               (ALT
                                REALIZE-MEASURE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS MEASURE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-MEASURE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MEASURE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MEASURE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MEASURE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MEASURE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MEASURE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MEASURE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MEASURE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      MEASURE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MEASURE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MEASURE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MEASURE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MEASURE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS MEASURE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MEASURE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MEASURE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MEASURE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS MEASURE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS MEASURE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-MEASURE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS MEASURE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS MEASURE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS MEASURE})))))))))))
                           (OPT DIRECTION
                            ((DIRECTION GIVEN)
                             (DIRECTION
                              ((ALT
                                (((REALIZE-FUNCTION-AS CLASSIFIER)
                                  (CAT AP))
                                 ((REALIZE-FUNCTION-AS QUALIFIER))))))
                             (DIRECTION
                              ((ALT
                                REALIZE-DIRECTION
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS DIRECTION}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP ((ALT ("l" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-DIRECTION-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DIRECTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DIRECTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DIRECTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DIRECTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DIRECTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DIRECTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS DIRECTION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      DIRECTION-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DIRECTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DIRECTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DIRECTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DIRECTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DIRECTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DIRECTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS DIRECTION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS DIRECTION FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS DIRECTION}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS DIRECTION REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-DIRECTION-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS DIRECTION})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS DIRECTION})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS DIRECTION})))))))))))
                           (OPT TIME
                            ((TIME GIVEN)
                             (TIME ((ALT
                                     TEMPORAL-RELATION
                                     (((TEMPORAL-RELATION DURING)
                                       (ALT
                                        (((REALIZE-FUNCTION-AS
                                           QUALIFIER))
                                         ((REALIZE-FUNCTION-AS
                                           CLASSIFIER))))
                                       (FUNCTIONAL-PREP
                                        ((ALT (GIVEN "b")))))
                                      ((TEMPORAL-RELATION BEFORE)
                                       (REALIZE-FUNCTION-AS QUALIFIER)
                                       (FUNCTIONAL-PREP "lfney"))
                                      ((TEMPORAL-RELATION AFTER)
                                       (REALIZE-FUNCTION-AS QUALIFIER)
                                       (FUNCTIONAL-PREP
                                        ((ALT ("AHarey" GIVEN)))))
                                      ((TEMPORAL-RELATION BEGINNING)
                                       (REALIZE-FUNCTION-AS QUALIFIER)
                                       (FUNCTIONAL-PREP "betHilat"))))
                                    (ALT
                                     REALIZE-TIME
                                     (((POSSESSIVE-FUNCTION NONE)
                                       (REALIZE-FUNCTION-AS CLASSIFIER)
                                       (ALT
                                        (((LEX GIVEN))
                                         ((LEX
                                           {^ ADJ-DERIVATION LEX}))))
                                       ({^ ^ MODIFIERS TIME}
                                        {^ ^ CLASSIFIER}))
                                      ((REALIZE-FUNCTION-AS QUALIFIER)
                                       (POSSESSIVE-FUNCTION NONE)
                                       (CAT NP)
                                       (FUNCTIONAL-PREP
                                        ((ALT ("Sel" GIVEN))))
                                       (ALT
                                        (((FUNCTIONAL-PREP "Sel")
                                          (ALT
                                           MAKE-TIME-SHEL-PHRASE
                                           ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                              GIVEN)
                                             ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ ^ MODIFIERS TIME})
                                               (RESTRICTIVE
                                                {^ ^ ^ MODIFIERS TIME RESTRICTIVE})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP}))))))
                                            (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                              GIVEN)
                                             ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ ^ MODIFIERS TIME})
                                               (RESTRICTIVE
                                                {^ ^ ^ MODIFIERS TIME RESTRICTIVE})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP}))))))
                                            (({^ ^ SHEL-PHRASE} GIVEN)
                                             ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ ^ MODIFIERS TIME})
                                               (RESTRICTIVE
                                                {^ ^ ^ MODIFIERS TIME RESTRICTIVE})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP}))))))
                                            (({^ ^ SHEL-PHRASE}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ MODIFIERS TIME})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP})))))))))
                                         ((REALIZE-FUNCTION-AS
                                           QUALIFIER)
                                          (ALT
                                           TIME-PP
                                           ((({^ ^ QUALIFIERS QUALIFIER2}
                                              GIVEN)
                                             ({^ ^ QUALIFIERS QUALIFIER3}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ ^ MODIFIERS TIME})
                                               (RESTRICTIVE
                                                {^ ^ ^ MODIFIERS TIME RESTRICTIVE})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP}))))))
                                            (({^ ^ QUALIFIERS QUALIFIER1}
                                              GIVEN)
                                             ({^ ^ QUALIFIERS QUALIFIER2}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ ^ MODIFIERS TIME})
                                               (RESTRICTIVE
                                                {^ ^ ^ MODIFIERS TIME RESTRICTIVE})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP}))))))
                                            (({^ ^ QUALIFIER} GIVEN)
                                             ({^ ^ QUALIFIERS QUALIFIER1}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ ^ MODIFIERS TIME})
                                               (RESTRICTIVE
                                                {^ ^ ^ MODIFIERS TIME RESTRICTIVE})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP})))))
                                             ({^ ^ QUALIFIER-LIST}
                                              YES))
                                            (({^ ^ QUALIFIER}
                                              ((CAT PP)
                                               (NP
                                                {^ ^ MODIFIERS TIME})
                                               (PREP
                                                ((LEX
                                                  {^ ^ ^ MODIFIERS TIME FUNCTIONAL-PREP}))))))))))))
                                      ((POSSESSIVE-FUNCTION
                                        #(UNDER YES))
                                       (CAT NP)
                                       ({^ ^ MODIFIERS TIME}
                                        {^ ^ POSSESSOR})
                                       ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                        {^ ^ MODIFIERS TIME REALIZE-FUNCTION-AS}))
                                      ((REALIZE-FUNCTION-AS DESCRIBER)
                                       (ALT
                                        (((LEX GIVEN))
                                         ((LEX {^ ADJ-DERIVATION}))))
                                       (ALT
                                        MAKE-TIME-DESCRIBER
                                        ((({^ ^ DESCRIBERS DESCRIBER1}
                                           GIVEN)
                                          ({^ ^ DESCRIBERS DESCRIBER2}
                                           {^ ^ MODIFIERS TIME})
                                          ({^ ^ DESCRIBER-LIST} YES))
                                         (({^ ^ DESCRIBER} GIVEN)
                                          ({^ ^ DESCRIBERS DESCRIBER1}
                                           {^ ^ MODIFIERS TIME})
                                          ({^ ^ DESCRIBERS-LIST} YES))
                                         (({^ ^ DESCRIBER}
                                           {^ MODIFIERS TIME})))))))))))
                           (OPT MATTER
                            ((MATTER GIVEN)
                             (MATTER
                              ((FUNCTIONAL-PREP ((ALT ("wal" GIVEN))))
                               (ALT
                                REALIZE-MATTER
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS MATTER}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-MATTER-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MATTER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATTER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MATTER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATTER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MATTER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATTER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MATTER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      MATTER-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MATTER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATTER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MATTER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATTER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS MATTER})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS MATTER RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS MATTER})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS MATTER FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS MATTER}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS MATTER REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-MATTER-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS MATTER})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS MATTER})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS MATTER})))))))))))
                           (OPT COMPARISON
                            ((COMPARISON GIVEN)
                             (COMPARISON
                              ((REALIZE-FUNCTION-AS QUALIFIER)
                               (PUNCTUATION ((BEFORE ",")))
                               (FUNCTIONAL-PREP
                                ((ALT ("c" "cmo" GIVEN))))
                               (ALT
                                REALIZE-COMPARISON
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS COMPARISON}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-COMPARISON-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS COMPARISON})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COMPARISON RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS COMPARISON})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COMPARISON RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS COMPARISON})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COMPARISON RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS COMPARISON})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      COMPARISON-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS COMPARISON})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COMPARISON RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS COMPARISON})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COMPARISON RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS COMPARISON})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COMPARISON RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS COMPARISON})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS COMPARISON FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS COMPARISON}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS COMPARISON REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-COMPARISON-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS COMPARISON})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS COMPARISON})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS COMPARISON})))))))))))
                           (OPT ORIGIN
                            ((ORIGIN GIVEN)
                             (ORIGIN
                              ((REALIZE-FUNCTION-AS
                                ((ALT (DESCRIBER QUALIFIER))))))
                             (ORIGIN
                              ((FUNCTIONAL-PREP "m")
                               (ALT
                                REALIZE-ORIGIN
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS ORIGIN}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP ((ALT ("m" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-ORIGIN-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS ORIGIN})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ORIGIN RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS ORIGIN})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ORIGIN RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS ORIGIN})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ORIGIN RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS ORIGIN})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      ORIGIN-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS ORIGIN})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ORIGIN RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS ORIGIN})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ORIGIN RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS ORIGIN})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS ORIGIN RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS ORIGIN})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS ORIGIN FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS ORIGIN}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS ORIGIN REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-ORIGIN-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS ORIGIN})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS ORIGIN})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS ORIGIN})))))))))))
                           (OPT REPRESENTED
                            ((REPRESENTED GIVEN)
                             (REPRESENTED
                              ((FUNCTIONAL-PREP "Sel")
                               (ALT
                                REALIZE-REPRESENTED
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS REPRESENTED}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-REPRESENTED-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS REPRESENTED})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS REPRESENTED RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS REPRESENTED})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS REPRESENTED RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS REPRESENTED})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS REPRESENTED RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS REPRESENTED})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      REPRESENTED-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS REPRESENTED})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS REPRESENTED RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS REPRESENTED})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS REPRESENTED RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS REPRESENTED})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS REPRESENTED RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS REPRESENTED})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS REPRESENTED FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS REPRESENTED}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS REPRESENTED REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-REPRESENTED-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS REPRESENTED})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS REPRESENTED})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS REPRESENTED})))))))))))
                           (OPT NAME
                            ((NAME GIVEN)
                             (NAME
                              ((REALIZE-FUNCTION-AS
                                ((ALT (CLASSIFIER QUALIFIER))))
                               (FUNCTIONAL-PREP "wal Sem")
                               (ALT
                                REALIZE-NAME
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS NAME}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("wal Sem" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-NAME-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS NAME})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS NAME RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS NAME})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS NAME RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS NAME})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS NAME RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS NAME})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      NAME-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS NAME})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS NAME RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS NAME})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS NAME RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS NAME})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS NAME RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS NAME})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS NAME FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS NAME}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS NAME REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-NAME-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS NAME})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS NAME})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS NAME})))))))))))
                           (OPT DESTINATION
                            ((DESTINATION GIVEN)
                             (DESTINATION
                              ((REALIZE-FUNCTION-AS QUALIFIER)
                               (ALT
                                REALIZE-DESTINATION
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS DESTINATION}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP ((ALT ("l" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-DESTINATION-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DESTINATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DESTINATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DESTINATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DESTINATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DESTINATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DESTINATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS DESTINATION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      DESTINATION-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DESTINATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DESTINATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DESTINATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DESTINATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS DESTINATION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS DESTINATION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ MODIFIERS DESTINATION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS DESTINATION FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS DESTINATION}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS DESTINATION REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-DESTINATION-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS DESTINATION})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS DESTINATION})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS DESTINATION})))))))))))
                           (OPT RANGE
                            ((RANGE GIVEN)
                             (RANGE
                              ((ALT
                                (((CAT AP)
                                  (REALIZE-FUNCTION-AS DESCRIBER))
                                 ((REALIZE-FUNCTION-AS QUALIFIER))))
                               (ALT
                                REALIZE-RANGE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS RANGE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-RANGE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS RANGE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS RANGE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS RANGE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS RANGE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS RANGE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS RANGE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS RANGE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      RANGE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS RANGE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS RANGE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS RANGE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS RANGE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS RANGE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS RANGE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS RANGE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS RANGE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS RANGE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS RANGE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-RANGE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS RANGE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS RANGE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS RANGE})))))))))))
                           (OPT EXEPTION
                            ((EXEPTION GIVEN)
                             (EXEPTION
                              ((REALIZE-FUNCTION-AS QUALIFIER)
                               (ALT
                                REALIZE-EXEPTION
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS EXEPTION}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("milvad" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-EXEPTION-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS EXEPTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS EXEPTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS EXEPTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS EXEPTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS EXEPTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS EXEPTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS EXEPTION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      EXEPTION-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS EXEPTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS EXEPTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS EXEPTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS EXEPTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP
                                           {^ ^ ^ MODIFIERS EXEPTION})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS EXEPTION RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS EXEPTION})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS EXEPTION FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS EXEPTION}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS EXEPTION REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-EXEPTION-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS EXEPTION})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS EXEPTION})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS EXEPTION})))))))))))
                           (OPT COLOR
                            ((COLOR GIVEN)
                             (COLOR
                              ((REALIZE-FUNCTION-AS DESCRIBER)
                               (ALT
                                REALIZE-COLOR
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS COLOR}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-COLOR-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS COLOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COLOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS COLOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COLOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS COLOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COLOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS COLOR})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      COLOR-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS COLOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COLOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS COLOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COLOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS COLOR})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS COLOR RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS COLOR})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS COLOR FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS COLOR}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS COLOR REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-COLOR-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS COLOR})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS COLOR})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS COLOR})))))))))))
                           (OPT SIZE
                            ((SIZE GIVEN)
                             (SIZE
                              ((REALIZE-FUNCTION-AS DESCRIBER)
                               (ALT
                                REALIZE-SIZE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS SIZE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-SIZE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SIZE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SIZE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SIZE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SIZE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SIZE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SIZE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS SIZE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      SIZE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SIZE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SIZE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SIZE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SIZE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SIZE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SIZE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS SIZE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS SIZE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS SIZE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS SIZE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-SIZE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS SIZE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS SIZE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS SIZE})))))))))))
                           (OPT SHAPE
                            ((SHAPE GIVEN)
                             (SHAPE
                              ((REALIZE-FUNCTION-AS DESCRIBER)
                               (ALT
                                REALIZE-SHAPE
                                (((POSSESSIVE-FUNCTION NONE)
                                  (REALIZE-FUNCTION-AS CLASSIFIER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION LEX}))))
                                  ({^ ^ MODIFIERS SHAPE}
                                   {^ ^ CLASSIFIER}))
                                 ((REALIZE-FUNCTION-AS QUALIFIER)
                                  (POSSESSIVE-FUNCTION NONE)
                                  (CAT NP)
                                  (FUNCTIONAL-PREP
                                   ((ALT ("Sel" GIVEN))))
                                  (ALT
                                   (((FUNCTIONAL-PREP "Sel")
                                     (ALT
                                      MAKE-SHAPE-SHEL-PHRASE
                                      ((({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SHAPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SHAPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASES SHEL-PHRASE1}
                                         GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASE2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SHAPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SHAPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE} GIVEN)
                                        ({^ ^ SHEL-PHRASES SHEL-PHRASES1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SHAPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SHAPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ SHEL-PHRASE}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS SHAPE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP})))))))))
                                    ((REALIZE-FUNCTION-AS QUALIFIER)
                                     (ALT
                                      SHAPE-PP
                                      ((({^ ^ QUALIFIERS QUALIFIER2}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER3}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SHAPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SHAPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIERS QUALIFIER1}
                                         GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER2}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SHAPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SHAPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP}))))))
                                       (({^ ^ QUALIFIER} GIVEN)
                                        ({^ ^ QUALIFIERS QUALIFIER1}
                                         ((CAT PP)
                                          (NP {^ ^ ^ MODIFIERS SHAPE})
                                          (RESTRICTIVE
                                           {^ ^ ^ MODIFIERS SHAPE RESTRICTIVE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP})))))
                                        ({^ ^ QUALIFIER-LIST} YES))
                                       (({^ ^ QUALIFIER}
                                         ((CAT PP)
                                          (NP {^ ^ MODIFIERS SHAPE})
                                          (PREP
                                           ((LEX
                                             {^ ^ ^ MODIFIERS SHAPE FUNCTIONAL-PREP}))))))))))))
                                 ((POSSESSIVE-FUNCTION #(UNDER YES))
                                  (CAT NP)
                                  ({^ ^ MODIFIERS SHAPE}
                                   {^ ^ POSSESSOR})
                                  ({^ ^ POSSESSOR POSSESSIVE-STYLE}
                                   {^ ^ MODIFIERS SHAPE REALIZE-FUNCTION-AS}))
                                 ((REALIZE-FUNCTION-AS DESCRIBER)
                                  (ALT
                                   (((LEX GIVEN))
                                    ((LEX {^ ADJ-DERIVATION}))))
                                  (ALT
                                   MAKE-SHAPE-DESCRIBER
                                   ((({^ ^ DESCRIBERS DESCRIBER1}
                                      GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER2}
                                      {^ ^ MODIFIERS SHAPE})
                                     ({^ ^ DESCRIBER-LIST} YES))
                                    (({^ ^ DESCRIBER} GIVEN)
                                     ({^ ^ DESCRIBERS DESCRIBER1}
                                      {^ ^ MODIFIERS SHAPE})
                                     ({^ ^ DESCRIBERS-LIST} YES))
                                    (({^ ^ DESCRIBER}
                                      {^ MODIFIERS SHAPE}))))))))))))))))
                      (SYNTAX
                       ((FSET
                         (ANIMATE GENDER CASE DEFINITE PERSON PARTITIVE
                          NUMBER DISTANCE COUNTABLE))
                        (ANIMATE {^ ^ ANIMATE}) (NUMBER {^ ^ NUMBER})
                        (GENDER {^ ^ GENDER}) (CASE {^ ^ CASE})
                        (PERSON {^ ^ PERSON}) (DEFINITE {^ ^ DEFINITE})
                        (PARTITIVE {^ ^ PARTITIVE})
                        (DISTANCE {^ ^ DISTANCE})
                        (COUNTABLE {^ ^ COUNTABLE})))
                      (INDEX
                       ((FSET
                         (CONCEPT DEFINITE ANIMATE GENDER PERSON NUMBER
                          REFERENCE-NUMBER DENOTATION COUNTABLE))
                        (CONCEPT {^ ^ CONCEPT}) (ANIMATE {^ ^ ANIMATE})
                        (DEFINITE {^ ^ DEFINITE}) (NUMBER {^ ^ NUMBER})
                        (GENDER {^ ^ GENDER}) (PERSON {^ ^ PERSON})
                        (DENOTATION {^ ^ DENOTATION})
                        (REFERENCE-NUMBER {^ ^ REFERENCE-NUMBER})
                        (COUNTABLE {^ ^ COUNTABLE})))
                      (SEMANTICS
                       ((INDEX
                         ((FSET
                           (CONCEPT DEFINITE ANIMATE GENDER PERSON
                            NUMBER REFERENCE-NUMBER DENOTATION
                            COUNTABLE))
                          (CONCEPT {^ ^ ^ CONCEPT})
                          (DEFINITE {^ ^ ^ DEFINITE})
                          (ANIMATE {^ ^ ^ ANIMATE})
                          (NUMBER {^ ^ ^ NUMBER})
                          (GENDER {^ ^ ^ GENDER})
                          (PERSON {^ ^ ^ PERSON})
                          (DENOTATION {^ ^ ^ DENOTATION})
                          (REFERENCE-NUMBER {^ ^ ^ REFERENCE-NUMBER})
                          (COUNTABLE {^ ^ ^ COUNTABLE})))
                        (DESCRIBERS-LIST {^ ^ DESCRIBERS-LIST})
                        (DESCRIBERS {^ ^ DESCRIBERS})
                        (DESCRIBER {^ ^ DESCRIBER})
                        (QUALIFIER {^ ^ QUALIFIER})
                        (QUALIFIER-LIST {^ ^ QUALIFIER-LIST})
                        (QUALIFIERS {^ ^ QUALIFIERS})
                        (CLASSIFIER {^ ^ CLASSIFIER})))
                      (REFERENCE
                       ((FSET
                         (TYPE TOTAL SELECTIVE POSSESSIVE INTERROGATIVE
                          DISTANCE QUANTITATIVE EXACT ORIENTATION
                          EVALUATIVE STATUS DEGREE COMPARATIVE
                          SUPERLATIVE EVALUATION))
                        (STATUS {^ ^ STATUS}) (DEGREE {^ ^ DEGREE})
                        (TOTAL {^ ^ TOTAL}) (SELECTIVE {^ ^ SELECTIVE})
                        (POSSESSIVE {^ ^ POSSESSIVE})
                        (INTERROGATIVE {^ ^ INTERROGATIVE})
                        (DISTANCE {^ ^ DISTANCE})
                        (QUANTITATIVE {^ ^ QUANTITATIVE})
                        (EXACT {^ ^ EXACT})
                        (COMPARATIVE {^ ^ COMPARATIVE})
                        (SUPERLATIVE {^ ^ SUPERLATIVE})
                        (EVALUATION {^ ^ EVALUATION})
                        (ORIENTATION {^ ^ ORIENTATION})
                        (EVALUATIVE {^ ^ EVALUATIVE})))
                      (HEAD ((LEX {^ ^ LEX})))
                      (ALT NP-DETERMINER
                       (((DETERMINER ((LEX GIVEN)))
                         (CSET ((- DETERMINER))))
                        ((DETERMINER
                          ((DEFINITE {^ ^ DEFINITE})
                           (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                           (COUNTABLE {^ ^ SYNTAX COUNTABLE})
                           (NUMBER {^ ^ SYNTAX NUMBER})
                           (GENDER {^ ^ SYNTAX GENDER})
                           (CARDINAL {^ ^ CARDINAL})
                           (FRACTION {^ ^ FRACTION})
                           (MULTIPLIER {^ ^ MULTIPLIER})
                           (ORDINAL {^ ^ ORDINAL})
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
                           (INTERROGATIVE
                            {^ ^ REFERENCE INTERROGATIVE})
                           (ORIENTATION {^ ^ REFERENCE ORIENTATION})
                           (HEAD-DENOTATION
                            {^ ^ SEMANTICS INDEX DENOTATION})
                           (REFERENCE-NUMBER
                            {^ ^ SEMANTICS INDEX REFERENCE-NUMBER})
                           (DET-TYPE {^ ^ DET-TYPE})
                           (PARTITIVE {^ ^ PARTITIVE}))))
                        ((DETERMINER NONE))))
                      (ALT NP-TYPE (:INDEX CAT)
                       (:DEMO
                        "Is this a common noun, a pronoun or a proper noun?")
                       (((CAT COMMON) (NP-TYPE COMMON)
                         (ALT RELATIONAL-NOUNS (:INDEX {^ HEAD CAT})
                          (:DEMO
                           "Does this noun pharse has relational head?")
                          (((HEAD
                             ((CAT #(UNDER RELATIONAL-NOUN))
                              (ALT
                               (((SUBCAT GIVEN))
                                ((SUBCAT NONE)
                                 (REALIZE-LEX-ROLES
                                  ((ALT (CLAUSE DISCOURSE))))))))))
                           ((HEAD ((CAT NP-HEAD))))))
                         (ALT COMMON-DETERMINER
                          (((DETERMINER ((HEAD-CAT COMMON))))
                           ((DETERMINER NONE))))
                         (HEAD
                          ((CAT NP-HEAD) (SYNT-FUNCT HEAD)
                           (ALT COMMON-HEAD (:INDEX CAT)
                            (((LEX GIVEN) (CAT NOUN)
                              (DEFINITE {^ ^ DEFINITE})
                              (ANIMATE {^ ^ SYNTAX ANIMATE})
                              (GENDER {^ ^ SYNTAX GENDER})
                              (CASE {^ ^ SYNTAX CASE})
                              (NUMBER {^ ^ SYNTAX NUMBER}))
                             ((CAT NOUN-COMPOUND) (NISMAX NO)
                              (NUMBER {^ ^ NUMBER})
                              (DEFINITE {^ ^ DEFINITE}) (GAP NONE))
                             ((GAP GIVEN))
                             ((COMPLEX GIVEN) (CAT NP-HEAD)
                              (NUMBER {^ ^ SYNTAX NUMBER})
                              (DEFINITE {^ ^ SYNTAX DEFINITE})
                              (COMMON
                               ((CAT NOUN) (NISMAX {^ ^ NISMAX}))))))))
                         (DEFINITE {^ SYNTAX DEFINITE}) (PERSON THIRD)
                         (COUNTABLE
                          ((ALT COUNTABLE (YES #(UNDER NO))))))
                        ((CAT PRONOUN) (SEMANTICS ((CLASSIFIER NONE)))
                         (SOMEX NONE)
                         (ALT PRONOUN-DETERMINER
                          (((DETERMINER ((HEAD-CAT PRONOUN))))
                           ((DETERMINER NONE))))
                         (CSET ((- HEAD)))
                         (HEAD
                          ((CAT PRONOUN) (GENDER {^ ^ SYNTAX GENDER})
                           (NUMBER {^ ^ SYNTAX NUMBER})
                           (ANIMATE {^ ^ SYNTAX ANIMATE})
                           (CASE {^ ^ SYNTAX CASE})
                           (PRONOUN-TYPE {^ ^ PRONOUN-TYPE})
                           (DISTANCE {^ ^ SYNTAX DISTANCE})
                           (PERSON {^ ^ SYNTAX PERSON})
                           (RESTRICTIVE {^ ^ RESTRICTIVE})))
                         (ALT PRONOUN-TYPES (:INDEX CAT)
                          (:DEMO
                           "Is this a personal, demonstrative, question or quantified pronoun?")
                          (((CAT PERSONAL-PRONOUN)
                            (NP-TYPE PERSONAL-PRONOUN) (DEFINITE YES)
                            (HEAD
                             ((DEFINITE YES) (PRONOUN-TYPE PERSONAL)
                              (MARK-DEFINITE NO)))
                            (SYNTAX
                             ((ALT PERSON-ANIMATE (:INDEX PERSON)
                               (:WAIT PERSON)
                               (((PERSON THIRD)
                                 (ANIMATE ((ALT (YES NO)))))
                                ((PERSON #(UNDER FIRST)) (ANIMATE YES))
                                ((PERSON #(UNDER SECOND))
                                 (ANIMATE YES))))
                              (ALT GENDER (:INDEX GENDER)
                               (((GENDER MASCULINE))
                                ((GENDER #(UNDER FEMININE)))
                                ((GENDER NEUTER))))))
                            (SEMANTICS
                             ((DESCRIBER NONE)
                              (ALT
                               (((QUALIFIER GIVEN)
                                 (QUALIFIER ((RESTRICTIVE NO))))
                                ((QUALIFIER NONE)))))))
                           ((CAT DEMONSTRATIVE-PRONOUN)
                            (NP-TYPE DEMONSTRATIVE-PRONOUN)
                            (HEAD ((PRONOUN-TYPE DEMONSTRATIVE)))
                            (DETERMINER ((DISTANCE NONE)))
                            (SYNTAX
                             ((DEFINITE YES) (PERSON THIRD)
                              (DISTANCE ((ALT (FAR #(UNDER NEAR)))))))
                            (ALT
                             (((SYNTAX ((DISTANCE FAR)))
                               (HEAD ((MARK-DEFINITE YES))))
                              ((HEAD ((MARK-DEFINITE NO))))))
                            (SEMANTICS ((DESCRIBER NONE))))
                           ((CAT RELATIVE-PRONOUN)
                            (NP-TYPE RELATIVE-PRONOUN)
                            (DETERMINER ((DISTANCE NONE)))
                            (HEAD ((PRONOUN-TYPE RELATIVE)))
                            (SYNTAX ((PERSON THIRD))))
                           ((CAT QUANTIFIED-PRONOUN)
                            (NP-TYPE QUANTIFIED-PRONOUN)
                            (HEAD ((PRONOUN-TYPE QUANTIFIED)))
                            (SYNTAX ((PERSON THIRD) (DEFINITE NO)))
                            (ALT
                             (((SEMANTICS ((DESCRIBER NONE))))
                              ((SEMANTICS ((DESCRIBER GIVEN)))
                               (PATTERN (HEAD DESCRIBER DOTS))))))))
                         (SYNTAX
                          ((ALT PRONOUN-CASE (:WAIT CASE)
                            (:DEMO
                             "Is the pronoun subject, object or reflexive?")
                            (((CASE SUBJECTIVE))
                             ((CASE GIVEN)
                              (CASE ((ALT
                                      (OBJECTIVE REFLEXIVE))))))))))
                        ((CAT PROPER) (NP-TYPE PROPER)
                         (SYNTAX ((PERSON THIRD) (DEFINITE YES)))
                         (SOMEX NONE) (DETERMINER ((HEAD-CAT PROPER)))
                         (ALT PROPER-TYPE
                          (((CAT BASIC-PROPER) (QUALIFIER NONE)
                            (CLASSIFIER NONE)
                            (HEAD
                             ((CAT NOUN) (LEX GIVEN) (NISMAX NO)
                              (NUMBER {^ ^ SYNTAX NUMBER})
                              (GENDER {^ ^ GENDER})
                              (ALT PROPER-DEFINITE-MARK
                               ((({^ NUMBER} SINGULAR)
                                 (MARK-DEFINITE NO))
                                (({^ ^ NUMBER} PLURAL)
                                 (MARK-DEFINITE YES)))))))
                           ((CAT COMPOUND-PROPER) (CLASSIFIER NONE)
                            (HEAD
                             ((CAT #(UNDER PERSON-NAME))
                              (GENDER {^ ^ GENDER})
                              (NUMBER {^ ^ NUMBER})))))))))
                      (ALT NP-NUMBER
                       (((CARDINAL ((VALUE GIVEN)))
                         (CONTROL
                          (AND (NUMBERP
                                (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ CARDINAL VALUE}
                                  PATH)))
                               (=
                                (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ CARDINAL VALUE}
                                  PATH))
                                1)))
                         (SYNTAX ((NUMBER SINGULAR))))
                        ((FRACTION ((NUM GIVEN)))
                         (CONTROL
                          (AND (NUMBERP
                                (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ FRACTION NUM}
                                  PATH)))
                               (=
                                (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ FRACTION NUM}
                                  PATH))
                                1)))
                         (SYNTAX ((NUMBER SINGULAR))))
                        ((CARDINAL ((VALUE GIVEN)))
                         (CONTROL
                          (NUMBERP (GDP
                                    *INPUT*
                                    (ABSOLUTE-PATH
                                     '{^ CARDINAL VALUE}
                                     PATH))))
                         (SYNTAX ((NUMBER PLURAL))))
                        ((FRACTION ((NUM GIVEN)))
                         (CONTROL
                          (NUMBERP (GDP
                                    *INPUT*
                                    (ABSOLUTE-PATH
                                     '{^ FRACTION NUM}
                                     PATH))))
                         (SYNTAX ((NUMBER PLURAL) (COUNTABLE YES))))
                        ((SYNTAX
                          ((NUMBER SINGULAR)
                           (COUNTABLE ((ALT (YES NO)))))))
                        ((SYNTAX
                          ((NUMBER #(UNDER DUAL))
                           (REFERENCE-NUMBER ((ALT (SINGLE DUAL)))))))
                        ((SYNTAX ((NUMBER #(UNDER PLURAL)))))))
                      (OPT DET-DISTANCE
                       ((DETERMINER
                         ((DISTANCE {^ ^ SYNTAX DISTANCE})))))
                      (ALT POSSESSOR (:INDEX POSSESSIVE-STYLE)
                       (:DEMO "Is there a possessor?")
                       (((POSSESSOR NONE))
                        ((POSSESSOR GIVEN)
                         (POSSESSOR
                          ((CAT NP) (SYNT-FUNCT POSSESSOR)
                           (POSSESSIVE-STYLE {^ ^ POSSESSIVE-STYLE})))
                         (ALT POSSESSIVE-STYLE
                          (((POSSESSIVE-STYLE
                             ((ALT (CONSTRUCT CLASSIFIER))))
                            (HEAD ((NISMAX YES))) (DISTANCE NONE)
                            (POSSESSOR
                             ((ALT
                               (((CAT COMMON))
                                ((CAT #(UNDER PRONOUN))
                                 (DEFINITE YES))))))
                            (POSSESSOR ((SYNT-FUNCT POSSESSOR)))
                            (SOMEX {^ POSSESSOR}))
                           ((POSSESSIVE-STYLE ((ALT (PP QUALIFIER))))
                            (SHEL-PHRASE
                             ((CAT PP) (PREP ((LEX "Sel")))
                              (NP {^ ^ POSSESSOR}))))
                           ((POSSESSIVE-STYLE DOUBLE-GENITIVE)
                            (DEFINITE YES)
                            (SOMEX
                             ((CAT PERSONAL-PRONOUN)
                              (SYNTAX ((CASE OBJECTIVE)))
                              (GENDER {^ ^ POSSESSOR GENDER})
                              (NUMBER {^ ^ POSSESSOR NUMBER})
                              (PERSON {^ ^ POSSESSOR PERSON})))
                            (SHEL-PHRASE
                             ((CAT PP) (PREP ((LEX "Sel")))
                              (NP {^ ^ POSSESSOR})))))))))
                      (SEMANTICS
                       ((ALT DESCRIBER
                         (:DEMO
                          "Check is there are describers - determine pattern")
                         (:INDEX DESCRIBERS)
                         (((DESCRIBER NONE) (DESCRIBERS NONE))
                          ((ALT
                            (((DESCRIBER GIVEN))
                             ((DESCRIBERS GIVEN)
                              (DESCRIBERS-LIST INPUT))))
                           (DESCRIBER
                            ((NUMBER {^ ^ ^ SYNTAX NUMBER})
                             (GENDER {^ ^ ^ SYNTAX GENDER})
                             (DEFINITE {^ ^ ^ SYNTAX DEFINITE})
                             (MARK-DEFINITE {^ ^ ^ MARK-DEFINITE})
                             (ALT DESCRIBER-CAT
                              (((CAT AP))
                               ((CAT ADJ)
                                (DEFINITE NO)
                                (MODIFIER NONE))))))
                           (ALT DESCRIBERS-LIST
                            (:INDEX DESCRIBERS-LIST)
                            (((DESCRIBERS-LIST NONE)
                              ({^ DESCRIBERS} {^ DESCRIBER}))
                             ((DESCRIBERS-LIST GIVEN)
                              (DESCRIBERS
                               ((CAT PHRASE)
                                (DEFINITE {^ ^ DEFINITE})
                                (GENDER {^ ^ GENDER})
                                (NUMBER {^ ^ NUMBER})
                                (DESCRIBERS-LIST {^ ^ DESCRIBERS-LIST})
                                (ALT
                                 (((DESCRIBERS-LIST YES)
                                   (PATTERN
                                    ({^ ^ DESCRIBER}
                                     DOTS
                                     DESCRIBER1
                                     DOTS)))
                                  ((DESCRIBERS-LIST INPUT)
                                   (PATTERN (DESCRIBER1 DOTS)))))
                                (ALT
                                 DESNUM
                                 (((DESCRIBER2 GIVEN)
                                   (DESCRIBER2
                                    ((NUMBER {^ ^ ^ SYNTAX NUMBER})
                                     (GENDER {^ ^ ^ SYNTAX GENDER})
                                     (DEFINITE {^ ^ ^ SYNTAX DEFINITE})
                                     (MARK-DEFINITE
                                      {^ ^ ^ MARK-DEFINITE})
                                     (ALT
                                      DESCRIBER-CAT
                                      (((CAT AP))
                                       ((CAT ADJ)
                                        (DEFINITE NO)
                                        (MODIFIER NONE))))))
                                   (DESCRIBER1
                                    ((NUMBER {^ ^ ^ SYNTAX NUMBER})
                                     (GENDER {^ ^ ^ SYNTAX GENDER})
                                     (DEFINITE {^ ^ ^ SYNTAX DEFINITE})
                                     (MARK-DEFINITE
                                      {^ ^ ^ MARK-DEFINITE})
                                     (ALT
                                      DESCRIBER-CAT
                                      (((CAT AP))
                                       ((CAT ADJ)
                                        (DEFINITE NO)
                                        (MODIFIER NONE))))))
                                   (OPT
                                    PUNCT-DESCRIBER
                                    ((DESCRIBERS-LIST YES)
                                     ({^ ^ DESCRIBER}
                                      ((PUNCTUATION ((AFTER ",")))))))
                                   (PATTERN (DOTS CONJ DESCRIBER2)))
                                  ((DESCRIBER1 GIVEN)
                                   (DESCRIBER1
                                    ((NUMBER {^ ^ ^ SYNTAX NUMBER})
                                     (GENDER {^ ^ ^ SYNTAX GENDER})
                                     (DEFINITE {^ ^ ^ SYNTAX DEFINITE})
                                     (MARK-DEFINITE
                                      {^ ^ ^ MARK-DEFINITE})
                                     (ALT
                                      DESCRIBER-CAT
                                      (((CAT AP))
                                       ((CAT ADJ)
                                        (DEFINITE NO)
                                        (MODIFIER NONE))))))
                                   (OPT
                                    ((DESCIRBERS-LIST YES)
                                     (PATTERN
                                      (DOTS CONJ DESCRIBER1)))))))
                                (CONJ
                                 ((CAT CONJ)
                                  (LEX ((ALT (GIVEN "V"))))))))))))))))
                      (SEMANTICS
                       ((ALT CLASSIFIER
                         (:DEMO "Is there a classifier?")
                         (((CLASSIFIER NONE))
                          ((CLASSIFIER
                            ((ALT CLASSIFIER-CAT (:INDEX CAT)
                              (((CAT COMMON)) ((CAT PROPER))
                               ((CAT NP-HEAD))))
                             (SYNT-FUNCT CLASSIFIER)))
                           ({^ HEAD} ((NISMAX YES)))
                           ({^ CLASSIFIER} {^ SOMEX}))
                          ((CLASSIFIER
                            ((ALT
                              (((CAT AP)) ((CAT ADJ) (DEFINITE NO))))
                             (SYNT-FUNCT CLASSIFIER)
                             (GENDER {^ ^ ^ SYNTAX GENDER})
                             (NUMBER {^ ^ ^ SYNTAX NUMBER})
                             (DEFINITE {^ ^ ^ SYNTAX DEFINITE})
                             (MARK-DEFINITE {^ ^ ^ MARK-DEFINITE})))
                           ({^ CLASSIFIER} {^ NCA-DESCRIBER}))))))
                      (SEMANTICS
                       ((ALT QUALIFIER
                         (:DEMO
                          "Is there a qualifier? Is it a PP or a clause?")
                         (((QUALIFIER NONE) (QUALIFIER-LIST NONE))
                          ((QUALIFIER GIVEN)
                           (QUALIFIER
                            ((SYNT-FUNCTION QUALIFIER)
                             (ALT QUALIFIER-CAT (:INDEX CAT)
                              (((CAT PP)
                                (RESTRICTIVE ((ALT (YES NO))))
                                (NP
                                 ((SYNTAX {^ ^ SYNTAX})
                                  (SEMANTICS {^ ^ SEMANTICS})
                                  (LEX {^ ^ LEX}))))
                               ((CAT LIST)) ((CAT CLAUSE))))
                             (ALT QUALIFIER-RESTRICTIVE
                              (:INDEX RESTRICTIVE)
                              (((RESTRICTIVE YES)
                                (PUNCTUATION ((BEFORE NONE))))
                               ((RESTRICTIVE NO)
                                (PUNCTUATION
                                 ((BEFORE ",") (AFTER ","))))))))
                           (OPT
                            ((QUALIFIER ((PREP ((LEX "Sel")))))
                             (QUALIFIER {^ SHEL-PHRASE})))
                           (ALT
                            (((QUALIFIER-LIST NONE)
                              ({^ QUALIFIERS} {^ QUALIFIER}))
                             ((QUALIFIER-LIST YES)
                              (QUALIFIERS
                               ((PATTERN
                                 ({^ ^ QUALIFIER}
                                  QUALIFIER1
                                  QUALIFIER2))))
                              (QUALIFIERS
                               ((CAT PHRASE)
                                (OPT
                                 ((QUALIFIER1 GIVEN)
                                  (QUALIFIER1
                                   ((SYNT-FUNCTION QUALIFIER)
                                    (ALT
                                     QUALIFIER-CAT
                                     (:INDEX CAT)
                                     (((CAT PP)
                                       (RESTRICTIVE ((ALT (YES NO))))
                                       (NP
                                        ((SYNTAX {^ ^ SYNTAX})
                                         (SEMANTICS {^ ^ SEMANTICS})
                                         (LEX {^ ^ LEX}))))
                                      ((CAT LIST))
                                      ((CAT CLAUSE))))
                                    (ALT
                                     QUALIFIER-RESTRICTIVE
                                     (:INDEX RESTRICTIVE)
                                     (((RESTRICTIVE YES)
                                       (PUNCTUATION ((BEFORE NONE))))
                                      ((RESTRICTIVE NO)
                                       (PUNCTUATION
                                        ((BEFORE ",")
                                         (AFTER ","))))))))))
                                (OPT
                                 ((QUALIFIER2 GIVEN)
                                  (QUALIFIER2
                                   ((SYNT-FUNCTION QUALIFIER)
                                    (ALT
                                     QUALIFIER-CAT
                                     (:INDEX CAT)
                                     (((CAT PP)
                                       (RESTRICTIVE ((ALT (YES NO))))
                                       (NP
                                        ((SYNTAX {^ ^ SYNTAX})
                                         (SEMANTICS {^ ^ SEMANTICS})
                                         (LEX {^ ^ LEX}))))
                                      ((CAT LIST))
                                      ((CAT CLAUSE))))
                                    (ALT
                                     QUALIFIER-RESTRICTIVE
                                     (:INDEX RESTRICTIVE)
                                     (((RESTRICTIVE YES)
                                       (PUNCTUATION ((BEFORE NONE))))
                                      ((RESTRICTIVE NO)
                                       (PUNCTUATION
                                        ((BEFORE ",")
                                         (AFTER ","))))))))))))))))))))
                      (ALT NP-CASE (:INDEX (SYNTAX CASE)) (:WAIT CASE)
                       (((SYNTAX ((CASE SUBJECTIVE))))
                        ((SYNTAX ((CASE GIVEN)))
                         (SYNTAX
                          ((CASE ((ALT (OBJECTIVE REFLEXIVE)))))))
                        ((SYNTAX ((CASE #(UNDER POSSESSIVE)))))))
                      (DETERMINER
                       ((ALT CHECK-DET-QUANT-FEATURES
                         (((DEFINITE #(UNDER INDEF)) (DETERMINERS YES))
                          ((TOTAL NONE) (DISTANCE NONE) (STATUS NONE)
                           (DET-TYPE NONE) (SELECTIVE NONE)
                           (DETERMINERS NONE))
                          ((DETERMINERS YES))))
                        (ALT QUANTITATIVE
                         (((ORIENTATION NONE) (SUPERLATIVE NO)
                           (COMPARATIVE NO) (CARDINAL NONE)
                           (EVALUATION NONE) (EVALUATIVE NO)
                           (FRACTION NONE) (MULTIPLIER NONE)
                           (PARTITIVE NO) (QUANTITATIVE NO)
                           (QUANTIFIER NONE))
                          ((QUANTITATIVE YES)
                           (ALT EXACT
                            (((EXACT NO) (QUANTIFIER YES)
                              (CARDINAL NONE) (FRACTION NONE)
                              (MULTIPLIER NONE)
                              (ALT
                               (((HEAD-CAT COMMON))
                                ((HEAD-CAT PROPER))
                                ((HEAD-CAT PRONOUN) (PARTITIVE YES)))))
                             ((EXACT YES)))))))
                        (ALT REALIZE-TOTAL
                         (((DETERMINERS NONE) (ORDINAL NONE)
                           (QUANTITATIVE NO))
                          ((ALT TOTAL-REALIZE-AS (:INDEX TOTAL)
                            (((TOTAL NONE) (TOTAL-REALIZE-AS NONE))
                             ((TOTAL #(UNDER +))
                              (ALT
                               (((NUMBER PLURAL))
                                ((COUNTABLE NO) (NUMBER SINGULAR))))
                              (DEFINITE #(UNDER YES))
                              (MARK-DEFINITE YES)
                              (TOTAL-REALIZED-AS PARTITIVE)
                              (PARTITIVE-PHRASE ((TYPE TOTAL)))
                              (PARTITIVE YES))
                             ((TOTAL #(UNDER +)) (NUMBER SINGULAR)
                              (DEFINITE NO) (COUNTABLE YES)
                              (PARTITIVE NO) (QUANTIFIER NONE)
                              (PRE-DET ((TYPE TOTAL)))
                              (TOTAL-REALIZED-AS PRE-DET))
                             ((TOTAL #(UNDER +))
                              (DEFINITE #(UNDER INDEF))
                              (TOTAL-REALIZED-AS POST-DET)
                              (DET-TYPE GENERALIZING))
                             ((TOTAL #(UNDER +))
                              (ALT
                               (((NUMBER PLURAL))
                                ((COUNTABLE #(UNDER NO)))))
                              (DEFINITE NO)
                              (ALT
                               (((CARDINAL GIVEN) (NUMBER PLURAL))
                                ((FRACTION GIVEN)
                                 (COUNTABLE #(UNDER NO)))
                                ((ORIENTATION #(UNDER +))
                                 (DEGREE NONE))))
                              (PRE-DET ((TYPE TOTAL)))
                              (TOTAL-REALIZED-AS PRE-DET))
                             ((TOTAL #(UNDER -)) (DEFINITE NO)
                              (NUMBER SINGULAR) (PARTITIVE NO)
                              (PRE-DET ((TYPE TOTAL)))
                              (TOTAL-REALIZED-AS PRE-DET))
                             ((TOTAL #(UNDER -)) (DEFINITE YES)
                              (ALT
                               (((NUMBER PLURAL)) ((COUNTABLE NO))))
                              (PARTITIVE YES)
                              (TOTAL-REALIZED-AS PARTITIVE)
                              (PARTITIVE-PHRASE
                               ((TYPE TOTAL)
                                (TOTAL -)
                                (GENDER {^ ^ GENDER})))))))))
                        (ALT PRE-DET-TYPE
                         (((TOTAL NONE))
                          ((TOTAL-REALIZED-AS PARTITIVE))
                          ((TOTAL-REALIZED-AS POST-DET))
                          ((PRE-DET ((TYPE TOTAL))) (PARTITIVE NO)
                           (PRE-QUANTIFIER NONE) (POST-QUANTIFIER NONE)
                           (ALT TOTAL+-
                            (((TOTAL +)
                              (PRE-DET
                               ((CAT ARTICLE)
                                (LEX "cl")
                                (NISMAX YES))))
                             ((TOTAL -)
                              (PRE-DET
                               ((CAT ARTICLE)
                                (LEX ((RALT ("Af" "Sum"))))
                                (NISMAX YES)))))))))
                        (ALT DEICTIC
                         (((STATUS NONE) (DEICTIC NONE))
                          ((CONTROL
                            (STRINGP (GDP
                                      *INPUT*
                                      (ABSOLUTE-PATH
                                       '{^ STATUS}
                                       PATH))))
                           (DEICTIC
                            ((CAT AP) (NUMBER {^ ^ NUMBER})
                             (GENDER {^ ^ GENDER})
                             (DEFINITE {^ ^ DEFINITE})
                             (MARK-DEFINITE {^ ^ ^ MARK-DEFINITE})
                             (LEX {^ ^ STATUS}))))
                          ((STATUS GIVEN)
                           (ALT
                            (((STATUS SAME) ({^ ^ DEFINITE} YES)
                              ({^ ^ MARK-DEFINITE} ((ALT (NO YES))))
                              ({^ ^ DISTANCE} NONE)
                              (PRE-DET ((CAT ARTICLE)))
                              (ALT
                               (((GENDER MASCULINE)
                                 (ALT
                                  (((NUMBER SINGULAR)
                                    (PRE-DET ((LEX "Ooto"))))
                                   ((NUMBER PLURAL)
                                    (PRE-DET ((LEX "Ootam")))))))
                                ((GENDER FEMININE)
                                 (ALT
                                  (((NUMBER SINGULAR)
                                    (PRE-DET ((LEX "Ootah"))))
                                   ((NUMBER PLURAL)
                                    (PRE-DET ((LEX "Ootan")))))))))))))
                          ((DEICTIC
                            ((TYPE {^ ^ STATUS}) (GENDER {^ ^ GENDER})
                             (NUMBER {^ ^ NUMBER})
                             (DEFINITE {^ ^ ^ SYNTAX DEFINITE})
                             (ALT DEICTIC-TYPE (:INDEX TYPE)
                              (((LEX GIVEN))
                               ((TYPE DIFFERENT)
                                (CAT AP)
                                (POSITION END)
                                (LEX "AHer"))
                               ((TYPE SPECIFIC)
                                (CAT AP)
                                (LEX "mesuyam"))
                               ((TYPE MENTIONED)
                                (CAT AP)
                                (DEFINITE YES)
                                (LEX "medubar"))
                               ((TYPE RECENT)
                                (CAT AP)
                                (DEFINITE YES)
                                (LEX "noxaHy"))
                               ((TYPE USUAL)
                                (CAT AP)
                                (POSITION END)
                                (LEX "ragyl"))
                               ((TYPE ENTIRE)
                                (CAT PHRASE)
                                (DEFINITE YES)
                                (PATTERN (COL PRONOUN))
                                (CSET ((- PRONOUN)))
                                (COL ((CAT PHRASE) (LEX "col")))
                                (PRONOUN
                                 ((CAT PRONOUN)
                                  (CASE OBJECTIVE)
                                  (PRONOUN-TYPE PERSONAL)
                                  (GENDER {^ ^ GENDER})
                                  (NUMBER {^ ^ NUMBER})
                                  (PERSON {^ ^ PERSON})))))))))))
                        (OPT ORDINAL
                         ((ORDINAL GIVEN)
                          (ALT ORDINAL
                           (((ORDINAL NONE))
                            ((ORDINAL GIVEN)
                             (ALT ORDINAL-NUMBER-CONSTRAINTS
                              (((ORDINAL
                                 ((VALUE ((ALT (1 - + LAST <>))))))
                                (ALT
                                 (((NUMBER PLURAL) (COUNTABLE YES))
                                  ((COUNTABLE NO)))))
                               ((CARDINAL NONE)
                                (QUANTIFIER NONE)
                                (NUMBER SINGULAR)
                                (COUNTABLE YES))))
                             (ALT
                              (((ORDINAL
                                 ((ALT
                                   (((CONTROL
                                      (INTEGERP
                                       (GDP
                                        *INPUT*
                                        (ABSOLUTE-PATH
                                         '{^ VALUE}
                                         PATH)))))
                                    ((VALUE NONE))))))
                                (ORDINAL
                                 ((CAT ORDINAL)
                                  (GENDER {^ ^ GENDER})
                                  (NUMBER {^ ^ NUMBER})
                                  (DEFINITE {^ ^ DEFINITE})
                                  (MARK-DEFINITE
                                   {^ ^ MARK-DEFINITE}))))
                               ((ORDINAL
                                 ((CAT AP)
                                  (GENDER {^ ^ GENDER})
                                  (NUMBER {^ ^ NUMBER})
                                  (DEFINITE {^ ^ DEFINITE})
                                  (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                                  (ALT
                                   ORDINAL-VALUE
                                   (((VALUE +)
                                     (DEFINITE YES)
                                     (MARK-DEFINITE YES)
                                     (LEX "bA"))
                                    ((VALUE -) (LEX "kodem"))
                                    ((VALUE <>) (LEX "AHer"))
                                    ((VALUE ?)
                                     (DEFINITE YES)
                                     (LEX "my yodew camah"))
                                    ((VALUE LAST)
                                     (LEX "AHaron"))))))))))))))
                        (ALT DETERMINER-TYPES
                         (((DISTANCE NONE) (DET-TYPE NONE)
                           (SELECTIVE NONE))
                          ((DISTANCE GIVEN) (DET-TYPE DEMONSTRATIVE)
                           (DEFINITE YES)
                           (ALT DEMONSTRATIVES
                            (((DISTANCE NONE))
                             ((DISTANCE GIVEN) (DEFINITE YES)
                              (SELECTIVE NONE) (INTERROGATIVE NO)
                              (ALT
                               (((POSSESSOR NONE))
                                ((POSSESSIVE-STYLE PP))))
                              (ALT
                               (((DISTANCE NEAR)
                                 (POST-DET
                                  ((CAT PHRASE)
                                   (MARK-DEFINITE
                                    {^ ^ ^ MARK-DEFINITE})
                                   (PATTERN (DOTS ZE))
                                   (CSET ((- ZE)))
                                   (ZE
                                    ((CAT DEMONSTRATIVE-PRONOUN)
                                     (DISTANCE NEAR)
                                     (PRONOUN-TYPE DEMONSTRATIVE)
                                     (GENDER {^ ^ ^ GENDER})
                                     (NUMBER {^ ^ ^ NUMBER})))
                                   (ALT
                                    (((MARK-DEFINITE YES)
                                      (PATTERN (HA ZE))
                                      (HA
                                       ((CAT ARTICLE) (DEFINITE YES))))
                                     ((MARK-DEFINITE NO)
                                      (PATTERN (ZE))))))))
                                ((DISTANCE #(UNDER FAR))
                                 (RALT
                                  ((({^ ^ MARK-DEFINITE}
                                     ((ALT (YES NO))))
                                    (PRE-DET ((CAT ARTICLE)))
                                    (ALT
                                     (((GENDER MASCULINE)
                                       (ALT
                                        (((NUMBER SINGULAR)
                                          (PRE-DET ((LEX "Ooto"))))
                                         ((NUMBER PLURAL)
                                          (PRE-DET ((LEX "Ootam")))))))
                                      ((GENDER FEMININE)
                                       (ALT
                                        (((NUMBER SINGULAR)
                                          (PRE-DET ((LEX "Ootah"))))
                                         ((NUMBER PLURAL)
                                          (PRE-DET
                                           ((LEX "Ootan"))))))))))
                                   (({^ ^ MARK-DEFINITE} YES)
                                    (POST-DET
                                     ((CAT PHRASE)
                                      (PATTERN (HA HU))
                                      (CSET ((- HU)))
                                      (HA
                                       ((CAT ARTICLE) (DEFINITE YES)))
                                      (HU
                                       ((CAT PRONOUN)
                                        (PRONOUN-TYPE DEMONSTRATIVE)
                                        (DISTANCE FAR)
                                        (PERSON THIRD)
                                        (GENDER {^ ^ ^ GENDER})
                                        (NUMBER
                                         {^ ^ ^ NUMBER})))))))))))))))
                          ((DISTANCE NONE) (DET-TYPE SUCH)
                           (SELECTIVE NONE)
                           (DEFINITE ((ALT (NO INDEF))))
                           (POST-DET
                            ((CAT PP) (PREP ((LEX "c")))
                             (NP
                              ((CAT DEMONSTRATIVE-PRONOUN)
                               (PRONOUN-TYPE DEMONSTRATIVE)
                               (NUMBER {^ ^ ^ NUMBER})
                               (GENDER {^ ^ ^ GENDER})))
                             (CSET ((- NP))))))
                          ((SELECTIVE #(UNDER YES))
                           (DET-TYPE SELECTIVE) (DISTANCE NONE)
                           (DEFINITE ((ALT (NO INDEF))))
                           (COUNTABLE YES)
                           (ALT SELECTIVE-NUMBER
                            (((NUMBER SINGULAR) (CARDINAL NONE)
                              (POST-DET ((CAT ARTICLE)))
                              (ALT
                               (((GENDER MASCULINE)
                                 (POST-DET ((LEX "EHad"))))
                                ((GENDER FEMININE)
                                 (POST-DET ((LEX "AHat")))))))
                             ((NUMBER PLURAL) (CARDINAL NONE)
                              (ALT
                               (((DEFINITE #(UNDER INDEF))
                                 (PRE-DET
                                  ((CAT ARTICLE)
                                   (PATTERN (INDEF-ART HEAD))
                                   (HEAD
                                    ((CAT PHRASE) (LEX "camah"))))))
                                ((GENDER MASCULINE)
                                 (POST-DET
                                  ((LEX "AHadym") (CAT ARTICLE))))
                                ((GENDER FEMININE)
                                 (POST-DET
                                  ((LEX "AHadot") (CAT ARTICLE)))))))
                             ((CARDINAL GIVEN)
                              (PRE-DET
                               ((CAT ARTICLE) (LEX "eyzeh")))))))
                          ((DET-TYPE SORT-OF) (DISTANCE NONE)
                           (ALT
                            (((DEFINITE NO)
                              (PRE-DET ((CAT ARTICLE) (LEX "min"))))
                             ((DEFINITE INDEF)
                              (PRE-DET
                               ((CAT ARTICLE)
                                (PATTERN (INDEF-ART HEAD))
                                (HEAD ((CAT PHRASE) (LEX "min")))))))))
                          ((DET-TYPE GENERALIZING)
                           (TOTAL-REALIZED-AS POST-DET) (DISTANCE NONE)
                           (DEFINITE ((ALT (INDEF NO))))
                           (ALT
                            (((GENDER MASCULINE)
                              (ALT
                               (((NUMBER SINGULAR)
                                 (POST-DET
                                  ((CAT ARTICLE) (LEX "clSehu"))))
                                ((NUMBER PLURAL)
                                 (POST-DET
                                  ((CAT ARTICLE) (LEX "clSehem")))))))
                             ((GENDER FEMININE)
                              (ALT
                               (((NUMBER SINGULAR)
                                 (POST-DET
                                  ((CAT ARTICLE) (LEX "clSehy"))))
                                ((NUMBER PLURAL)
                                 (POST-DET
                                  ((CAT ARTICLE)
                                   (LEX "clSehen"))))))))))))
                        (ALT CARDINAL-FRACTION-QUANTIFIER
                         (((CARDINAL NONE) (FRACTION NONE))
                          ((CARDINAL GIVEN)
                           (CARDINAL
                            ((CAT CARDINAL) (PARTITIVE {^ ^ PARTITIVE})
                             (GENDER {^ ^ GENDER})
                             (DEFINITE {^ ^ DEFINITE})))
                           (ALT
                            (((FRACTION GIVEN) (PARTITIVE YES)
                              (DEFINITE YES)
                              (PARTITIVE-PHRASE ((TYPE FRACTION))))
                             ((TOTAL +)) ((PARTITIVE NO))))
                           (ALT CARDINAL
                            (((CARDINAL GIVEN)
                              (ALT EXACT-CARDINAL
                               (((EXACT YES)
                                 (CARDINAL ((VALUE GIVEN)))
                                 (CARDINAL
                                  ((DIGIT ((ALT (NO YES))))
                                   (DEFINITE {^ ^ DEFINITE})
                                   (GENDER {^ ^ GENDER})))
                                 (ALT
                                  (((CONTROL
                                     (AND
                                      (NUMBERP
                                       (GDP
                                        *INPUT*
                                        (ABSOLUTE-PATH
                                         '{^ CARDINAL VALUE}
                                         PATH)))
                                      (=
                                       (GDP
                                        *INPUT*
                                        (ABSOLUTE-PATH
                                         '{^ CARDINAL VALUE}
                                         PATH))
                                       1)))
                                    (CARDINAL ((CAT CARDINAL))))
                                   ((CONTROL
                                     (NUMBERP
                                      (GDP
                                       *INPUT*
                                       (ABSOLUTE-PATH
                                        '{^ CARDINAL VALUE}
                                        PATH))))
                                    (CARDINAL
                                     ((CAT CARDINAL)
                                      (ALT
                                       CARDINAL-WO-GAP
                                       ((({^ ^ HEAD GAP} NONE)
                                         ({^ ^ HEAD CASE} OBJECTIVE)
                                         (DEFINITE {^ ^ DEFINITE})
                                         (ALT
                                          CARDINAL-FORM
                                          (((VALUE 2) (NISMAX YES))
                                           ((VALUE GIVEN)
                                            (ALT
                                             (((DEFINITE NO)
                                               (NISMAX NO))
                                              ((DEFINITE YES)
                                               (NISMAX YES))))))))
                                        (({^ HEAD GAP} #(UNDER YES))
                                         (NISMAX NO))))))))))
                                ((EXACT NO)))))
                             ((CARDINAL NONE)))))
                          ((CARDINAL GIVEN) (CARDINAL ((CAT CARDINAL)))
                           ({^ HEAD} ((GAP #(UNDER YES)))))
                          ((CARDINAL GIVEN) (PARTITIVE #(UNDER YES))
                           (CARDINAL
                            ((CAT CARDINAL) (GENDER {^ ^ GENDER}))))
                          ((FRACTION GIVEN)
                           (FRACTION
                            ((ALT
                              (((DEN 2)
                                (NUM 1)
                                (FRACTION-AS PARTITIVE)
                                (CAT QUANT-PARTITIVE)
                                (LEX "maHaZyt"))
                               ((CAT FRACTION)))))))))
                        (ALT MULTIPLIER
                         (((MULTIPLIER NONE))
                          ((MULTIPLIER GIVEN)
                           (ALT
                            (((COUNTABLE YES) (NUMBER PLURAL))
                             ((COUNTABLE NO))
                             ((COUNTABLE YES) (NUMBER SINGULAR)
                              (HEAD-DENOTATION QUANTITY))))
                           (MULTIPLIER
                            ((CAT PHRASE)
                             (ALT
                              (((VALUE 1)
                                (CAT PHRASE)
                                (LEX "pawam AHat"))
                               ((VALUE 2)
                                (CAT PHRASE)
                                (LEX
                                 ((RALT ("ciflayim" "py Stayim")))))
                               ((CONTROL
                                 (NUMBERP
                                  (GDP
                                   *INPUT*
                                   (ABSOLUTE-PATH '{^ VALUE} PATH))))
                                (RALT
                                 (((TIMES
                                    ((CAT PHRASE) (LEX "pewamym")))
                                   (PARTITIVE NO)
                                   (PATTERN (QUANTITY TIMES)))
                                  ((TIMES ((CAT PHRASE) (LEX "py")))
                                   (PATTERN (TIMES QUANTITY)))))
                                (QUANTITY
                                 ((CAT CARDINAL)
                                  (GENDER FEMININE)
                                  (DEFINITE NO)
                                  (VALUE {^ ^ VALUE})))))))))))
                        (ALT QUANTIFIERS (:INDEX QUANTIFIER)
                         (((QUANTIFIER NONE))
                          ((TOTAL-REALIZED-AS #(UNDER PRE-DET)))
                          ((QUANTIFIER ANY)
                           (ALT
                            (((TOTAL NONE)) ((TOTAL-REALIZED-AS EACH))
                             ((TOTAL-REALIZED-AS PARTITIVE))))
                           (ALT ORIENTATION (:INDEX ORIENTATION)
                            (((ORIENTATION +)
                              (ALT SYSTEM
                               (((SYSTEM CLOSED)
                                 (ALT
                                  ORIENTATION+
                                  (((SUPERLATIVE NO)
                                    (COMPARATIVE NO)
                                    (EVALUATION NONE)
                                    (EVALUATIVE NO)
                                    (ALT
                                     DEGREE-+
                                     (:INDEX DEGREE)
                                     (((DEGREE #(UNDER +))
                                       (ALT
                                        RAV-HARBE
                                        (((DEFINITE #(UNDER YES))
                                          (POST-QUANTIFIER
                                           ((CAT AP)
                                            (DEFINITE YES)
                                            (MARK-DEFINITE
                                             {^ ^ ^ MARK-DEFINITE})
                                            (NUMBER {^ ^ NUMBER})
                                            (GENDER {^ ^ GENDER})
                                            (LEX "rav"))))
                                         ((PRE-QUANTIFIER
                                           ((CAT ARTICLE)
                                            (LEX "harbeh")))
                                          (ALT
                                           (((PARTITIVE NO)
                                             (DEFINITE NO))
                                            ((PARTITIVE YES))))
                                          (ALT
                                           (((NUMBER PLURAL))
                                            ((COUNTABLE NO))))))))
                                      ((DEGREE #(UNDER -))
                                       (ALT
                                        (((NUMBER PLURAL)
                                          (ALT
                                           (((PARTITIVE #(UNDER YES)))
                                            ((DEFINITE NO))))
                                          (COUNTABLE YES)
                                          (PRE-QUANTIFIER
                                           ((CAT ARTICLE)
                                            (LEX "camah"))))
                                         ((COUNTABLE #(UNDER NO))
                                          (PRE-QUANTIFIER
                                           ((CAT ARTICLE)
                                            (LEX "kZat")))))))
                                      ((NUMBER PLURAL)
                                       (ALT
                                        (((PARTITIVE #(UNDER YES)))
                                         ((DEFINITE NO))))
                                       (COUNTABLE YES)
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE) (LEX "camah"))))
                                      ((COUNTABLE #(UNDER NO))
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE)
                                         (LEX "kZat")))))))
                                   ((SUPERLATIVE NO)
                                    (COMPARATIVE #(UNDER YES))
                                    (EVALUATION NONE)
                                    (EVALUATIVE NO)
                                    (ALT
                                     (((DEFINITE NO)
                                       (ALT
                                        (((NUMBER PLURAL))
                                         ((COUNTABLE #(UNDER NO))))))
                                      ((PARTITIVE YES))))
                                    (PRE-QUANTIFIER
                                     ((CAT ARTICLE) (LEX "yoter"))))
                                   ((COMPARATIVE NO)
                                    (EVALUATION NONE)
                                    (EVALUATIVE NO)
                                    (SUPERLATIVE #(UNDER YES))
                                    (DEFINITE YES)
                                    (PARTITIVE YES)
                                    (PRE-QUANTIFIER
                                     ((CAT QUANT-PARTITIVE)
                                      (LEX
                                       ((RALT ("marbyt" "rov")))))))
                                   ((EVALUATIVE #(UNDER YES))
                                    (SUPERLATIVE NO)
                                    (COMPARATIVE NO)
                                    (ALT
                                     (((EVALUATION +)
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE)
                                         (LEX "maspyk"))))
                                      ((EVALUATION #(UNDER -))
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE)
                                         (LEX "yoter mday"))))))))))
                                ((SYSTEM OPEN)
                                 (INTERROGATIVE NO)
                                 (EVALUATIVE NO)
                                 (EVALUATION NONE)
                                 (SUPERLATIVE NO)
                                 (COMPARATIVE NO)
                                 (DEGREE +)
                                 (ALT
                                  PLURAL-OR-MASS
                                  (((NUMBER PLURAL)
                                    (QUANT-HEAD
                                     ((CAT NOUN)
                                      (LEX ((ALT (GIVEN "myspar"))))))
                                    (QUANT-MOD
                                     ((CAT ADJ)
                                      (LEX
                                       ((ALT
                                         (GIVEN
                                          ((RALT
                                            ("gadol" "rav")))))))))
                                    (PATTERN
                                     (QUANT-HEAD QUANT-MOD SHEL))
                                    (SHEL ((CAT PREP) (LEX "Sel"))))
                                   ((COUNTABLE NO)
                                    (PATTERN
                                     (QUANT-HEAD QUANT-MOD SHEL))
                                    (CSET
                                     ((- QUANT-MOD QUANT-HEAD SHEL)))
                                    (QUANT-HEAD
                                     ((CAT NOUN)
                                      (LEX "camut")
                                      (GENDER FEMININE)
                                      (DEFINITE {^ ^ DEFINITE})))
                                    (QUANT-MOD
                                     ((CAT ADJ)
                                      (GENDER {^ QUANT-HEAD GENDER})
                                      (DEFINITE
                                       {^ QUANT-HEAD DEFINITE})
                                      (MARK-DEFINITE
                                       {^ QUANT-HEAD DEFINITE})
                                      (LEX
                                       ((ALT
                                         (GIVEN
                                          ((RALT
                                            ("gadol"
                                             "rav"))))))))))))))))
                             ((ORIENTATION #(UNDER -))
                              (ALT ORIENTAION-
                               (((SYSTEM CLOSED)
                                 (ALT
                                  (((SUPERLATIVE NO)
                                    (COMPARATIVE NO)
                                    (EVALUATION NONE)
                                    (EVALUATIVE NO)
                                    (ALT
                                     (((NUMBER PLURAL)
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE) (LEX "mewaT"))))
                                      ((COUNTABLE NO)
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE)
                                         (LEX "mewaT")))))))
                                   ((SUPERLATIVE NO)
                                    (COMPARATIVE #(UNDER YES))
                                    (DEFINITE NO)
                                    (PRE-QUANTIFIER
                                     ((CAT ARTICLE) (LEX "paHot"))))
                                   ((COMPARATIVE NO)
                                    (SUPERLATIVE #(UNDER YES))
                                    (DEFINITE YES)
                                    (PRE-QUANTIFIER
                                     ((CAT ARTICLE) (LEX "miwuT"))))
                                   ((EVALUATIVE #(UNDER YES))
                                    (ALT
                                     (((EVALUATION #(UNDER +))
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE) (LEX "day"))))
                                      ((EVUALUATION -)
                                       (PRE-QUANTIFIER
                                        ((CAT ARTICLE)
                                         (LEX "paHot mday"))))))))))
                                ((SYSTEM OPEN)
                                 (EVALUATIVE NO)
                                 (EVALUATION NONE)
                                 (SUPERLATIVE NO)
                                 (COMPARATIVE NO)
                                 (DEFINITE NO)
                                 (PATTERN (QUANT-HEAD QUANT-MOD SHEL))
                                 (CSET ((- QUANT-MOD QUANT-HEAD OF)))
                                 (ALT
                                  (((NUMBER PLURAL)
                                    (QUANT-HEAD
                                     ((CAT NOUN) (LEX "mispar")))
                                    (QUANT-MOD
                                     ((CAT ADJ)
                                      (LEX ((ALT ("katan" GIVEN))))))
                                    (SHEL ((CAT PREP) (LEX "Sel"))))
                                   ((COUNTABLE NO)
                                    (QUANT-HEAD
                                     ((CAT NOUN)
                                      (LEX "camut")
                                      (GENDER FEMININE)
                                      (DEFINITE {^ ^ DEFINITE})))
                                    (QUANT-MOD
                                     ((CAT ADJ)
                                      (GENDER {^ QUANT-HEAD GENDER})
                                      (DEFINITE
                                       {^ QUANT-HEAD DEFINITE})
                                      (LEX
                                       ((ALT
                                         (GIVEN
                                          ((RALT
                                            ("katan"
                                             "muwat")))))))))))))))))))))
                        (ALT PARTITIVE (:WAIT PARTITIVE)
                         (((PARTITIVE NO))
                          ((PARTITIVE YES) (DEFINITE YES)
                           (ALT PARTITIVE-PHRASE
                            (((PARTITIVE-PHRASE GIVEN))
                             ((PARTITIVE-PHRASE
                               ((PART {^ ^ PRE-QUANTIFIER})))))))))
                        (ALT DEFINITE-MARK-DEFINITE (:WAIT DEFINITE)
                         (((DEFINITE NO) (MARK-DEFINITE NO))
                          ((DEFINITE #(UNDER INDEF))
                           (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                           (ALT
                            (((MARK-DEFINITE INDEF)
                              (PRE-DET
                               ((CAT ARTICLE)
                                (PATTERN (INDEF-ART DOTS))
                                (INDEF-ART
                                 ((CAT PHRASE)
                                  (ALT
                                   ((({^ ^ GENDER} #(UNDER FEMININE))
                                     (NUMBER SINGULAR)
                                     (LEX "Eyzu"))
                                    ((LEX "Eyzeh")))))))))
                             ((MARK-DEFINITE NO)))))
                          ((DEFINITE YES)
                           (ALT
                            (((HEAD-CAT COMMON)) ((HEAD-CAT PRONOUN))
                             ((HEAD-CAT PROPER)
                              (ALT
                               (((NUMBER SINGULAR))
                                ((NUMBER PLURAL)
                                 ({^ ^ MARK-DEFINITE} YES)))))))
                           (ALT MARK-DEFINITE
                            (((MARK-DEFINITE YES))
                             ((MARK-DEFINITE NO)))))))))
                      (PATTERN
                       (PARTITIVE-PHRASE INDEF-ART PRE-DETERMINER
                        PRE-QUANTIFIER THING SOMEX NCA-DESCRIBER
                        DESCRIBERS POST-QUANTIFIER POST-DETERMINER
                        SHEL-PHRASES QUALIFIERS))
                      (ALT
                       (((MARK-DEFINITE GIVEN))
                        ((MARK-DEFINITE {^ DEFINITE}))))
                      (ALT SOMEX
                       (((SOMEX NONE))
                        ((HEAD ((CAT #(UNDER NOUN-COMPOUND))))
                         (SOMEX NONE))
                        ((SOMEX GIVEN)
                         (HEAD
                          ((CAT NOUN) (NISMAX YES) (MARK-DEFINITE NO)
                           (ALT
                            (((COMPLEX NONE))
                             ((CONMPLEX CONJUNCTION))))))
                         (DEFINITE {^ SOMEX DEFINITE}) (NP-TYPE COMMON)
                         (SOMEX
                          ((CASE OBJECTIVE)
                           (ALT SOMEX-CAT
                            (((CAT NP)
                              (MARK-DEFINITE {^ ^ MARK-DEFINITE}))
                             ((CAT NOUN-COMPOUND)) ((CAT NOUN)))))))))
                      (ALT DEFINITE (:INDEX DEFINITE)
                       (:WAIT {^ SOMEX DEFINITE})
                       (:DEMO "Determine definite-mark-definite of NP")
                       (((DEFINITE NO) (MARK-DEFINITE NO)
                         (HEAD ((MARK-DEFINITE NO))))
                        ((DEFINITE #(UNDER INDEF))
                         (HEAD ((MARK-DEFINITE NO)))
                         (MARK-DEFINITE ((ALT (INDEF NO)))))
                        ((DEFINITE YES)
                         (ALT MARK-DEFINITE
                          (((MARK-DEFINITE #(UNDER NO))
                            (HEAD ((MARK-DEFINITE NO))))
                           ((DENOTATION #(UNDER ZERO-ARTICLE-THING))
                            (HEAD ((MARK-DEFINITE NO))))
                           ((MARK-DEFINITE YES)
                            (HEAD
                             ((ALT IS-HEAD-NISMAX (:WAIT NISMAX)
                               (:WAIT MARK-DEFINITE)
                               (((NISMAX NO)
                                 (DEFINITE YES)
                                 (MARK-DEFINITE {^ ^ MARK-DEFINITE}))
                                ((NISMAX YES) (MARK-DEFINITE NO))
                                ((MARK-DEFINITE NO))))))))))))
                      (ALT THING (:WAIT DEFINITE)
                       (((HEAD
                          ((CAT NOUN) (NISMAX NO) (GAP NONE)
                           (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                           (MARK-DEFINITE #(UNDER YES))))
                         (THING
                          ((CAT PHRASE) (PATTERN (DET {^ ^ HEAD}))
                           (DET ((CAT ARTICLE) (DEFINITE YES))))))
                        ((THING {^ HEAD}))))
                      (ALT SHEL-PHRASE
                       (((SHEL-PHRASE NONE) (SHEL-PHRASES NONE))
                        ((SHEL-PHRASE ((CAT PP) (PREP ((LEX "Sel")))))
                         (SHEL-PHRASES {^ SHEL-PHRASE}))
                        ((SHEL-PHRASES
                          ((CAT PHRASE)
                           (PATTERN
                            ({^ ^ SHEL-PHRASE} SHEL-PHRASE1
                             SHEL-PHRASE2 SHEL-PHRASE3)))))))
                      (ALT PRE-POST-QUANTIFIERS
                       (((DETERMINER ((QUANTITATIVE NO)))
                         (ORDINAL NONE))
                        ((ALT AMOUNT-QUANTIFIER-TYPE
                          (((REFERENCE ((QUANTITATIVE NO)))
                            (AMOUNT-QUANTIFIER NONE))
                           ((CARDINAL GIVEN)
                            (ALT
                             (((PARTITIVE NO)) ((TOTAL +))
                              ((FRACTION GIVEN) (DEFINITE YES))))
                            (ALT
                             (((CONTROL
                                (/=
                                 (GDP
                                  *INPUT*
                                  (ABSOLUTE-PATH
                                   '{^ CARDINAL VALUE}
                                   PATH))
                                 1)))
                              ((CARDINAL ((DIGIT YES))))))
                            (PRE-QUANTIFIER {^ DETERMINER CARDINAL}))
                           ((FRACTION GIVEN) (PARTITIVE NO)
                            (PRE-QUANTIFIER {^ DETERMINER FRACTION}))
                           ((MULTIPLIER GIVEN) (PARTITIVE NO)
                            (PRE-QUANTIFIER {^ DETERMINER MULTIPLIER}))
                           ((CARDINAL NONE)
                            (DETERMINER
                             ((PARTITIVE NO) (PRE-QUANTIFIER GIVEN)))
                            (PRE-QUANTIFIER
                             {^ DETERMINER PRE-QUANTIFIER}))
                           ((PRE-QUANTIFIER NONE))))
                         (ALT POST-QUANTIFIER
                          (((ORDINAL GIVEN)
                            (POST-QUANTIFIER {^ ORDINAL}))
                           ((REFERENCE ((QUANTITATIVE NO))))
                           ((CARDINAL GIVEN)
                            (ALT (((PARTITIVE NO)) ((FRACTION GIVEN))))
                            (CARDINAL ((VALUE 1) (DIGIT NO)))
                            (POST-QUANTIFIER {^ CARDINAL}))
                           ((DETERMINER ((POST-QUANTIFIER GIVEN)))
                            (POST-QUANTIFIER
                             {^ DETERMINER POST-QUANTIFIER}))
                           ((POST-QUANTIFIER NONE)))))))
                      (ALT PRE-POST-DETERMINERS
                       (((DETERMINER ((DETERMINERS NONE))))
                        ((ALT PRE-DET-IN-PATTERN
                          (((PRE-DET GIVEN) (PARTITIVE-PHRASE NONE)
                            (AMOUNT-QUANTIFIER NONE)
                            (PRE-DETERMINER {^ PRE-DET}))
                           ((DETERMINER ((PRE-DET GIVEN)))
                            (PRE-DETERMINER {^ DETERMINER PRE-DET}))
                           ((PRE-DETERMINER NONE))))
                         (ALT POST-DETERMINER
                          (((DETERMINER ((POST-DET NONE)))
                            (DETERMINER ((DEICTIC NONE)))
                            (POST-DETERMINER NONE))
                           ((ALT
                             (((DETERMINER ((POST-DET GIVEN))))
                              ((DETERMINER ((DEICTIC GIVEN))))))
                            (POST-DETERMINER
                             ((CAT PHRASE) (PATTERN (DEICTIC POST-DET))
                              (POST-DET {^ ^ DETERMINER POST-DET})
                              (DEICTIC
                               {^ ^ DETERMINER DEICTIC})))))))))
                      (ALT PARTITIVE-PHRASE
                       (((REFERENCE ((QUANTITATIVE NO))) (PARTITIVE NO)
                         (PARTITIVE-PHRASE NONE))
                        ((PARTITIVE NO) (PARTITIVE-PHRASE NONE))
                        ((DETERMINER
                          ((PRE-QUANTIFIER GIVEN)
                           (PRE-QUANTIFIER ((CAT QUANT-PARTITIVE)))))
                         (PARTITIVE-PHRASE
                          {^ DETERMINER PRE-QUANTIFIER}))
                        (({^ PARTITIVE-PHRASE}
                          {^ DETERMINER PARTITIVE-PHRASE})
                         (HEAD ((CASE OBJECTIVE)))
                         (PARTITIVE-PHRASE
                          ((DEFINITE {^ ^ SYNTAX DEFINITE})
                           (DEFINITE YES) (PARTITIVE {^ ^ PARTITIVE})
                           (PARTITIVE YES)
                           (OPT
                            (({^ ^ CARDINAL} GIVEN) (TYPE CARDINAL)))
                           (ALT
                            ((({^ ^ FRACTION} GIVEN) (TYPE FRACTION))
                             (({^ ^ MULTIPLIER} GIVEN)
                              (TYPE MULTIPLIER))
                             (({^ ^ MULTIPLIER} NONE)
                              ({^ ^ FRACTION} NONE))))
                           (ALT
                            (((TYPE GIVEN)
                              (ALT TOTAL-TYPE (:INDEX TYPE)
                               (((TYPE TOTAL)
                                 (TOTAL +)
                                 (PART ((CAT PHRASE) (LEX "cl")))
                                 (PATTERN-TYPE PART-ONLY))
                                ((TYPE TOTAL)
                                 (TOTAL -)
                                 (ALT
                                  SUM-OR-AF
                                  ((({^ ^ COUNTABLE} YES)
                                    (GENDER MASCULINE)
                                    (PART
                                     ((CAT PHRASE) (LEX "Af EHad"))))
                                   (({^ ^ COUNTABLE} YES)
                                    (GENDER FEMININE)
                                    (PART
                                     ((CAT PHRASE) (LEX "Af AHat"))))
                                   (({^ ^ COUNTABLE} NO)
                                    (PART
                                     ((CAT PHRASE)
                                      (LEX "Sum davar"))))))
                                 (PATTERN-TYPE PARTITIVE-PHRASE))
                                ((TYPE CARDINAL)
                                 (PATTERN-TYPE PARTITIVE-PHRASE)
                                 (PART {^ ^ CARDINAL})
                                 (PART ((NISMAX NO))))
                                ((TYPE FRACTION)
                                 (PATTERN-TYPE PARTITIVE-PHRASE)
                                 (PART ((CAT FRACTION)))
                                 (PART {^ ^ FRACTION}))
                                ((TYPE MULTIPLIER)
                                 (PATTERN-TYPE PARTITIVE-PHRASE)
                                 (PART {^ ^ MULTIPLIER}))
                                ((TYPE AMOUNT)
                                 (PATTERN-TYPE PARTITIVE-PHRASE))
                                ((TYPE PARTITIVE)
                                 (PATTERN-TYPE PART-ONLY)))))
                             ((TYPE AMOUNT)
                              (PATTERN-TYPE PARTITIVE-PHRASE))))
                           (PART
                            ((ALT PART-CAT
                              (((CAT PHRASE)
                                (LEX {^ ^ LEX})
                                (ALT
                                 PART-DEFAULT-LEX
                                 (((LEX GIVEN)) ((LEX "Helek")))))
                               ((CAT ARTICLE)) ((CAT CARDINAL))
                               ((CAT FRACTION))))))
                           (ALT PATTERN-TYPE
                            (((PATTERN-TYPE PARTITIVE-PHRASE)
                              (PREP
                               ((CAT PREP) (LEX ((ALT ("m" "mn"))))))
                              (PATTERN (PART PREP)))
                             ((PATTERN-TYPE PART-ONLY)
                              (PATTERN (PART))))))))))))))
                  ((GAP #(UNDER YES)) (CAT #(UNDER NP))
                   (SYNTAX
                    ((FSET
                      (ANIMATE GENDER CASE DEFINITE PERSON PARTITIVE
                       NUMBER DISTANCE COUNTABLE))
                     (ANIMATE {^ ^ ANIMATE}) (NUMBER {^ ^ NUMBER})
                     (GENDER {^ ^ GENDER}) (CASE {^ ^ CASE})
                     (PERSON {^ ^ PERSON}) (DEFINITE {^ ^ DEFINITE})
                     (PARTITIVE {^ ^ PARTITIVE})
                     (DISTANCE {^ ^ DISTANCE})
                     (COUNTABLE {^ ^ COUNTABLE})))
                   (INDEX
                    ((FSET
                      (CONCEPT DEFINITE ANIMATE GENDER PERSON NUMBER
                       REFERENCE-NUMBER DENOTATION COUNTABLE))
                     (CONCEPT {^ ^ CONCEPT}) (ANIMATE {^ ^ ANIMATE})
                     (DEFINITE {^ ^ DEFINITE}) (NUMBER {^ ^ NUMBER})
                     (GENDER {^ ^ GENDER}) (PERSON {^ ^ PERSON})
                     (DENOTATION {^ ^ DENOTATION})
                     (REFERENCE-NUMBER {^ ^ REFERENCE-NUMBER})
                     (COUNTABLE {^ ^ COUNTABLE})))
                   (SEMANTICS
                    ((INDEX
                      ((FSET
                        (CONCEPT DEFINITE ANIMATE GENDER PERSON NUMBER
                         REFERENCE-NUMBER DENOTATION COUNTABLE))
                       (CONCEPT {^ ^ ^ CONCEPT})
                       (DEFINITE {^ ^ ^ DEFINITE})
                       (ANIMATE {^ ^ ^ ANIMATE})
                       (NUMBER {^ ^ ^ NUMBER}) (GENDER {^ ^ ^ GENDER})
                       (PERSON {^ ^ ^ PERSON})
                       (DENOTATION {^ ^ ^ DENOTATION})
                       (REFERENCE-NUMBER {^ ^ ^ REFERENCE-NUMBER})
                       (COUNTABLE {^ ^ ^ COUNTABLE})))
                     (DESCRIBERS-LIST {^ ^ DESCRIBERS-LIST})
                     (DESCRIBERS {^ ^ DESCRIBERS})
                     (DESCRIBER {^ ^ DESCRIBER})
                     (QUALIFIER {^ ^ QUALIFIER})
                     (QUALIFIER-LIST {^ ^ QUALIFIER-LIST})
                     (QUALIFIERS {^ ^ QUALIFIERS})
                     (CLASSIFIER {^ ^ CLASSIFIER})))
                   (REFERENCE
                    ((FSET
                      (TYPE TOTAL SELECTIVE POSSESSIVE INTERROGATIVE
                       DISTANCE QUANTITATIVE EXACT ORIENTATION
                       EVALUATIVE STATUS DEGREE COMPARATIVE SUPERLATIVE
                       EVALUATION))
                     (STATUS {^ ^ STATUS}) (DEGREE {^ ^ DEGREE})
                     (TOTAL {^ ^ TOTAL}) (SELECTIVE {^ ^ SELECTIVE})
                     (POSSESSIVE {^ ^ POSSESSIVE})
                     (INTERROGATIVE {^ ^ INTERROGATIVE})
                     (DISTANCE {^ ^ DISTANCE})
                     (QUANTITATIVE {^ ^ QUANTITATIVE})
                     (EXACT {^ ^ EXACT})
                     (COMPARATIVE {^ ^ COMPARATIVE})
                     (SUPERLATIVE {^ ^ SUPERLATIVE})
                     (EVALUATION {^ ^ EVALUATION})
                     (ORIENTATION {^ ^ ORIENTATION})
                     (EVALUATIVE {^ ^ EVALUATIVE})))
                   (HEAD ((LEX {^ ^ LEX})))
                   (ALT NP-TYPE (:INDEX CAT)
                    (:DEMO
                     "Is this a common noun, a pronoun or a proper noun?")
                    (((CAT COMMON) (NP-TYPE COMMON)
                      (ALT RELATIONAL-NOUNS (:INDEX {^ HEAD CAT})
                       (:DEMO
                        "Does this noun pharse has relational head?")
                       (((HEAD
                          ((CAT #(UNDER RELATIONAL-NOUN))
                           (ALT
                            (((SUBCAT GIVEN))
                             ((SUBCAT NONE)
                              (REALIZE-LEX-ROLES
                               ((ALT (CLAUSE DISCOURSE))))))))))
                        ((HEAD ((CAT NP-HEAD))))))
                      (ALT COMMON-DETERMINER
                       (((DETERMINER ((HEAD-CAT COMMON))))
                        ((DETERMINER NONE))))
                      (HEAD
                       ((CAT NP-HEAD) (SYNT-FUNCT HEAD)
                        (ALT COMMON-HEAD (:INDEX CAT)
                         (((LEX GIVEN) (CAT NOUN)
                           (DEFINITE {^ ^ DEFINITE})
                           (ANIMATE {^ ^ SYNTAX ANIMATE})
                           (GENDER {^ ^ SYNTAX GENDER})
                           (CASE {^ ^ SYNTAX CASE})
                           (NUMBER {^ ^ SYNTAX NUMBER}))
                          ((CAT NOUN-COMPOUND) (NISMAX NO)
                           (NUMBER {^ ^ NUMBER})
                           (DEFINITE {^ ^ DEFINITE}) (GAP NONE))
                          ((GAP GIVEN))
                          ((COMPLEX GIVEN) (CAT NP-HEAD)
                           (NUMBER {^ ^ SYNTAX NUMBER})
                           (DEFINITE {^ ^ SYNTAX DEFINITE})
                           (COMMON
                            ((CAT NOUN) (NISMAX {^ ^ NISMAX}))))))))
                      (DEFINITE {^ SYNTAX DEFINITE}) (PERSON THIRD)
                      (COUNTABLE ((ALT COUNTABLE (YES #(UNDER NO))))))
                     ((CAT PRONOUN) (SEMANTICS ((CLASSIFIER NONE)))
                      (SOMEX NONE)
                      (ALT PRONOUN-DETERMINER
                       (((DETERMINER ((HEAD-CAT PRONOUN))))
                        ((DETERMINER NONE))))
                      (CSET ((- HEAD)))
                      (HEAD
                       ((CAT PRONOUN) (GENDER {^ ^ SYNTAX GENDER})
                        (NUMBER {^ ^ SYNTAX NUMBER})
                        (ANIMATE {^ ^ SYNTAX ANIMATE})
                        (CASE {^ ^ SYNTAX CASE})
                        (PRONOUN-TYPE {^ ^ PRONOUN-TYPE})
                        (DISTANCE {^ ^ SYNTAX DISTANCE})
                        (PERSON {^ ^ SYNTAX PERSON})
                        (RESTRICTIVE {^ ^ RESTRICTIVE})))
                      (ALT PRONOUN-TYPES (:INDEX CAT)
                       (:DEMO
                        "Is this a personal, demonstrative, question or quantified pronoun?")
                       (((CAT PERSONAL-PRONOUN)
                         (NP-TYPE PERSONAL-PRONOUN) (DEFINITE YES)
                         (HEAD
                          ((DEFINITE YES) (PRONOUN-TYPE PERSONAL)
                           (MARK-DEFINITE NO)))
                         (SYNTAX
                          ((ALT PERSON-ANIMATE (:INDEX PERSON)
                            (:WAIT PERSON)
                            (((PERSON THIRD)
                              (ANIMATE ((ALT (YES NO)))))
                             ((PERSON #(UNDER FIRST)) (ANIMATE YES))
                             ((PERSON #(UNDER SECOND)) (ANIMATE YES))))
                           (ALT GENDER (:INDEX GENDER)
                            (((GENDER MASCULINE))
                             ((GENDER #(UNDER FEMININE)))
                             ((GENDER NEUTER))))))
                         (SEMANTICS
                          ((DESCRIBER NONE)
                           (ALT
                            (((QUALIFIER GIVEN)
                              (QUALIFIER ((RESTRICTIVE NO))))
                             ((QUALIFIER NONE)))))))
                        ((CAT DEMONSTRATIVE-PRONOUN)
                         (NP-TYPE DEMONSTRATIVE-PRONOUN)
                         (HEAD ((PRONOUN-TYPE DEMONSTRATIVE)))
                         (DETERMINER ((DISTANCE NONE)))
                         (SYNTAX
                          ((DEFINITE YES) (PERSON THIRD)
                           (DISTANCE ((ALT (FAR #(UNDER NEAR)))))))
                         (ALT
                          (((SYNTAX ((DISTANCE FAR)))
                            (HEAD ((MARK-DEFINITE YES))))
                           ((HEAD ((MARK-DEFINITE NO))))))
                         (SEMANTICS ((DESCRIBER NONE))))
                        ((CAT RELATIVE-PRONOUN)
                         (NP-TYPE RELATIVE-PRONOUN)
                         (DETERMINER ((DISTANCE NONE)))
                         (HEAD ((PRONOUN-TYPE RELATIVE)))
                         (SYNTAX ((PERSON THIRD))))
                        ((CAT QUANTIFIED-PRONOUN)
                         (NP-TYPE QUANTIFIED-PRONOUN)
                         (HEAD ((PRONOUN-TYPE QUANTIFIED)))
                         (SYNTAX ((PERSON THIRD) (DEFINITE NO)))
                         (ALT
                          (((SEMANTICS ((DESCRIBER NONE))))
                           ((SEMANTICS ((DESCRIBER GIVEN)))
                            (PATTERN (HEAD DESCRIBER DOTS))))))))
                      (SYNTAX
                       ((ALT PRONOUN-CASE (:WAIT CASE)
                         (:DEMO
                          "Is the pronoun subject, object or reflexive?")
                         (((CASE SUBJECTIVE))
                          ((CASE GIVEN)
                           (CASE ((ALT (OBJECTIVE REFLEXIVE))))))))))
                     ((CAT PROPER) (NP-TYPE PROPER)
                      (SYNTAX ((PERSON THIRD) (DEFINITE YES)))
                      (SOMEX NONE) (DETERMINER ((HEAD-CAT PROPER)))
                      (ALT PROPER-TYPE
                       (((CAT BASIC-PROPER) (QUALIFIER NONE)
                         (CLASSIFIER NONE)
                         (HEAD
                          ((CAT NOUN) (LEX GIVEN) (NISMAX NO)
                           (NUMBER {^ ^ SYNTAX NUMBER})
                           (GENDER {^ ^ GENDER})
                           (ALT PROPER-DEFINITE-MARK
                            ((({^ NUMBER} SINGULAR) (MARK-DEFINITE NO))
                             (({^ ^ NUMBER} PLURAL)
                              (MARK-DEFINITE YES)))))))
                        ((CAT COMPOUND-PROPER) (CLASSIFIER NONE)
                         (HEAD
                          ((CAT #(UNDER PERSON-NAME))
                           (GENDER {^ ^ GENDER})
                           (NUMBER {^ ^ NUMBER})))))))))
                   (ALT NP-NUMBER
                    (((CARDINAL ((VALUE GIVEN)))
                      (CONTROL
                       (AND (NUMBERP (GDP
                                      *INPUT*
                                      (ABSOLUTE-PATH
                                       '{^ CARDINAL VALUE}
                                       PATH)))
                            (= (GDP
                                *INPUT*
                                (ABSOLUTE-PATH
                                 '{^ CARDINAL VALUE}
                                 PATH))
                               1)))
                      (SYNTAX ((NUMBER SINGULAR))))
                     ((FRACTION ((NUM GIVEN)))
                      (CONTROL
                       (AND (NUMBERP (GDP
                                      *INPUT*
                                      (ABSOLUTE-PATH
                                       '{^ FRACTION NUM}
                                       PATH)))
                            (= (GDP
                                *INPUT*
                                (ABSOLUTE-PATH '{^ FRACTION NUM} PATH))
                               1)))
                      (SYNTAX ((NUMBER SINGULAR))))
                     ((CARDINAL ((VALUE GIVEN)))
                      (CONTROL
                       (NUMBERP (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ CARDINAL VALUE}
                                  PATH))))
                      (SYNTAX ((NUMBER PLURAL))))
                     ((FRACTION ((NUM GIVEN)))
                      (CONTROL
                       (NUMBERP (GDP
                                 *INPUT*
                                 (ABSOLUTE-PATH
                                  '{^ FRACTION NUM}
                                  PATH))))
                      (SYNTAX ((NUMBER PLURAL) (COUNTABLE YES))))
                     ((SYNTAX
                       ((NUMBER SINGULAR)
                        (COUNTABLE ((ALT (YES NO)))))))
                     ((SYNTAX
                       ((NUMBER #(UNDER DUAL))
                        (REFERENCE-NUMBER ((ALT (SINGLE DUAL)))))))
                     ((SYNTAX ((NUMBER #(UNDER PLURAL)))))))))))
               ((CAT NP-HEAD) (COMPLEX NONE)
                (ALT NP-HEAD
                 (((CAT NOUN) (GENERIC-CAT NOUN))
                  ((CAT #(UNDER NOUN-COMPOUND)) (NISMAX NO)
                   (PATTERN (HEAD SOMEX))
                   (HEAD ((CAT NOUN) (NISMAX YES)))
                   (CLASSIFIER ((CAT NP-HEAD)))
                   (ALT
                    (((CLASSIFIER ((CAT #(UNDER NOUN-COMPOUND))))
                      (SOMEX {^ CLASSIFIER})
                      (SOMEX
                       ((DEFINITE {^ ^ DEFINITE})
                        (MARK-DEFINITE {^ ^ MARK-DEFINITE}))))
                     ((DEFINITE NO) (SOMEX {^ CLASSIFIER}))
                     ((MARK-DEFINITE GIVEN) (MARK-DEFINITE NO)
                      (SOMEX {^ CLASSIFIER}))
                     ((SOMEX
                       ((CAT PHRASE) (PATTERN (DET {^ ^ CLASSIFIER}))
                        (DET ((CAT ARTICLE) (DEFINITE YES))))))))
                   (HEAD ((NUMBER {^ ^ NUMBER}) (GENDER {^ GENDER}))))
                  ((CAT #(UNDER PERSON-NAME))
                   (PATTERN
                    (OCCUPATION-PAT TITLE FIRST-NAME MIDDLE-NAME
                     NICKNAME LAST-NAME))
                   (OPT
                    ((TITLE GIVEN)
                     (TITLE
                      ((ALT
                        (((CAT NOUN)) ((CAT NOUN-COMPOUND))
                         ((CAT LIST))))
                       (GENDER {^ ^ GENDER}) (ANIMATE YES)))))
                   (OPT
                    ((OCCUPATION GIVEN)
                     (OCCUPATION
                      ((ALT
                        (((CAT NOUN)) ((CAT NOUN-COMPOUND))
                         ((CAT LIST))))
                       (GENDER {^ ^ GENDER}) (ANIMATE YES)
                       (DEFINITE YES) (MARK-DEFINITE YES)))
                     (ALT
                      (((OCCUPATION ((CAT NOUN-COMPOUND)))
                        (OCCUPATION-PAT {^ OCCUPATION}))
                       ((OCCUPATION-PAT ((ARTICLE OCCUPATION)))
                        (ARTICLE ((CAT ARTICLE) (DEFINITE YES))))))))
                   (ALT
                    (((NICKNAME NONE) (MIDDLE-NAME NONE)
                      (ALT
                       (((FIRST-NAME GIVEN)
                         (FIRST-NAME ((LEX GIVEN) (CAT NOUN)))
                         (OPT
                          ((LAST-NAME GIVEN)
                           (LAST-NAME ((CAT NOUN))))))
                        ((LAST-NAME GIVEN)
                         (OPT
                          ((LAST-NAME ((LEX GIVEN) (CAT NOUN)))))))))
                     ((NICKNAME GIVEN)
                      (NICKNAME ((CAT NOUN) (LEX GIVEN)))
                      (MIDDLE-NAME NONE)
                      (ALT
                       (((FIRST-NAME GIVEN) (LAST-NAME GIVEN)
                         (FIRST-NAME ((CAT NOUN) (LEX GIVEN)))
                         (LAST-NAME ((CAT NOUN) (LEX GIVEN)))
                         (NICKNAME
                          ((PUNCTUATION ((BEFORE "(") (AFTER ")"))))))
                        ((LAST-NAME GIVEN)
                         (LAST-NAME ((CAT NOUN) (LEX GIVEN))))
                        ((LAST-NAME NONE) (FIRST-NAME NONE)))))
                     ((MIDDLE-NAME ((LEX GIVEN) (CAT NOUN)))
                      (FIRST-NAME ((CAT NOUN) (LEX GIVEN)))
                      (OPT
                       ((LAST-NAME ((CAT NOUN) (LEX GIVEN))))))))))))
               ((CAT #(UNDER COMPLEX)) (DISTINCT GIVEN)
                (ALT CONJ-TYPE (:INDEX COMPLEX)
                 (((COMPLEX CONJUNCTION) (CONJUNCTION ((CAT CONJ))))
                  ((COMPLEX APPOSITION)
                   (RESTRICTIVE ((ALT (NO YES)))))))
                (COMMON ((CAT {^ ^ CAT})))
                (ALT COMPLEX-POPULATE-COMMON (:INDEX CAT)
                 (((CAT CLAUSE)
                   (COMMON
                    ((GENERIC-MOOD {^ ^ GENERIC-MOOD})
                     (MOOD {^ GENERIC-MOOD}) (SCOPE {^ ^ SCOPE})
                     (RESTRICTIVE {^ ^ RESTRICTIVE}))))
                  ((CAT NP)
                   (COMMON ((SYNTAX ((CASE {^ ^ ^ SYNTAX CASE}))))))
                  ((CAT VERB-GROUP))
                  ((CAT AP)
                   (COMMON
                    ((DEFINITE {^ ^ DEFINITE})
                     (MARK-DEFINITE {^ MARK-DEFINITE})
                     (GENDER {^ ^ GENDER}) (NUMBER {^ ^ NUMBER}))))
                  ((CAT ORDINAL)) ((CAT CARDINAL)) ((CAT PP))
                  ((CAT NP-HEAD) (COMMON ((NISMAX {^ ^ NISMAX}))))
                  ((CAT PARTITIVE)) ((CAT ADJ))))
                (ALT LIST
                 (:DEMO
                  "How many conjuncts are there: 0, 1, 2, or more?")
                 (((DISTINCT ((CAR NONE))) (CSET NIL))
                  ((DISTINCT ((CDR ((CAR NONE)))))
                   (NUMBER {CONSTITUENT NUMBER})
                   (GENDER {CONSTITUENT GENDER})
                   (CONSTITUENT
                    ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
                   (CONSTITUENT ((GENERIC-CAT {^ ^ COMMON CAT})))
                   (CONSTITUENT
                    ((ALT CONSTITUENT-CAT (:INDEX CAT)
                      (((CAT CLAUSE)
                        (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
                        (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
                       ((CAT NP)
                        (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
                       ((CAT VERB-GROUP))
                       ((CAT AP) (DEFINITE {^ ^ DEFINITE})
                        (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                        (GENDER {^ ^ GENDER}) (NUMBER {^ ^ NUMBER}))
                       ((CAT PP)) ((CAT NP-HEAD) (NISMAX {^ ^ NISMAX}))
                       ((CAT PARTITIVE)) ((CAT CARDINAL))
                       ((CAT ORDINAL)) ((CAT ADJ))))))
                   (CONSTITUENT {^ DISTINCT CAR})
                   (PATTERN (CONSTITUENT))
                   (CSET ((= CONSTITUENT) (- COMMON))))
                  ((DISTINCT ((CDR ((CDR ((CAR NONE)))))))
                   (ALT
                    (((CONJUNCTION ((CAT CONJ) (LEX "V"))))
                     ((CONJUNCTION ((LEX GIVEN))))))
                   (CONSTITUENT1 {^ DISTINCT CAR})
                   (CONSTITUENT2 {^ DISTINCT CDR CAR})
                   (CONSTITUENT1
                    ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
                   (CONSTITUENT2
                    ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
                   (CONSTITUENT1 ((GENERIC-CAT {^ ^ COMMON CAT})))
                   (CONSTITUENT2 ((GENERIC-CAT {^ ^ COMMON CAT})))
                   (CONSTITUENT1
                    ((ALT CONSTITUENT-CAT (:INDEX CAT)
                      (((CAT CLAUSE)
                        (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
                        (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
                       ((CAT NP)
                        (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
                       ((CAT VERB-GROUP))
                       ((CAT AP) (DEFINITE {^ ^ DEFINITE})
                        (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                        (GENDER {^ ^ GENDER}) (NUMBER {^ ^ NUMBER}))
                       ((CAT PP)) ((CAT NP-HEAD) (NISMAX {^ ^ NISMAX}))
                       ((CAT PARTITIVE)) ((CAT CARDINAL))
                       ((CAT ORDINAL)) ((CAT ADJ))))))
                   (CONSTITUENT2
                    ((ALT CONSTITUENT-CAT (:INDEX CAT)
                      (((CAT CLAUSE)
                        (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
                        (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
                       ((CAT NP)
                        (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
                       ((CAT VERB-GROUP))
                       ((CAT AP) (DEFINITE {^ ^ DEFINITE})
                        (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                        (GENDER {^ ^ GENDER}) (NUMBER {^ ^ NUMBER}))
                       ((CAT PP)) ((CAT NP-HEAD) (NISMAX {^ ^ NISMAX}))
                       ((CAT PARTITIVE)) ((CAT CARDINAL))
                       ((CAT ORDINAL)) ((CAT ADJ))))))
                   (ALT COMPLEX-TYPE (:INDEX COMPLEX)
                    (((COMPLEX CONJUNCTION)
                      (CONSTITUENT1
                       ((PUNCTUATION ((AFTER ((ALT (GIVEN NONE))))))))
                      (PATTERN
                       (DOTS START CONSTITUENT1 CONJUNCTION
                        CONSTITUENT2 STOP-KERNEL DOTS)))
                     ((COMPLEX APPOSITION)
                      (ALT APPOSITION-RESTRICTIVE
                       (((RESTRICTIVE NO)
                         (CONSTITUENT1 ((PUNCTUATION ((AFTER ",")))))
                         (OPT
                          ((CAT AP) (SYNT-FUNCT DESCRIBER)
                           (CONSTITUENT2
                            ((PUNCTUATION ((AFTER ","))))))))
                        ((RESTRICTIVE YES)
                         (CONSTITUENT1 ((PUNCTUATION ((AFTER NONE))))))
                        ((CONSTITUENT1
                          ((PUNCTUATION ((AFTER GIVEN))))))))
                      (PATTERN
                       (DOTS START CONSTITUENT1 CONSTITUENT2
                        STOP-KERNEL DOTS)))))
                   (CSET
                    ((+ CONSTITUENT1 CONSTITUENT2)
                     (- COMMON START STOP-KERNEL))))
                  ((DISTINCT ((CDR ((CDR ((CAR GIVEN)))))))
                   (CONSTITUENT {^ DISTINCT CAR})
                   (CONSTITUENT
                    ((CAT ((ALT (GIVEN {^ ^ COMMON CAT}))))))
                   (CONSTITUENT
                    ((ALT CONSTITUENT-CAT (:INDEX CAT)
                      (((CAT CLAUSE)
                        (GENERIC-MOOD {^ ^ COMMON GENERIC-MOOD})
                        (RESTRICTIVE {^ ^ COMMON RESTRICTIVE}))
                       ((CAT NP)
                        (SYNTAX ((CASE {^ ^ ^ COMMON SYNTAX CASE}))))
                       ((CAT VERB-GROUP))
                       ((CAT AP) (DEFINITE {^ ^ DEFINITE})
                        (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                        (GENDER {^ ^ GENDER}) (NUMBER {^ ^ NUMBER}))
                       ((CAT PP)) ((CAT NP-HEAD) (NISMAX {^ ^ NISMAX}))
                       ((CAT PARTITIVE)) ((CAT CARDINAL))
                       ((CAT ORDINAL)) ((CAT ADJ))))
                     (PUNCTUATION ((AFTER ((ALT (GIVEN ","))))))))
                   (REST ((CAT {^ ^ CAT}) (COMPLEX {^ ^ COMPLEX})
                          (COMMON {^ ^ COMMON})
                          (RESTRICTIVE {^ ^ RESTRICTIVE})
                          (CONJUNCTION {^ ^ CONJUNCTION})
                          (DISTINCT {^ ^ DISTINCT CDR})))
                   (PATTERN
                    (DOTS START CONSTITUENT REST STOP-KERNEL DOTS))
                   (CSET
                    ((+ CONSTITUENT REST)
                     (- COMMON START STOP-KERNEL)))))))
               ((CAT ADJ))
               ((CAT PP) (PATTERN (PREP NP))
                (PREP ((CAT PREP) (LEX GIVEN)))
                (NP
                 ((CAT NP) (GAP NONE) (DEFINITE {^ ^ DEFINITE})
                  (CASE OBJECTIVE))))
               ((CAT SIMPLE-AP) (COMPLEX NONE) (GENERIC-CAT AP)
                (PATTERN (DOTS HEAD DOTS))
                (HEAD
                 ((CAT ADJ) (LEX {^ ^ LEX}) (NUMBER {^ ^ NUMBER})
                  (GENDER {^ ^ GENDER}) (ADJ-TYPE {^ ^ ADJ-TYPE})))
                (ALT
                 (((CLASSIFIER NONE))
                  ((CLASSIFIER GIVEN)
                   (ALT
                    (((CLASSIFIER ((CAT ADJ)))
                      (PATTERN (DOTS HEAD CLASSIFIER DOTS)))
                     ((CLASSIFIER
                       ((CAT ((ALT (COMMON PROPER))))
                        (MARK-DEFINITE {^ ^ MARK-DEFINITE})
                        (DEFINITE {^ ^ DEFINITE})))
                      (PATTERN (DOTS HEAD CLASSIFIER))
                      (HEAD ((NISMAX YES) (MARK-DEFINITE NO)))))))))
                (ALT
                 (((QUALIFIER NONE))
                  ((QUALIFIER GIVEN)
                   (QUALIFIER ((ALT (((CAT PP)) ((CAT CLAUSE))))))
                   (PATTERN (DOTS HEAD DOTS QUALIFIER)))))
                (ALT SUPERLATIVE-COMPARATIVE
                 (((SUPERLATIVE NO) (COMPARATIVE NO))
                  ((SUPERLATIVE #(UNDER YES)) (COMPARATIVE NO)
                   (DEFINITE YES) (HEAD ((MARK-DEFINITE NO)))
                   (MODIFIER ((LEX "haxy"))))
                  ((COMPARATIVE #(UNDER YES))
                   (MODIFIER ((LEX "yoter"))))))
                (ALT MODIFIER
                 (((MODIFIER NONE))
                  ((MODIFIER GIVEN)
                   (MODIFIER ((CAT ADV) (DEFINITE {^ ^ DEFINITE})))
                   (PATTERN (DOTS MODIFIER HEAD DOTS)))))
                (ALT DEFINITE-AP (:WAIT DEFINITE)
                 (((DEFINITE NO))
                  ((DEFINITE YES)
                   (ALT
                    (((MARK-DEFINITE YES) (HEAD ((MARK-DEFINITE YES)))
                      (PATTERN (DET DOTS HEAD DOTS)))
                     ((HEAD ((MARK-DEFINITE NO)))))))))
                (DET ((CAT ARTICLE) (DEFINITE {^ ^ DEFINITE}))))
               ((CAT VP) (V ((CAT VERB)))
                (ALT
                 (((POLARITY POSITIVE) (PATTERN (V)))
                  ((POLARITY #(UNDER NEGATIVE)) (PATTERN (NOTF V)))))
                (NOTF ((CAT PHRASE) (LEX "lO"))))
               ((CAT VERB)) ((CAT ADV))
               ((CAT SIMPLE-CARDINAL) (COMPLEX NONE)
                (ALT CARDINAL-VALUE
                 (((VALUE GIVEN)
                   (CONTROL
                    (AND (INTEGERP (GDP
                                    *INPUT*
                                    (ABSOLUTE-PATH '{^ VALUE} PATH)))
                         (> (GDP *INPUT*
                                 (ABSOLUTE-PATH '{^ VALUE} PATH))
                            0)
                         (< (GDP *INPUT*
                                 (ABSOLUTE-PATH '{^ VALUE} PATH))
                            11)))
                   (DIGIT NO))
                  ((DIGIT YES)) ((DIGIT NO)))))
               ((CAT ORDINAL) (COMPLEX NONE)
                (ALT
                 (((VALUE GIVEN)
                   (CONTROL
                    (AND (INTEGERP (GDP
                                    *INPUT*
                                    (ABSOLUTE-PATH '{^ VALUE} PATH)))
                         (> (GDP *INPUT*
                                 (ABSOLUTE-PATH '{^ VALUE} PATH))
                            0)
                         (< (GDP *INPUT*
                                 (ABSOLUTE-PATH '{^ VALUE} PATH))
                            100)))
                   (DIGIT NO))
                  ((DIGIT YES))))
                (ALT
                 (((MARK-DEFINITE YES) (PATTERN (DET HEAD))
                   (DET ((CAT ARTICLE) (DEFINITE YES)))
                   (HEAD
                    ((CAT ORDINAL) (DIGIT {^ ^ DIGIT})
                     (VALUE {^ ^ VALUE}) (LEX {^ ^ LEX})
                     (NUMBER {^ ^ NUMBER}) (GENDER {^ ^ GENDER})))
                   (CSET ((- HEAD))))
                  ((MARK-DEFINITE NO)))))
               ((CAT ARTICLE)
                (ALT (:WAIT DEFINITE)
                 (((DEFINITE NO)) ((DEFINITE YES) (LEX "ha")))))
               ((CAT PHRASE))
               ((CAT QUANTIFIER)
                (ALT QUANTIFIER-TYPE
                 (((TYPE AMOUNT) (PATTERN (DOTS HEAD))
                   (HEAD ((LEX {^ ^ LEX})))
                   (ALT
                    (((DEFINITE NO) (HEAD ((CAT PHRASE)))
                      (PATTERN (HEAD)))
                     ((DEFINITE YES)
                      (ALT
                       (((MORPH-AS QUANTIFIER) (HEAD ((CAT PHRASE))))
                        ((MORPH-AS ADJ)
                         (HEAD
                          ((CAT ADJ) (NISMAX {^ ^ NISMAX})
                           (NUMBER {^ ^ NUMBER})
                           (GENDER {^ ^ GENDER}))))))
                      (ALT
                       (((NISMAX NO)
                         (DET ((CAT ARTICLE) (DEFINITE YES)))
                         (PATTERN (DET HEAD)))
                        ((NISMAX YES) (PATTERN (HEAD)))))))))
                  ((TYPE TOTAL)))))
               ((CAT QUANT-PARTITIVE)
                (ALT
                 (((QUANTITY GIVEN) (OBJECT GIVEN)
                   (PATTERN (QUANTITY OBJECT)))
                  ((QUANTITY NONE) (PATTERN (HEAD))
                   (HEAD ((LEX {^ ^ LEX}) (CAT PHRASE)))))))
               ((CAT FRACTION)
                (CONTROL
                 (NUMBERP (GDP *INPUT* (ABSOLUTE-PATH '{^ NUM} PATH))))
                (CONTROL
                 (NUMBERP (GDP *INPUT* (ABSOLUTE-PATH '{^ DEN} PATH))))
                (DIGIT ((ALT (NO YES)))))
               ((CAT LIST) (ELEMENTS {^ DISTINCT})
                (CSET ((- SEMR KIND)))
                (ALT LIST
                 (:DEMO "How many elements are there in the list?")
                 (((ELEMENTS NONE))
                  ((ELEMENTS ((CAR GIVEN) (CDR NONE)))
                   (FIRST {^ ELEMENTS CAR}) (CSET (FIRST))
                   (PATTERN (FIRST)))
                  ((FIRST {^ ELEMENTS CAR}) (FIRST GIVEN)
                   (REST ((CAT LIST) (ELEMENTS {^ ^ ELEMENTS CDR})
                          (ELEMENTS GIVEN)))
                   (CSET (FIRST REST)) (PATTERN (FIRST REST))))))))))
