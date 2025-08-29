defmodule DocumentationWeb do
  @moduledoc """
  The entrypoint for defining your web interface, such
  as controllers, components, channels, and so on.

  This can be used in your application as:

      use DocumentationWeb, :controller
      use DocumentationWeb, :html

  The definitions below will be executed for every controller,
  component, etc, so keep them short and clean, focused
  on imports, uses and aliases.

  Do NOT define functions inside the quoted expressions
  below. Instead, define additional modules and import
  those modules here.
  """
  use Supervisor

  def start_link(opts) do
    Supervisor.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @impl true
  def init(_opts) do
    children = [
      DocumentationWeb.Telemetry,
      {DocumentationWeb.Endpoint, endpoint_config()}
    ]

    opts = [strategy: :one_for_one]
    Supervisor.init(children, opts)
  end

  defp endpoint_config do
    [http: http()]
  end

  defp http do
    case :systemd.listen_fds() do
      [] -> Socket.af_inet6("DOCUMENTATION_PORT", "4000")
      fds -> Socket.socket_activation(fds, Socket.name!("DOCUMENTATION_SOCKET"))
    end
  end

  def changed(changed, _new, removed) do
    DocumentationWeb.Endpoint.config_change(changed, removed)
  end

  def static_paths, do: ~w(assets fonts images favicon.ico robots.txt)

  def router do
    quote do
      use Phoenix.Router, helpers: false

      import Phoenix.Controller
      import Phoenix.LiveView.Router

      # Import common connection and controller functions to use in pipelines
      import Plug.Conn
    end
  end

  def channel do
    quote do
      use Phoenix.Channel
    end
  end

  def controller do
    quote do
      use Phoenix.Controller, formats: [:html, :json]
      use Gettext, backend: DocumentationWeb.Gettext

      import Plug.Conn

      unquote(verified_routes())
    end
  end

  def live_view do
    quote do
      use Phoenix.LiveView

      unquote(html_helpers())
    end
  end

  def live_component do
    quote do
      use Phoenix.LiveComponent

      unquote(html_helpers())
    end
  end

  def html do
    quote do
      use Phoenix.Component

      # Import convenience functions from controllers
      import Phoenix.Controller,
        only: [get_csrf_token: 0, view_module: 1, view_template: 1]

      # Include general helpers for rendering HTML
      unquote(html_helpers())
    end
  end

  defp html_helpers do
    quote do
      # Translation
      use Gettext, backend: DocumentationWeb.Gettext

      import DocumentationWeb.CoreComponents

      # HTML escaping functionality
      import Phoenix.HTML
      # Core UI components
      alias DocumentationWeb.Layouts

      # Common modules used in templates
      alias Phoenix.LiveView.JS

      # Routes generation with the ~p sigil
      unquote(verified_routes())
    end
  end

  def verified_routes do
    quote do
      use Phoenix.VerifiedRoutes,
        endpoint: DocumentationWeb.Endpoint,
        router: DocumentationWeb.Router,
        statics: DocumentationWeb.static_paths()
    end
  end

  @doc """
  When used, dispatch to the appropriate controller/live_view/etc.
  """
  defmacro __using__(which) when is_atom(which) do
    apply(__MODULE__, which, [])
  end
end
