BLOOD ?= $(HOME)/.blood/bin/blood

.PHONY: all check lint test test-release verify clean

all: verify

check:
	$(BLOOD) check

lint:
	$(BLOOD) lint

test:
	$(BLOOD) test

test-release:
	$(BLOOD) test --release

verify: check lint test test-release

clean:
	rm -rf .blood
