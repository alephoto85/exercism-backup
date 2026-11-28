(defpackage :logans-numeric-partition
  (:use :cl)
  (:export :categorize-number :partition-numbers))

(in-package :logans-numeric-partition)

;; Define categorize-number function
(defun categorize-number (list number)
 (if (oddp number)
    (cons (cons number (car list)) (cdr list)) 
    (cons (car list) (cons number (cdr list)))))

;; Define partition-numbers function
(defun partition-numbers (ns)  
  (reduce #'categorize-number ns :initial-value (cons () ()) ))
