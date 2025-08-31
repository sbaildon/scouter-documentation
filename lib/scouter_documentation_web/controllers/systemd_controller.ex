defmodule DocumentationWeb.SystemdController do
  use DocumentationWeb, :controller

  def index(conn, _params) do
    render(conn, :index)
  end

  def backups(conn, _params) do
    render(conn, :backups)
  end

  def backups_operations(conn, _params) do
    render(conn, :backups_operations)
  end

  def backups_analytics(conn, _params) do
    render(conn, :backups_analytics)
  end

  def geolocation(conn, _params) do
    render(conn, :geolocation)
  end
end
