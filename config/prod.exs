import Config

config :logger, level: :info

config :scouter_documentation, DocumentationWeb.Endpoint,
  cache_static_manifest: "priv/static/cache_manifest.json",
  server: true

config :swoosh, api_client: Swoosh.ApiClient.Req
