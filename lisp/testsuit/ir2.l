;;; --- Mode:Lisp; Syntax:Common-Lisp; Package:FUG3 ---
;;; ------------------------------------------------------------
;;; File        : IR2.L
;;; Description : Simple inputs to test GR2.
;;; Author      : Michael Elhadad
;;; Created     : 20-Jun-88
;;; Modified    : 18 May 90
;;; Language    : Common Lisp
;;; Package     : FUG3
;;; ------------------------------------------------------------


(defmacro define (var value) `(setq ,var ,value))
(load (concatenate 'string *cfuf-common-path* "testsuit/ir2.scm"))

(format t "The examples in IR0 and IR1 won't work with GR2~%")

(defun ir2_1 ()
  (format t "ir2_1 -> Mice are eaten by thieves~%")
  (setq ir2_1 _ir2_1))

(ir2_1)

(setq *ir-list* (list (cons ir2_1 "ir2_1")))
