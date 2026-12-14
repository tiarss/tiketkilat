-include .env
export

.PHONY: run dev test lint up down migrate-new migrate-up migrate-down

run:
	go run ./cmd/api

dev:
	air

test:
	go test -race ./...

lint:
	golangci-lint run

up:
	docker compose up -d

down:
	docker compose down

migrate-new:
	migrate create -ext sql -dir db/migrations -seq $(name)

migrate-up:
	migrate -path db/migrations -database "$(DATABASE_URL)" up

migrate-down:
	migrate -path db/migrations -database "$(DATABASE_URL)" down 1