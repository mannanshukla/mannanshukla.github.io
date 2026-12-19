PANDOC ?= pandoc
CHROME ?= /Applications/Google Chrome.app/Contents/MacOS/Google Chrome

# Ship the same page that Chrome prints. Keep the last good pair if a check fails.
.PHONY: all check clean index.html resume.pdf resume.html
all:
	@PANDOC="$(PANDOC)" CHROME="$(CHROME)" ./build.sh
	@ln -sf index.html resume.html

# Retain the previous local build targets without maintaining a second HTML file.
index.html resume.pdf resume.html: all

check:
	@PANDOC="$(PANDOC)" ./build.sh --check

clean:
	rm -f resume.html
