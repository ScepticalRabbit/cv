-- Centres the title and the two contact paragraphs that immediately follow it.
-- The document remains ordinary Markdown; no CV-specific markup is required.
function Pandoc(doc)
  local blocks = {}
  local found_title = false
  local in_publications = false
  local i = 1

  while i <= #doc.blocks do
    local block = doc.blocks[i]
    if block.t == "Header" and block.level == 2 then
      local heading = pandoc.utils.stringify(block)
      in_publications = heading == "Journal Articles & Preprints (26)"
    elseif in_publications and block.t == "Para" then
      for inline_index, inline in ipairs(block.content) do
        if inline.t == "LineBreak" then
          block.content[inline_index] = pandoc.Space()
        elseif inline.t == "Strong" then
          local text = pandoc.utils.stringify(inline)
          if not text:match('^%d+%.?$') then
            block.content[inline_index] = pandoc.Emph(inline.content)
          end
        end
      end
    end

    table.insert(blocks, block)

    if not found_title and block.t == "Header" and block.level == 1 then
      found_title = true
      table.insert(blocks, pandoc.RawBlock("latex", "\\begin{center}\\small"))
      for offset = 1, 2 do
        if doc.blocks[i + offset] and doc.blocks[i + offset].t == "Para" then
          table.insert(blocks, doc.blocks[i + offset])
        end
      end
      table.insert(blocks, pandoc.RawBlock("latex", "\\end{center}"))
      i = i + 2
    end

    i = i + 1
  end

  doc.blocks = blocks
  return doc
end
