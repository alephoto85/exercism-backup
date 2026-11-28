(defpackage :two-fer
  (:use :cl)
  (:export :twofer))
(in-package :two-fer)

;; (defun twofer (&optional (name "you"))
;; (format nil "One for ~A, one for me" name))

(defun twofer (&optional (name "you"))
  (if (string= name nil)
      (format nil "One for you, one for me.")
      (format nil "One for ~A, one for me." name)))