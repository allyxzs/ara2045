.PHONY: build test demo grafico serve assets check clean
build:
	./bin/ara2045 --version
test:
	node --test tests/*.test.ts
demo:
	./bin/ara2045 demo
grafico:
	./bin/ara2045 grafico assets/grafico.svg
serve:
	./bin/ara2045 serve
assets:
	python3 tools/make_assets.py
check: test
	./bin/ara2045 grafico /tmp/ara2045-grafico-check.svg
	diff assets/grafico.svg /tmp/ara2045-grafico-check.svg
	./bin/ara2045 demo > /dev/null
	./bin/ara2045 classify exemplo/items.json > /dev/null
clean:
	rm -rf node_modules dist __pycache__ tools/__pycache__
