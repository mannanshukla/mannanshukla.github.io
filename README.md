# mannanshukla.github.io
random links and whatnot I suppose

## Resume

Edit [resume/resume.md](resume/resume.md) and run `make -C resume` with Pandoc,
Google Chrome and Poppler installed. Set `CHROME` to the browser executable
if it is outside the default macOS location.

The build renders [the web page](resume/resume.html) and prints that same HTML
to [the PDF](resume/resume.pdf). The [`/resume`](resume/index.html) shortcut opens
the PDF and [`/resume/web`](resume/web/index.html) opens the HTML version.
Commit both outputs with the source.
`make -C resume check` verifies the saved page and the PDF's page count,
line breaks and extracted text without launching Chrome.
