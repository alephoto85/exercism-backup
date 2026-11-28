(defpackage :lillys-lasagna-leftovers
  (:use :cl)
  (:export
   :preparation-time
   :remaining-minutes-in-oven
   :split-leftovers))

(in-package :lillys-lasagna-leftovers)

;; Define function preparation-time
(defun preparation-time (&rest layers)
  (* 19 (length layers)))

;; Define function remaining-minutes-in-oven
(defun remaining-minutes-in-oven (&optional (style :normal))
  (let ((n 337))
    (case style
      (:very-long (+ n 200))
      (:longer (+ n 100))
      (:normal n)
      (:shorter (- n 100))
      (:very-short (- n 200))
      (otherwise 0))))

;; Define function split-leftovers
(defun split-leftovers (&key (weight nil weight-provided-p) (human 10) (alien 10))
    (cond ((and weight-provided-p (not weight)) :looks-like-someone-was-hungry)
          ((not weight) :just-split-it)
          (t (- weight alien human))))
