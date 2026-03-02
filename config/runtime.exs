import Config

convert = fn term, as ->
  case as do
    :integer ->
      String.to_integer(term)

    :boolean ->
      Truthy.from_string(term)

    _ ->
      raise """
      unknown cast, #{as}, for #{term}
      """
  end
end

env! = fn var ->
  case System.fetch_env(var) do
    {:ok, env} ->
      env

    :error ->
      IO.puts(:stderr, "#{inspect(var)} envrionment is not set")
      System.halt(1)
  end
end

env = fn var, default ->
  System.get_env(var, default)
end

env_as! = fn var, as ->
  env = env!.(var)
  convert.(env, as)
end

env_as = fn var, default, as ->
  env = env.(var, default)
  convert.(env, as)
end

config :scouter_documentation, Documentation.Repo,
  database: env.("DOCUMENTATION_DATABASE_PATH", "/var/lib/scouter/documentation.db"),
  pool_size: String.to_integer(System.get_env("POOL_SIZE") || "5")

config :scouter_documentation, DocumentationWeb.Endpoint,
  url: [host: env!.("DOCUMENTATION_HOST"), port: 443, scheme: "https", path: env.("DOCUMENTATION_PATH", "/")],
  static_url: [port: 443, scheme: "https", path: "/_app/documentation/static"],
  secret_key_base: env!.("DOCUMENTATION_SECRET_KEY_BASE"),
  live_view: [signing_salt: env!.("DOCUMENTATION_SIGNING_SALT")]

if config_env() == :prod do
end
