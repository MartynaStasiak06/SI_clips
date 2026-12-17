(defrule ask-run-how-fast
    (odpowiedz favorite-thing run)
    (not (odpowiedz run-how-fast ?))
    (not (wniosek $?))
    =>
    (assert (pytanie run-how-fast pretty-quick fly walk))
)

(defrule ask-run-mostly-indoors
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast pretty-quick)
    (not (odpowiedz run-mostly-indoors ?))
    (not (wniosek $?))
    =>
    (assert (pytanie run-mostly-indoors yes no))
)

(defrule ask-run-own-or-rent
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast pretty-quick)
    (odpowiedz run-mostly-indoors yes)
    (not (odpowiedz run-own-or-rent ?))
    (not (wniosek $?))
    =>
    (assert (pytanie run-own-or-rent pee-on-it between-floors))
)

;run pretty quick yes pee  1
(defrule odp-miniature-schauzer
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast pretty-quick)
    (odpowiedz run-mostly-indoors yes)
    (odpowiedz run-own-or-rent pee-on-it)
    =>
    (assert (wniosek miniature-schnauzer loaded))
)

;run pretty quick  yes between floors 2
(defrule odp-cockroach
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast pretty-quick)
    (odpowiedz run-mostly-indoors yes)
    (odpowiedz run-own-or-rent between-floors)
    =>
    (assert (wniosek cockroach junkie))
)

(defrule ask-whats-on-your-ipod
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast pretty-quick)
    (odpowiedz run-mostly-indoors no)
    (not (odpowiedz whats-on-your-ipod ?))
    (not (wniosek $?))
    =>
    (assert (pytanie whats-on-your-ipod kentucky hakuna))
)

;run pretty quick no kentucky 3
(defrule odp-quarterhorse
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast pretty-quick)
    (odpowiedz run-mostly-indoors no)
    (odpowiedz whats-on-your-ipod kentucky)
    =>
    (assert (wniosek quarterhorse socialite))
)

;run pretty quick no hakuna matata 4
(defrule odp-hakuna
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast pretty-quick)
    (odpowiedz run-mostly-indoors no)
    (odpowiedz whats-on-your-ipod hakuna)
    =>
    (assert (wniosek african-lion celebrity))
)

;PRETTY QUICK OKNIEC

(defrule ask-literally
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast fly)
    (not (odpowiedz literally ?))
    (not (wniosek $?))
    =>
    (assert (pytanie literally yes no))
)
;run fast literally yes 5
(defrule odp-falcon
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast fly)
    (odpowiedz literally yes)
    =>
    (assert (wniosek peregrine-falcon rebel))
)

(defrule ask-how-so
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast fly)
    (odpowiedz literally no)
    (not (odpowiedz how-so ?))
    (not (wniosek $?))
    =>
    (assert (pytanie how-so in-my-dreams metaphocostam))
)
;run fast no in my dreams 6
(defrule odp-tanzania
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast fly)
    (odpowiedz literally no)
    (odpowiedz how-so in-my-dreams)
    =>
    (assert (wniosek tanzania-ostrich flirt))
)

;7
(defrule odp-cheetah
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast fly)
    (odpowiedz literally no)
    (odpowiedz how-so metaphocostam)
    =>
    (assert (wniosek cheetah jock))
)

;KONIEC FAST I FLY

(defrule ask-with-haste
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast walk)
    (not (odpowiedz with-haste ?))
    (not (wniosek $?))
    =>
    (assert (pytanie with-haste yes no))
)

;8
(defrule odp-galapagos
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast walk)
    (odpowiedz with-haste no)
    =>
    (assert (wniosek galapagos-tortoise brainiac))
)

(defrule ask-hows-your-posture
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast walk)
    (odpowiedz with-haste yes)
    (not (odpowiedz hows-your-posture ?))
    (not (wniosek $?))
    =>
    (assert (pytanie hows-your-posture bloody-good quasimodo))
)
;9
(defrule odp-kangaroo
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast walk)
    (odpowiedz with-haste yes)
    (odpowiedz hows-your-posture bloody-good)
    =>
    (assert (wniosek antilopine-kangaroo socialite))
)
;10
(defrule odp-gorilla
    (odpowiedz favorite-thing run)
    (odpowiedz run-how-fast walk)
    (odpowiedz with-haste yes)
    (odpowiedz hows-your-posture quasimodo)
    =>
    (assert (wniosek silverback-gorilla jock))
)