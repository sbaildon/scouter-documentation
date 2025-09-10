defmodule  DocumentationWeb.LoggerPlug do
  @moduledoc false
  require Logger

  def init(opts), do: Map.new(opts)

  def call(%{remote_ip: {:local, name}} = conn, _opts) do
    Logger.info(socket: name)
    conn
  end
end

