(defrule ask-eat-what
    (odpowiedz favorite-thing eat)
    (not (odpowiedz eat-what ?))
    (not (wniosek $?))
    =>
    (assert (pytanie eat-what no-meat with-blood not-picky))
)

(defrule ask-eat-hippie
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what no-meat)
    (not (odpowiedz eat-hippie ?))
    (not (wniosek $?))
    =>
    (assert (pytanie eat-hippie yes no))
)

(defrule ask-eat-beard
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what no-meat)
    (odpowiedz eat-hippie yes)
    (not (odpowiedz eat-beard ?))
    (not (wniosek $?))
    =>
    (assert (pytanie eat-beard full-body tats))
)

;30
(defrule odp-eat-yak
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what no-meat)
    (odpowiedz eat-hippie yes)
    (odpowiedz eat-beard full-body)
    =>
    (assert (wniosek woolly-yak junkie))
)

;31
(defrule odp-eat-zebra
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what no-meat)
    (odpowiedz eat-hippie yes)
    (odpowiedz eat-beard tats)
    =>
    (assert (wniosek grants-zebra rebel))
)

(defrule ask-eat-vote
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what no-meat)
    (odpowiedz eat-hippie no)
    (not (odpowiedz eat-vote ?))
    (not (wniosek $?))
    =>
    (assert (pytanie eat-vote for-guns underground))
)

;32
(defrule odp-eat-african
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what no-meat)
    (odpowiedz eat-hippie no)
    (odpowiedz eat-vote for-guns)
    =>
    (assert (wniosek african-elephant loaded))
)

;33
(defrule odp-eat-worm
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what no-meat)
    (odpowiedz eat-hippie no)
    (odpowiedz eat-vote underground)
    =>
    (assert (wniosek garden-worm brainiac))
)
;KONIEC NO MEATA

(defrule ask-climb-a-tree
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what not-picky)
    (not (odpowiedz climb-a-tree ?))
    (not (wniosek $?))
    =>
    (assert (pytanie climb-a-tree yes no))
)

(defrule ask-eat-so-lazy
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what not-picky)
    (odpowiedz climb-a-tree no)
    (not (odpowiedz eat-so-lazy ?))
    (not (wniosek $?))
    =>
    (assert (pytanie eat-so-lazy months-of-sleep trash-cans))
)

;34
(defrule odp-eat-marmot
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what not-picky)
    (odpowiedz climb-a-tree no)
    (odpowiedz eat-so-lazy months-of-sleep)
    =>
    (assert (wniosek alpine-marmot celebrity))
)

;35
(defrule odp-eat-racoon
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what not-picky)
    (odpowiedz climb-a-tree no)
    (odpowiedz eat-so-lazy trash-cans)
    =>
    (assert (wniosek northern-racoon junkie))
)

(defrule ask-eat-how-quickly
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what not-picky)
    (odpowiedz climb-a-tree yes)
    (not (odpowiedz how-quickly ?))
    (not (wniosek $?))
    =>
    (assert (pytanie how-quickly faster slower-than))
)

;36
(defrule odp-eat-himalayn
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what not-picky)
    (odpowiedz climb-a-tree yes)
    (odpowiedz how-quickly faster)
    =>
    (assert (wniosek himalayn-black-bear jock))
)

(defrule odp-eat-sloth
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what not-picky)
    (odpowiedz climb-a-tree yes)
    (odpowiedz how-quickly slower-than)
    =>
    (assert (wniosek two-toed-sloth accident-prone))
)

;not picky koneic

(defrule ask-eat-do-you-kill
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (not (odpowiedz do-you-kill ?))
    (not (wniosek $?))
    =>
    (assert (pytanie do-you-kill yes no))
)

(defrule ask-eat-why-nott
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (odpowiedz do-you-kill no)
    (not (odpowiedz why-nott ?))
    (not (wniosek $?))
    =>
    (assert (pytanie why-nott someone-else-does steak-extra-rare))
)

;37
(defrule odp-eat-ruppells
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (odpowiedz do-you-kill no)
    (odpowiedz why-nott someone-else-does)
    =>
    (assert (wniosek rupells-griffin-vulture rebel))
)
;38
(defrule odp-eat-leech
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (odpowiedz do-you-kill no)
    (odpowiedz why-nott steak-extra-rare)
    =>
    (assert (wniosek horse-leech junkie))
)

(defrule ask-eat-how-long
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (odpowiedz do-you-kill yes)
    (not (odpowiedz how-long-it-takes ?))
    (not (wniosek $?))
    =>
    (assert (pytanie how-long-it-takes kill-later seconds hours))
)


;39
(defrule odp-eat-spider
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (odpowiedz do-you-kill yes)
    (odpowiedz how-long-it-takes kill-later)
    =>
    (assert (wniosek black-widow-spider celebrity))
)

;40
(defrule odp-eat-crocodile
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (odpowiedz do-you-kill yes)
    (odpowiedz how-long-it-takes seconds)
    =>
    (assert (wniosek saltwater-crocodile jock))
)

;41
(defrule odp-eat-python
    (odpowiedz favorite-thing eat)
    (odpowiedz eat-what with-blood)
    (odpowiedz do-you-kill yes)
    (odpowiedz how-long-it-takes hours)
    =>
    (assert (wniosek burmese-python anger-issues))
)