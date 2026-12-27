CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4935-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4935 demo
grafico:
	./bin/ara4935 grafico assets/grafico.svg
serve:
	./bin/ara4935 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4935 demo
	./bin/ara4935 grafico /tmp/ara4935-grafico.svg
	diff assets/grafico.svg /tmp/ara4935-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4935-bin
clean:
	rm -f bin/ara4935-bin
