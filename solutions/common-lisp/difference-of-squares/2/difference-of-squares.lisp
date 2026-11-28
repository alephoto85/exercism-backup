(defpackage :difference-of-squares
  (:use :cl)
  (:export :sum-of-squares
           :square-of-sum
           :difference))

(in-package :difference-of-squares)

;; Interesting alternative with no loop
;; (defun square-of-sum (n) (expt (/ (* n (+ n 1)) 2) 2))

(defun square-of-sum (n)
  "Calculates the square of the sum for a given number."
  (loop :for i :from 1 :to n
        :sum i :into ret
        :finally (return (expt ret 2))))

;;(defun sum-of-squares (n) (/ (* (* n (+ n 1)) (+ (* n 2) 1)) 6))

(defun sum-of-squares (n)
  "Calculates the sum of squares for a given number."
  (loop :for i :from 1 :to n
        :sum (expt i 2)))

(defun difference (n)
  "Finds the diff. between the square of the sum and the sum of the squares."
  (- (square-of-sum n) (sum-of-squares n)))
