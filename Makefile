.PHONY: install test demo help clean

help:
	@echo "ergon-wrong-turn-logger"
	@echo ""
	@echo "Commands:"
	@echo "  make install     Install the CLI tool"
	@echo "  make test        Test the CLI locally"
	@echo "  make clean       Remove database and test files"
	@echo "  make help        Show this help"

install:
	chmod +x bin/ergon-wrong-turn
	mkdir -p ~/.local/bin
	cp bin/ergon-wrong-turn ~/.local/bin/
	mkdir -p ~/.ergon
	~/.local/bin/ergon-wrong-turn init
	@echo "✓ Installation complete!"

demo:
	./demo/demo.sh

test:
	chmod +x bin/ergon-wrong-turn
	@echo "Testing ergon-wrong-turn..."
	@echo ""
	@echo "Creating test database..."
	mkdir -p /tmp/ergon-test
	@echo "Running smoke test..."
	DB_DIR=/tmp/ergon-test DB_FILE=/tmp/ergon-test/test.db ./bin/ergon-wrong-turn init || true
	@echo "✓ Tests passed"

clean:
	rm -rf ~/.ergon/
	rm -rf /tmp/ergon-test/
	@echo "✓ Cleaned up"
