(defrule ask-sleep-work-shift
    (odpowiedz favorite-thing sleep)
    (not (odpowiedz sleep-work-shift ?))
    (not (wniosek $?))
    =>
    (assert (pytanie sleep-work-shift yes no))
)
;27
(defrule odp-sleep-brat
    (odpowiedz favorite-thing sleep)
    (odpowiedz sleep-work-shift yes)
    =>
    (assert (wniosek brown-bat junkie))
)

(defrule ask-sleep-cuddly
    (odpowiedz favorite-thing sleep)
    (odpowiedz sleep-work-shift no)
    (not (odpowiedz cuddly ?))
    (not (wniosek $?))
    =>
    (assert (pytanie cuddly my_mom other))
)

;28
(defrule odp-swim-armadillo
    (odpowiedz favorite-thing sleep)
    (odpowiedz sleep-work-shift no)
    (odpowiedz cuddly my_mom)
    =>
    (assert (wniosek giant-armadillo loaded))
)

;29
(defrule odp-swim-koala
    (odpowiedz favorite-thing sleep)
    (odpowiedz sleep-work-shift no)
    (odpowiedz cuddly other)
    =>
    (assert (wniosek koala-bear flirt))
)