(define fd
  '((a b)
    ({c d a} f)
    (lex "hello world!")
    (control (not (equal? @{^ c d a} 'main-clause)))
    ({b d control} (string? @{a}))))
