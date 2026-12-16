(defrule ask-swim-where
    (odpowiedz favorite-thing swim)
    (not (odpowiedz swim-where ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-where the-sand in-the-shallows the-deep-blue-sea no-the-deep))
)

; 14
(defrule odp-swim-monitor
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-sand)
    =>
    (assert (wniosek desert-monitor rebel))
)

(defrule ask-shallows
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (not (odpowiedz shallows ?))
    (not (wniosek $?))
    =>
    (assert (pytanie shallows sidewalk lakes streams))
)

(defrule ask-swim-french-fries
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows sidewalk)
    (not (odpowiedz swim-french-fries ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-french-fries yes no))
)

;15
(defrule odp-swim-shall-algae
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows sidewalk)
    (odpowiedz swim-french-fries no)
    =>
    (assert (wniosek probably-algae brainiac))
)

;16
(defrule odp-swim-shall-pigeon
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows sidewalk)
    (odpowiedz swim-french-fries yes)
    =>
    (assert (wniosek feral-pigeon accident-prone))
)

(defrule ask-swim-boyancy
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows lakes)
    (not (odpowiedz boyancy ?))
    (not (wniosek $?))
    =>
    (assert (pytanie boyancy rock tried))
)

;17
(defrule odp-swim-shall-mussel
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows lakes)
    (odpowiedz boyancy rock)    
    =>
    (assert (wniosek thick-shelled-river-mussel brainiac))
)

;18
(defrule odp-swim-shall-lesser
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows lakes)
    (odpowiedz boyancy tried)    
    =>
    (assert (wniosek lesser-snow-goose flirt))
)


(defrule ask-swim-recreationally
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows streams)
    (not (odpowiedz swim-reacr ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-reacr goof intense))
)

;19
(defrule odp-swim-shall-otter
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows streams)
    (odpowiedz swim-reacr goof)
    =>
    (assert (wniosek eurasion-river-otter socialite))
)

;20
(defrule odp-swim-shall-pirhana
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where in-the-shallows)
    (odpowiedz shallows streams)
    (odpowiedz swim-reacr intense)
    =>
    (assert (wniosek red-pirhana anger-issues))
)
;KONIECCCCCCCCCCCCC IN THE SHALLOLWSSOS

(defrule ask-swim-alone
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-deep-blue-sea)
    (not (odpowiedz swim-alone ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-alone yes no))
)

(defrule ask-swim-bummer
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-deep-blue-sea)
    (odpowiedz swim-alone yes)
    (not (odpowiedz swim-bummer ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-bummer mean invisble))
)

;21
(defrule odp-swim-deep-bull
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-deep-blue-sea)
    (odpowiedz swim-alone yes)
    (odpowiedz swim-bummer mean)
    =>
    (assert (wniosek bull-shark anger-issues))
)
;22
(defrule odp-swim-deep-jellyfish
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-deep-blue-sea)
    (odpowiedz swim-alone yes)
    (odpowiedz swim-bummer invisble)
    =>
    (assert (wniosek transparent-jellyfish rebel))
)

(defrule ask-swim-with-who
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-deep-blue-sea)
    (odpowiedz swim-alone no)
    (not (odpowiedz swim-with-who ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-with-who life-mate facebook-friends))
)

;23
(defrule odp-swim-deep-angelfish
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-deep-blue-sea)
    (odpowiedz swim-alone no)
    (odpowiedz swim-with-who life-mate)
    =>    
    (assert (wniosek french-angelfish flirt))
)
;24
(defrule odp-swim-deep-barrcuda
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where the-deep-blue-sea)
    (odpowiedz swim-alone no)
    (odpowiedz swim-with-who facebook-friends)
    =>    
    (assert (wniosek yellowtail-barracuda socialite))
)

(defrule ask-swim-are-you-scary
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where no-the-deep)
    (not (odpowiedz are-you-scary ?))
    (not (wniosek $?))
    =>
    (assert (pytanie are-you-scary yes no))
)

(defrule ask-swim-more-of
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where no-the-deep)
    (odpowiedz are-you-scary yes)
    (not (odpowiedz swim-more-of ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-more-of teeth appendages))
)

(defrule ask-swim-more
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where no-the-deep)
    (odpowiedz are-you-scary no)
    (not (odpowiedz swim-more-of ?))
    (not (wniosek $?))
    =>
    (assert (pytanie swim-more-of teeth appendages))
)

;25
(defrule odp-swim-viperfish
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where no-the-deep)
    (odpowiedz are-you-scary ?)
    (odpowiedz swim-more-of teeth)   
    =>
    (assert (wniosek viperfish anger-issues))
)
;26
(defrule odp-swim-gsquid
    (odpowiedz favorite-thing swim)
    (odpowiedz swim-where no-the-deep)
    (odpowiedz are-you-scary ?)
    (odpowiedz swim-more-of appendages)   
    =>
    (assert (wniosek giantsquid brainiac))
)

