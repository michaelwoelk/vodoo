# Development tasks

# Build binary
build:
    go build -o vodoo .

# Run with real data
run: build
    ./vodoo

# Run with demo data
demo: build
    ./vodoo --data dataTest

# Run tests
test:
    go test ./...

# Format and vet
lint:
    gofmt -l .
    go vet ./...

# Fix group permissions for both users (needs sudo)
fix-perms:
    sudo chgrp -R share .
    sudo chmod -R g+w .
    sudo find . -type d -exec chmod g+s {} +
