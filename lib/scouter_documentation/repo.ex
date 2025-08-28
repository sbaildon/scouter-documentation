defmodule Documentation.Repo do
  use Ecto.Repo,
    otp_app: :scouter_documentation,
    adapter: Ecto.Adapters.SQLite3
end
