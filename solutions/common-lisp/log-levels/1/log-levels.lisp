(defpackage :log-levels
  (:use :cl)
  (:export :log-message :log-severity :log-format))

(in-package :log-levels)

(defun log-message (log-string)
  (subseq log-string 8))

(defun log-severity (log-string)
  (let ((str (subseq log-string 1 5)))
  (cond 
    ((string-equal "warn" str) :getting-worried)
    ((string-equal "ohno" str) :run-for-cover)
    ((string-equal "info" str) :everything-ok))))

(defun log-format (log-string)
  (case (log-severity log-string)
  (:everything-ok (string-downcase (subseq log-string 8)))
  (:run-for-cover (string-upcase (subseq log-string 8)))
  (:getting-worried (string-capitalize (subseq log-string 8)))))
