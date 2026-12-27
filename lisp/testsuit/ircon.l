;;; -*- Mode:Lisp; Syntax:Common-Lisp; Package:FUG4 -*-
;;; ------------------------------------------------------------
;;; File        : ICON3.L
;;; Description : Simple inputs to test GCON3
;;; Author      : Michael Elhadad 
;;; Created     : 27-Nov-88
;;; Modified    : 09-Nov-90
;;; Language    : Common Lisp
;;; Package     : FUG4
;;; ------------------------------------------------------------

(format t "ICON3 works with GCON3 only.~%")

(defun ircon_1 ()
  (format t "ircon_1 --> John takes a book from Mary but John is honest.~%")
  (setq ircon_1
	`((cat discourse-segment)
	  (subordinate
	    ((directive 
	       ((th ~(John Mary Book Transfer))
		(u  u1)
		(if ((force assert)))
		(ao ((scale dishonesty)
		     (conclusion 
		       ((process-type attributive)
			(carrier === John)
			(attribute === dishonest)))))
		(pc ((cat clause)
		     (process-type action)
		     (concept Transfer)
		     (agent ((lex "John") (np-type proper)))
		     (benef ((lex "Mary") (np-type proper)))
		     (medium ((lex "book") 
			      (definite no) 
			      (np-type common)))))))))
	  (directive 
	    ((th ~(John Honest))
	     (u  u2)
	     (if ((force assert)))
	     (ao ((scale honesty)))
	     (pc ((cat clause)
		  (process-type attributive)
		  (carrier ((lex "John") (np-type proper)))
		  (attribute ((cat adj)
			      (lex "honest"))))))))))

(ircon_1)

(defun ircon_2 ()
  (format t "ircon_2 --> John steals a book from Mary.~%")
  (setq ircon_2
	`((cat discourse-segment)
	  (directive ((th ~(John Mary Book Transfer))
		      (if ((force assert)))
		      (ao ((scale dishonesty)
			   (conclusion 
			     ((process-type attributive)
			      (carrier === John)
			      (attribute === dishonest)))))
		      (pc ((cat clause)
			   (process-type action)
			   (concept Transfer)
			   (agent ((lex "John") (np-type proper)))
			   (benef ((lex "Mary") (np-type proper)))
			   (medium ((lex "book") 
				    (definite no)
				    (np-type common))))))))))

(ircon_2)


(defun ircon_3 ()
  (format t "ircon_3 --> <fail>~%")
  (setq ircon_3
	`((cat discourse-segment)
	  (directive ((th ~(John Mary Book Transfer))
		      (if ((force assert)))
		      (ao ((scale honesty)
			   (conclusion 
			     ((process-type attributive)
			      (carrier === John)
			      (attribute === honest)))))
		      (pc ((cat clause)
			   (process-type action)
			   (concept Transfer)
			   (agent ((lex "John") (np-type proper)))
			   (benef ((lex "Mary") (np-type proper)))
			   (medium ((lex "book") 
				    (definite no)
				    (np-type common))))))))))

(ircon_3)

  
(defun ircon_4 ()
  (format t "ircon_4 --> John takes a book from Mary.~%")
  (setq ircon_4
	`((cat discourse-segment)
	  (directive ((th ~(John Mary Book Transfer))
		      (if ((force assert)))
		      (pc ((cat clause)
			   (process-type action)
			   (concept Transfer)
			   (agent ((lex "John") (np-type proper)))
			   (benef ((lex "Mary") (np-type proper)))
			   (medium ((lex "book") 
				    (definite no)
				    (np-type common))))))))))
(ircon_4)

(setq *ir-list* (list (cons ircon_1 "ircon_1") (cons ircon_2 "ircon_2") (cons ircon_3 "ircon_3") (cons ircon_4 "ircon_4")))
