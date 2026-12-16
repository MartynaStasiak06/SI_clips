(defrule ask-hit-it-quit-it
    (odpowiedz favorite-thing mate)
    (not (odpowiedz hit-it-quit-it ?))
    (not (wniosek $?))
    =>
    (assert (pytanie hit-it-quit-it yes no))
)

;11
(defrule odp-mate-dolphin
    (odpowiedz favorite-thing mate)
    (odpowiedz hit-it-quit-it yes)
    =>
    (assert (wniosek bottlenose-dolphin flirt))
)

(defrule ask-stay-at-home-dad
    (odpowiedz favorite-thing mate)
    (odpowiedz hit-it-quit-it no)
    (not (odpowiedz stay-at-home-dad ?))
    (not (wniosek $?))
    =>
    (assert (pytanie stay-at-home-dad yes no))
)

;12
(defrule odp-mate-seahorse
    (odpowiedz favorite-thing mate)
    (odpowiedz hit-it-quit-it no)
    (odpowiedz stay-at-home-dad yes)  
    =>
    (assert (wniosek pygmy-seahorse loaded))
)

;13
(defrule odp-mate-dove
    (odpowiedz favorite-thing mate)
    (odpowiedz hit-it-quit-it no)
    (odpowiedz stay-at-home-dad no)  
    =>
    (assert (wniosek turtle-dove celebrity))
)