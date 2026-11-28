(defpackage :two-fer
  (:use :cl)
  (:export :twofer))
(in-package :two-fer)

(defun twofer (&optional name)
  (format nil "One for ~A, one for me." (or name "you")))

;; My original solution:
;; (defun twofer (&optional (name "you"))
;;  (if (string= name nil)
;;      (format nil "One for you, one for me.")
;;      (format nil "One for ~A, one for me." name)))
