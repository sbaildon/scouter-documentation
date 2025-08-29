defmodule DocumentationWeb.DocsController do
  use DocumentationWeb, :controller

  def index(conn, _params) do
    render(conn, :index)
  end

  def self_hosting(conn, _params) do
    render(conn, :self_hosting)
  end

  def installation(conn, _params) do
    render(conn, :installation)
  end
end
