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
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header class="navbar px-4 sm:px-6 lg:px-8">
      <div class="flex-1">
        <a href="/" class="flex-1 flex w-fit items-center gap-2">
          <img src={~p"/images/logo.svg"} width="36" />
          <span class="text-sm font-semibold">v{Application.spec(:phoenix, :vsn)}</span>
        </a>
      </div>
      <div class="flex-none">
        <ul class="flex flex-column px-1 space-x-4 items-center">
          <li>
            <a href="https://phoenixframework.org/" class="btn btn-ghost">Website</a>
          </li>
          <li>
            <a href="https://github.com/phoenixframework/phoenix" class="btn btn-ghost">GitHub</a>
          </li>
          <li>
            <.theme_toggle />
          </li>
          <li>
            <a href="https://hexdocs.pm/phoenix/overview.html" class="btn btn-primary">
              Get Started <span aria-hidden="true">&rarr;</span>
            </a>
          </li>
        </ul>
      </div>
    </header>

    <main class="px-4 py-20 sm:px-6 lg:px-8">
      <div class="mx-auto max-w-2xl space-y-4">
        {render_slot(@inner_block)}
      </div>
    </main>

    <.flash_group flash={@flash} />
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

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="card relative flex flex-row items-center border-2 border-base-300 bg-base-300 rounded-full">
      <div class="absolute w-1/3 h-full rounded-full border-1 border-base-200 bg-base-100 brightness-200 left-0 [[data-theme=light]_&]:left-1/3 [[data-theme=dark]_&]:left-2/3 transition-[left]" />

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
      >
        <.icon name="hero-computer-desktop-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
      >
        <.icon name="hero-sun-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
      >
        <.icon name="hero-moon-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
    </div>
    """
  end

  slot :navigation, required: true
  slot :inner_block, required: true

  def docs(assigns) do
    ~H"""
    <div class="contents">
      <.top />

      <nav class="pt-[1lh] flex flex-col">
        <div class="grow flex flex-row">
          {render_slot(@navigation)}
        </div>
        <div class="size-max striped p-[0.5ch] mx-[1ch] mb-[1lh]">
          <div class="bg-amber-400 text-center px-[1ch]">
            <span class="uppercase tracking-wider">under<br />development</span>
          </div>
        </div>
      </nav>

      {render_slot(@inner_block)}
    </div>
    """
  end

  defp top(assigns) do
    ~H"""
    <header class="bg-white flex flex-row gap-x-4 py-[0.5lh] items-center pl-[2ch]">
      <div class="flex flex-row gap-x-[1ch]">
        <h1>
          <a href="https://scouter.example">Scouter Analytics</a>
        </h1>
        <span>/</span>
        <a href="/">Documentation</a>
      </div>
    </header>
    """
  end

  attr :menu, :atom, required: true
  attr :path, :string, required: true
  attr :sub, :boolean, default: false
  slot :inner_block, required: false

  def navigation(%{menu: :root} = assigns) do
    ~H"""
    <nav>
      <ol>
        <.navigation_item path={assigns[:path]} href={~p"/installation"}>
          <span>{gettext("Installation")}</span>
        </.navigation_item>
        <.navigation_item path={assigns[:path]} href={~p"/self-hosting/systemd"}>
          <span>{gettext("Self Host")}</span>
        </.navigation_item>
      </ol>
    </nav>
    """
  end

  def navigation(%{menu: :self_host} = assigns) do
    ~H"""
    <nav>
      <ol>
        <.navigation_item path={assigns[:path]} href={~p"/self-hosting/systemd"}>
          <span>{gettext("Systemd")}</span>
          <:navigation>{render_slot(@inner_block)}</:navigation>
        </.navigation_item>
      </ol>
    </nav>
    """
  end

  def navigation(%{menu: :systemd} = assigns) do
    assigns = assign(assigns, :sub, true)

    ~H"""
    <nav>
      <ol class={@sub && "border-l-[0.5ch] border-neutral-100"}>
        <.navigation_item path={assigns[:path]} href={~p"/self-hosting/systemd/backups"}>
          <span>Backups</span>
        </.navigation_item>
        <.navigation_item path={assigns[:path]} href={~p"/self-hosting/systemd/geolocation"}>
          <span>Geolocation</span>
        </.navigation_item>
      </ol>
    </nav>
    """
  end

  attr :path, :string, required: true
  attr :href, :string, required: true
  slot :navigation, required: false
  slot :inner_block, required: true

  defp navigation_item(assigns) do
    ~H"""
    <li class="px-[2ch]" data-active-nav={active_nav?(@path, @href)}>
      <a href={@href}>
        {render_slot(@inner_block)}
      </a>
      {render_slot(@navigation)}
    </li>
    """
  end

  defp active_nav?(path, href) do
    href_info = String.split(href, "/", trim: true)
    path_info = String.split(path, "/", trim: true)

    List.starts_with?(path_info, href_info)
  end
end
