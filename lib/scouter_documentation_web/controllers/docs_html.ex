defmodule DocumentationWeb.DocsHTML do
  use DocumentationWeb, :html

  embed_templates "docs_html/*"

  defp snippet do
    ~s"""
    <script defer src="#{replace_this_snippet()}" type="text/javascript">
    </script>
    """
  end

  defp replace_this_snippet do
    %URI{host: host(), scheme: "https", path: "/telemetry.js"}
  end

  defp host(), do: System.fetch_env!("SCOUTER_HOST")
end
