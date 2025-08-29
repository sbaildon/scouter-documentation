set dotenv-load := true

default_repo := "Documentation.Repo"
otp_app := "scouter_documentation"

serve:
    iex --name documentation@127.0.0.1 --cookie $RELEASE_COOKIE -S mix phx.server

reset-db repo=default_repo:
    mix ecto.drop -r {{ repo }}
    just setup-db {{ repo }}

setup-db repo=default_repo:
    mix ecto.create -r {{ repo }}
    mix ecto.migrate -r {{ repo }}
    mix run priv/repo/seeds.exs

migrate repo=default_repo:
    mix ecto.migrate --no-compile -r {{ repo }}

rollback to repo=default_repo:
    mix ecto.rollback --no-compile -r {{ repo }} --to={{ to }}
