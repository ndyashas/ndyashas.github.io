.PHONY: cv build serve clean

cv:
	typst compile --root . cv/cv.typ static/cv.pdf
	mkdir -p static/static
	cp static/cv.pdf static/static/CV.pdf

build: cv
	hugo --gc --minify

serve: cv
	hugo server -D

clean:
	rm -rf public resources static/cv.pdf static/static
