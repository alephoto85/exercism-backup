(defpackage :reporting-for-duty
  (:use :cl)
  (:export :format-quarter-value :format-two-quarters
           :format-two-quarters-for-reading))

(in-package :reporting-for-duty)

;; Define format-quarter-value function.
(defun format-quarter-value (cquarter value)
  (format nil "The value ~a quarter: ~a" cquarter value))

;; Define format-two-quarters function.
(defun format-two-quarters (stream cquarter1 value1 cquarter2 value2)
  (format stream "~%~A~%~A~%"
  (format-quarter-value cquarter1 value1)
  (format-quarter-value cquarter2 value2)))

;; Define format-two-quarters-for-reading function.
(defun format-two-quarters-for-reading (stream cquarter1 value1 cquarter2 value2)
  (format stream "~S"
         (list (format-quarter-value cquarter1 value1)
               (format-quarter-value cquarter2 value2))))
