defmodule Documentation.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  require Logger

  @impl true
  def start(_type, _args) do
    children = [
      Documentation.Repo,
      {Ecto.Migrator, repos: Application.fetch_env!(:scouter_documentation, :ecto_repos), skip: skip_migrations?()},
      {DNSCluster, query: Application.get_env(:scouter_documentation, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Documentation.PubSub},
      DocumentationWeb
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Documentation.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl Application
  def start_phase(:post_start, :normal, _args) do
    :systemd.unset_env(:listen_fds)
    :systemd.notify(:ready)
    Logger.info("systemd notify ready")
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl Application
  def config_change(changed, new, removed) do
    DocumentationWeb.changed(changed, new, removed)
    :ok
  end

  defp skip_migrations? do
    # By default, sqlite migrations are run when using a release
    System.get_env("RELEASE_NAME") == nil
  end
end
