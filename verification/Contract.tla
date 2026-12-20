---- MODULE Contract ----
\* sync: 1af32f9ba3d1b63a82bf3dc7f894bed4b150dc7d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@1af32f9
\* anchor accepted: verification/model.k:6@1af32f9
\* anchor post: verification/model.k:6@1af32f9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,4,6,8}
Observed == {1,2,4,6,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@1af32f9
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
