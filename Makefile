# Local development. The API reads the database url from the environment
DATABASE_URL = 
export DATABASE_URL

.PHONY: up down run test

# start Postgres and wait until it  is healthy
up:
	docker compose up -d --wait

# stop Postgres (the data stays in it volume)
down:
	docker compose down

# build the API into bin and run it
run:
	go build -o bin/api ./cmd/api
	./bin/api

test:
	go test -race ./...  