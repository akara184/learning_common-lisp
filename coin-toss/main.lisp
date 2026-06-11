(defpackage coin-toss
  (:use :cl))

(in-package coin-toss)


(defun coin-toss ()
  "Generate a random heads or tails"
  (let ((number (random 2 (make-random-state t))))
    (if (= number 0)
        "heads"
        "tails")))

(defun prompt ()
  "Get user input and loop if it is not 'head' or 'tails'"
  (format t "Digite sua moeda:")
  (force-output)
  (let ((guess (string-downcase (read-line))))
    (if (or (string= guess "heads")
            (string= guess "tails"))
        guess
        (prompt))))

(defun game ()
  "Run the actual game"
  (if (string= (prompt)
               (coin-toss))
      (format t "You win! ~%")
      (format t "You loose! ~%")))
