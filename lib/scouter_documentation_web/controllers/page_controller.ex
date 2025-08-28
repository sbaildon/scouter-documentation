defmodule DocumentationWeb.PageController do
  use DocumentationWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
