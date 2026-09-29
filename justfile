set shell := ["powershell.exe", "-c"]

run:
    docker compose exec web uv run manage.py runserver 0.0.0.0:8000
up:
    docker compose up -d

down:
    docker compose down

build:
    docker compose build

restart:
    docker compose restart web

ps:
    docker compose ps -a

logs:
    docker compose logs --tail=50 web

manage *ARGS:
    docker compose exec web uv run manage.py {{ARGS}}

migrate:
    just manage migrate

makemigrations:
    just manage makemigrations

superuser:
    just manage createsuperuser

shell:
    docker compose exec web uv run manage.py shell

bash:
    docker compose exec web bash

add *ARGS:
    docker compose exec web uv add {{ARGS}}

