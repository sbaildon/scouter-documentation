defmodule  DocumentationWeb.LoggerPlug do
  @moduledoc false
  import Plug.Conn

  require Logger

  def init(opts), do: Map.new(opts)

  def call(%{remote_ip: {:local, name}} = conn, _opts) do
    Logger.info(socket: name)
    conn
  end
end

