; Lemma 2 of the paper: no integer lies strictly between 2 and 3.
(declare-const x Int)
(assert (> x 2))
(assert (< x 3))
(check-sat)
