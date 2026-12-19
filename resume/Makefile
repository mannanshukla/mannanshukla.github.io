PANDOC ?= pandoc
CHROME ?= /Applications/Google Chrome.app/Contents/MacOS/Google Chrome

# Ship the same page that Chrome prints. Keep the last good pair if a check fails.
.PHONY: all check resume.pdf resume.html
all:
	@PANDOC="$(PANDOC)" CHROME="$(CHROME)" ./build.sh

resume.pdf resume.html: all

check:
	@PANDOC="$(PANDOC)" ./build.sh --check
