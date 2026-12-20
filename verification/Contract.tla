---- MODULE Contract ----
\* sync: ba5ca2d4071c68d7bec3e92e5d511021a5538948
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@ba5ca2d
\* anchor accepted: verification/model.k:6@ba5ca2d
\* anchor post: verification/model.k:6@ba5ca2d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,7,8,9,12,13,14,17,18,19}
Observed == {2,3,4,7,8,9,12,13,14,17,18,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@ba5ca2d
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
