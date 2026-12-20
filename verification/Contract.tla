---- MODULE Contract ----
\* sync: a0ca6df89eb08dde77ea388d1cff6a35e4723a5a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@a0ca6df
\* anchor accepted: verification/model.k:6@a0ca6df
\* anchor post: verification/model.k:6@a0ca6df
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,4,6,8}
Observed == {1,2,4,6,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@a0ca6df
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
