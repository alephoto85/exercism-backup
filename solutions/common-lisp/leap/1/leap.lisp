(defpackage :leap
  (:use :cl)
  (:export :leap-year-p))

(in-package :leap)

(defun leap-year-p (year)
  (and (zerop (mod year 4)) (or (zerop (mod year 400)) (not (zerop (mod year 100))))))
