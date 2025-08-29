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
    URI.parse("https://scouter.example/telemetry.js")
  end
end
