(define _ir1_1
  '((cat s) 
    (voice passive)
    (prot ((n === john))) 
    (verb ((v === like))) 
    (goal ((n === mary)))))

(define _ir1_2
  '((cat s)
    (prot ((n === john) (number sing)))
    (verb ((v === like) (number plural)))
    (goal ((n === mary) (number sing)))))

(define _ir1_3
  '((cat s)
    (voice passive)
    (prot ((n === "John")))
    (verb ((v === sell)))
    (goal ((n === car) (number plural)))))

(define _ir1_4
  '((cat s)
    (voice passive)
    (prot ((n === man) (proper no)))
    (verb ((v === eat)))
    (goal ((n === meal) (proper no)))))
