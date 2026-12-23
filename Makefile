# Your own build. AlphaReview runs this once and requires it to succeed.
.PHONY: verify
verify:
	cd lean && lake build
	z3 z3/bound.smt2
