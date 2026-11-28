(defpackage :lillys-lasagna
  (:use :cl)
  (:export :expected-time-in-oven
           :remaining-minutes-in-oven
           :preparation-time-in-minutes
           :elapsed-time-in-minutes))

(in-package :lillys-lasagna)

;; Define function expected-time-in-oven
(defun expected-time-in-oven ()
  "Returns how many minutes the lasagna should be in the oven"
  337)

;; Define function remaining-minutes-in-oven
(defun remaining-minutes-in-oven (actual-minutes)
  "Takes the actual minutes the lasagna has been in the oven as 
  a parameter and returns how many minutes the lasagna 
  still has to remain in the oven"
  (- (expected-time-in-oven) actual-minutes))

;; Define function preparation-time-in-minutes
(defun preparation-time-in-minutes (layers)
  "Returns how many minutes Lilly spent preparing the lasagna"
  (* layers 19))

;; Define function elapsed-time-in-minutes
(defun elapsed-time-in-minutes (layers actual-minutes)
  "The function should return how many minutes Lilly has worked on cooking the lasagna, which is the sum of the preparation time in minutes, and the time in minutes the lasagna has spent in the oven at the moment"
  (+ (- (expected-time-in-oven)(remaining-minutes-in-oven actual-minutes))(preparation-time-in-minutes layers)))