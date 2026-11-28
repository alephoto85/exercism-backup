(defpackage :pal-picker
  (:use :cl)
  (:export :pal-picker :habitat-fitter :feeding-time-p
           :pet :play-fetch))

(in-package :pal-picker)

(defun pal-picker (personality)
  (case personality
    (:lazy "Cat")
    (:energetic "Dog" )
    (:quiet "Fish")
    (:hungry "Rabbit")
    (:talkative "Bird")
    (otherwise "I don't know... A dragon?")))

(defun habitat-fitter (weight)
  (cond
    ((<= weight 0) :just-your-imagination)
    ((<= weight 9) :small)
    ((<= weight 19) :medium)
    ((<= weight 39) :large)
    ((>= weight 40) :massive)))

(defun feeding-time-p (fullness)
  (if (< 20 fullness) "All is well." "It's feeding time!"))

(defun pet (pet)
  (if (string= pet "Fish") T nil))

(defun play-fetch (pet)
  (if (string= pet "Dog") NIL "Maybe not with this pet..."))
