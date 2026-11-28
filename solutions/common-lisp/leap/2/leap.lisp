(defpackage :leap
  (:use :cl)
  (:export :leap-year-p))

(in-package :leap)

;; Int 1
;; (defun leap-year-p (year)
;;  (and (zerop (mod year 4)) (or (zerop (mod year 400)) (not (zerop (mod year 100))))))

(defun is-divisible (num1 num2)
  (zerop (mod num1 num2)))

(defun leap-year-p (year)
  (and (is-divisible year 4) 
       (or (is-divisible year 400)
       (not (is-divisible year 100)))))