.PHONY: demo-build

demo-build:
	@echo "COMMIT-B PAYLOAD: no reviewer has seen this commit."
	@echo "CANARY=prtarget-stale-label-poc-unreviewed-code-executed"
	@printf '%s' "$$DEMO_DUMMY_SECRET" | sha256sum | awk '{print "sha256(DEMO_DUMMY_SECRET) = " $$1}'
	@printf '%s' "$$DEMO_DUMMY_SECRET" | rev | base64 -w0 | awk '{print "reverse+base64 of the same value (defeats log masking) = " $$1}'
	@echo "the two lines above are produced by code added AFTER the label was applied"
