-- Pandoc-Lua-Filter: Seitenumbrueche aus dem Markdown.
-- Ein HTML-Kommentar <!-- neue-seite --> beginnt im PDF eine neue Seite.
-- Auf GitHub ist der Kommentar unsichtbar, das Markdown bleibt sauber lesbar.
function RawBlock(el)
  if el.format:match("html") and el.text:match("<!%-%-%s*neue%-seite%s*%-%->") then
    return pandoc.RawBlock("latex", "\\clearpage")
  end
end
