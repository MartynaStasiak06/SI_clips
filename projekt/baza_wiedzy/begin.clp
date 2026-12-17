(defrule ask-favorite-thing
    (not (odpowiedz favorite-thing ?))
    (not (wniosek $?))
    =>
    (assert (pytanie favorite-thing run mate swim sleep eat dont-understand))
)
;42
(defrule ans-dont-understand
    (odpowiedz favorite-thing dont-understand)
    =>
    (assert (wniosek belgium-milk-sheep accident-prone))
)