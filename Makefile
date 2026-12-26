CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4547-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4547 demo
grafico:
	./bin/ara4547 grafico assets/grafico.svg
serve:
	./bin/ara4547 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4547 demo
	./bin/ara4547 grafico /tmp/ara4547-grafico.svg
	diff assets/grafico.svg /tmp/ara4547-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4547-bin
clean:
	rm -f bin/ara4547-bin
