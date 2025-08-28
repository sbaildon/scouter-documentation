import Config

config :ecto_sqlite3,
  binary_id_type: :string,
  uuid_type: :string

config :logger, :default_formatter, format: "[$level] $message\n"

config :phoenix, :plug_init_mode, :runtime
config :phoenix, :stacktrace_depth, 20

config :phoenix_live_view,
  debug_heex_annotations: true,
  debug_attributes: true,
  enable_expensive_runtime_checks: true

config :scouter_documentation, Documentation.Repo,
  stacktrace: true,
  show_sensitive_data_on_connection_error: true

config :scouter_documentation, DocumentationWeb.Endpoint,
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  watchers: [
    esbuild: {Esbuild, :install_and_run, [:scouter_documentation, ~w(--sourcemap=inline --watch)]},
    tailwind: {Tailwind, :install_and_run, [:scouter_documentation, ~w(--watch)]}
  ],
  live_reload: [
    web_console_logger: true,
    patterns: [
      ~r"priv/static/(?!uploads/).*(js|css|png|jpeg|jpg|gif|svg)$",
      ~r"priv/gettext/.*(po)$",
      ~r"lib/scouter_documentation_web/(?:controllers|live|components|router)/?.*\.(ex|heex)$"
    ]
  ]

config :scouter_documentation, dev_routes: true

config :swoosh, :api_client, false
