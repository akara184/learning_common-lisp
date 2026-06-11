(defpackage rock-paper-scissors
  (:use :cl))


(in-package :rock-paper-scissors)

(defun get-player-choice (options)
  (format t "Please enter either ->  ~{~A~^, ~}: ~%" options)
  (force-output)

  (let ((choice  (string-downcase (read-line))))  
    (if (member choice options :test #'equal)
        choice
        (get-player-choice options))))

(defun game ()
  (let* ((options '("rock" "paper" "scissors"))
         (cpu-choice (nth (random (length options) (make-random-state t)) options))
         (player-choice (get-player-choice options)))


    (cond 
      ;; When a draw has occured 
      ((equal cpu-choice player-choice)
       (format t "You entered: ~A, CPU entered: ~A. It's a Draw~%" player-choice cpu-choice))
      
      ;; If users enters rock and cpu enter scissorsn
      ((and (equal player-choice "rock")
            (equal cpu-choice "scissors"))
       (format t "You entered: ~A, CPU entered: ~A. You win!!~%" player-choice cpu-choice))
       
      ;; If users enters paper and cpu enters rockN
      ((and (equal player-choice "paper")
            (equal cpu-choice "rock"))
       (format t "You entered: ~A, CPU entered: ~A. You win!!~% " player-choice cpu-choice))
      
      ;; If users enters scissors  and cpu enters paper
      ((and (equal player-choice "scissors")
            (equal cpu-choice "paper"))
       (format t "You entered: ~A, CPU entered: ~A. You win!!~% " player-choice cpu-choice))

      (t (format t "You entered: ~A, CPU entered: ~A. YOU LOST!!~% " player-choice cpu-choice))
      
      )))



(game)



;;Anotacões:
;; Simplificado:

;; (cpu-choice (nth (random (3) (RANDOM-SIM)) options))
;; (cpu-choice (nth "1... 2... 3..."
;; CPU-CHOICE -> Verifica o tamanho da lista (3)
;;            -> Random = 3(Tamanho da lista)
;;            -> nth lista(options)
;;               ^^^ Retorna o elemento de uma lista na posição dada
;;
;; the eq: compara o objeto
;; the equal: compara o valor


;; (member "rock" '("rock" "paper" "scissors") :test #'equal)
;                                                 ↑    ↑
;                                                nome  valor



;;Explicando #Member:
;; Member, member-if, and member-if-not each search list for item or for a top-level element that satisfies the test. member — função que verifica se um elemento existe dentro de uma lista.
;; Detalhe: Member usa eq, invés de equal como padrão. 


;;Explicando: "~{~A~^   ~}"

;; The ~{ ~} Iterar sobre uma lista: 
;; ~{ abre um loop. Ele diz: "repita o que está entre ~{ e ~} para cada elemento da lista que eu passar". ~} fecha o loop

;; The ~^:
;; within the body of a ~{ directive, the ~^ causes the iteration to stop immediately, without processing the rest of the control string, when no elements remain in the list. Thus, to avoid printing the comma and space after the last element of a list, you can precede them with a ~^. OBS: "~^," is different than "~^"


;; Use let quando as variáveis são realmente independentes. Use let* quando alguma variável depende de outra,
