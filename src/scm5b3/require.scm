(define library-vicinity
  (let ((lv "/usr/local/src/slib/"))
    (lambda () lv)))
(load (in-vicinity (library-vicinity) "require"))
