.PHONY: all install format format-check analyze test test-ci fix upgrade pub-outdated clean

all: format-check analyze test

install:
	dart pub get

format:
	dart format .

format-check:
	dart format --output=none --set-exit-if-changed .

analyze:
	dart analyze

test:
	dart test

test-ci: format-check analyze
	dart test --reporter=compact

fix:
	dart fix --apply
	dart format .

pub-outdated:
	dart pub outdated

upgrade:
	dart pub upgrade --major-versions --tighten

clean:
	rm -rf .dart_tool/
