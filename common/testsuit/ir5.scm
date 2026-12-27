;; append([a, b], [c, e], Z)
(define _ir5_1
  '((cat append) 
    (x ~(a b))
    (y ~(c d))))

;; append([a, X, c], [d, e], [a, b | Z])
(define _ir5_2
  '((cat append)
    (x ((car a)
        (cdr ( ;; no car given
              (cdr ~(c))))))
    (y ~(d e))
    (z ((car a)
        (cdr ((car b)
              ;; no cdr given
              ))))))
