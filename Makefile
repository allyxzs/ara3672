CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3672-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3672 demo
grafico:
	./bin/ara3672 grafico assets/grafico.svg
serve:
	./bin/ara3672 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3672 demo
	./bin/ara3672 grafico /tmp/ara3672-grafico.svg
	diff assets/grafico.svg /tmp/ara3672-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3672-bin
clean:
	rm -f bin/ara3672-bin
