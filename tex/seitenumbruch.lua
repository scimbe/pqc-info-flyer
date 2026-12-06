-- Pandoc-Lua-Filter: Die Quellen beginnen immer auf Seite 2.
-- Vor der Ueberschrift "Wesentliche Quellen" wird ein Seitenumbruch eingefuegt.
-- So bleibt das Markdown auf GitHub sauber lesbar (keine Sondersyntax noetig).
function Header(el)
  if el.identifier == "wesentliche-quellen" then
    return { pandoc.RawBlock("latex", "\\clearpage"), el }
  end
end
