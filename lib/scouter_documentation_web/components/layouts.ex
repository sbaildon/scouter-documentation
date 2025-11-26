defmodule DocumentationWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use DocumentationWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your documentation layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.docs flash={@flash}>
        <h1>Content</h1>
      </Layouts.docs>

  """

  attr :flash, :map, required: false, default: %{}, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :navigation, required: true
  slot :inner_block, required: true

  def docs(assigns) do
    ~H"""
    <div class="flex flex-row flex-wrap gap-x-[1ch] [--header:2lh]">
      <header class="px-[2ch] h-(--header) flex flex-row items-center sticky top-0 w-screen ">
        <nav>
          <ol class="flex flex-row gap-x-[1ch]">
            <li>
              <h1>
                <a href="/">Scouter Analytics</a>
              </h1>
            </li>

            <li aria-hidden="true">
              <span>/</span>
            </li>

            <li>
              <span><.link patch={~p"/"}>Documentation</.link></span>
            </li>
          </ol>
        </nav>
      </header>

      <nav class="px-[2ch] sticky top-(--header) flex flex-col justify-between h-[calc(100vh-var(--header))]">
        <div class="leading-[1.25lh] flex flex-row gap-x-[2ch]">
          {render_slot(@navigation)}
        </div>
        <div class="size-max warning p-[0.5ch] mb-[1lh]">
          <div class="bg-amber-400 text-center px-[0.5ch]">
            <span class="uppercase tracking-wider inline-block max-w-min">
              {gettext("Under Development")}
            </span>
          </div>
        </div>
      </nav>

      {render_slot(@inner_block)}
    </div>
    """
  end

  slot :inner_block, required: true

  def article(assigns) do
    ~H"""
    <article>
      {render_slot(@inner_block)}
    </article>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  attr :href, :string, required: true
  attr :request_path, :string, required: true
  attr :label, :string, required: true
  attr :precise, :boolean, default: false, doc: "only set active-nav if the request_path and href is an exact match"

  slot :inner_block, required: false

  defp ni(assigns) do
    ~H"""
    <li>
      <.link patch={@href}>
        <span data-active-nav={active_nav?(@request_path, @href, precise: @precise)}>
          {@label}
        </span>
      </.link>
      {render_slot(@inner_block)}
    </li>
    """
  end

  attr :menu, :atom, required: true
  attr :path, :string, required: true
  slot :inner_block, required: false

  def navigation(%{menu: :root} = assigns) do
    ~H"""
    <nav>
      <ol>
        <.ni href={~p"/users-manual"} label={gettext("User's Manual")} request_path={@path} />
        <.ni href={~p"/operators-manual/systemd"} label={gettext("Operator's Manual")} request_path={@path}>
          <.navigation
            :if={Regex.match?(~r/\/operators-manual\/.+/, @path)}
            menu={:self_host}
            path={@path}
          />
        </.ni>
      </ol>
    </nav>
    """
  end

  def navigation(%{menu: :self_host} = assigns) do
    ~H"""
    <nav>
      <ol class="border-l-[0.5ch] border-neutral-300 [&>li:has([data-active-nav])]:bg-neutral-200/40 [&>li]:px-[1ch]">
        <.ni
          :if={active_nav?(@path, ~p"/operators-manual/systemd")}
          href={~p"/operators-manual/systemd"}
          label="Systemd"
          request_path={@path}
        />
      </ol>
    </nav>
    """
  end

  def navigation(%{menu: :systemd} = assigns) do
    ~H"""
    <nav>
      <ol>
        <.ni
          href={~p"/operators-manual/systemd"}
          request_path={@path}
          precise={true}
          label={gettext("Install")}
        />
        <.ni
          href={~p"/operators-manual/systemd/backups"}
          request_path={@path}
          label={gettext("Backups")}
        >
          <nav :if={active_nav?(@path, ~p"/operators-manual/systemd/backups")}>
            <ol class="border-l-[0.5ch] border-neutral-300 [&>li:has([data-active-nav])]:bg-neutral-200/40 [&>li]:px-[1ch]">
              <.ni
                href={~p"/operators-manual/systemd/backups/operations"}
                request_path={@path}
                label={gettext("Operations")}
              />
              <.ni
                href={~p"/operators-manual/systemd/backups/analytics"}
                request_path={@path}
                label={gettext("Analytics")}
              />
            </ol>
          </nav>
        </.ni>
        <.ni
          href={~p"/operators-manual/systemd/geolocation"}
          request_path={@path}
          label={gettext("Geolocation")}
        />
      </ol>
    </nav>
    """
  end

  # strip endpoint.url[:path] because ideally destination_path is provided
  # as a sigil_p for compile time route verification,
  # but sigil_p will prepend endpoint.url[:path]  if it's set, so we
  # have to take it away before comparing with Plug.Conn.request_path
  defp active_nav?(request_path, destination_path, opts \\ []) do
    destination_info =
      destination_path
      |> String.trim_leading(DocumentationWeb.Endpoint.config(:url)[:path])
      |> String.split("/", trim: true)

    request_path_info = String.split(request_path, "/", trim: true)

    if opts[:precise] do
      request_path_info == destination_info
    else
      List.starts_with?(request_path_info, destination_info)
    end
  end

  attr :headers, :list, required: true
  attr :stylesheets, :list, required: false

  def stylesheets(assigns) do
    {_, header} = List.keyfind(assigns.headers, stylesheet_header(), 0, {nil, ""})

    assigns = assign(assigns, :stylesheets, stylesheet_urls(header))

    ~H"""
    <link :for={stylesheet <- @stylesheets} rel="stylesheet" href={stylesheet} />
    """
  end

  defp stylesheet_header, do: "x-custom-stylesheets"

  defp stylesheet_urls(header) do
    header
    |> String.trim()
    |> String.trim(";")
    |> String.split(";", trim: true)
  end
end
