(define gr '((cat np)
             %trace-on%
             (n ((cat noun) (number {^ ^ number})))
             (m (({^ alt} (a {b f} #(under c) ((f g))))))
             (opt ((a b)))
             (lex ((ralt ("a" "b" "c"))))
             ;; (a #(external jerk))
             (control (number? @{^ cardinal value}))
             (alt proper (:wait (({^2 a b} given))) (:index proper) (none))))
