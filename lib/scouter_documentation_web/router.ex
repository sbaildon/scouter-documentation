defmodule DocumentationWeb.Router do
  use DocumentationWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {DocumentationWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug DocumentationWeb.LoggerPlug
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", DocumentationWeb do
    pipe_through :browser

    get "/", DocsController, :index

    get "/users-manual", DocsController, :installation

    scope "/operators-manual" do
      get "/", DocsController, :self_hosting

      scope "/systemd" do
        get "/", SystemdController, :index

        scope "/backups" do
          get "/", SystemdController, :backups
          get "/analytics", SystemdController, :backups_analytics
          get "/operations", SystemdController, :backups_operations
        end

        get "/geolocation", SystemdController, :geolocation
      end
    end
  end

  # Other scopes may use custom stacks.
  # scope "/api", DocumentationWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:scouter_documentation, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: DocumentationWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
