import Config

config :ecto_sqlite3,
  binary_id_type: :binary,
  uuid_type: :binary,
  foreign_keys: :on,
  journal_mode: :wal,
  json_library: JSON

config :esbuild,
  version: "0.25.4",
  scouter_documentation: [
    args:
      ~w(js/app.js --bundle --target=es2022 --outdir=../priv/static/assets/js --external:/fonts/* --external:/images/* --alias:@=.),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => [Path.expand("../deps", __DIR__), Mix.Project.build_path()]}
  ]

config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

config :scouter_documentation, Documentation.Repo,
  migration_primary_key: [name: :id, type: :uuid, null: false],
  migration_timestamps: [type: :utc_datetime_usec]

config :scouter_documentation, DocumentationWeb.Endpoint,
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: DocumentationWeb.ErrorHTML, json: DocumentationWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: Documentation.PubSub

config :scouter_documentation,
  namespace: Documentation,
  ecto_repos: [Documentation.Repo],
  generators: [timestamp_type: :utc_datetime, binary_id: true]

config :tailwind,
  version: "4.1.7",
  scouter_documentation: [
    args: ~w(
      --input=assets/css/app.css
      --output=priv/static/assets/css/app.css
    ),
    cd: Path.expand("..", __DIR__)
  ]

import_config "#{config_env()}.exs"
