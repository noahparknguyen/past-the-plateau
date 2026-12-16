-- Pandoc Lua filter: writes the footnotes itself instead of leaving them to pandoc,
-- so screen readers announce them clearly.
--
-- Pandoc's footnote links contain just the number, right after the punctuation:
-- "voltage.1" reads aloud as "voltage point one". Here each link gets a name to read
-- instead ("Source 1"), and each link back to the text gets one too ("Back to source 1
-- in the text") in place of the bare ↩︎ symbol. On screen they look the same as before.
-- aria-label on links: https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-label
-- The roles (doc-noteref, doc-backlink, doc-endnotes): https://www.w3.org/TR/dpub-aria-1.1/

local notes = {}

-- Each footnote in the text becomes a numbered link to its source at the end of the page.
local function Note(note)
  table.insert(notes, note.content)
  local n = #notes
  return pandoc.RawInline("html", string.format(
    '<a href="#fn%d" id="fnref%d" class="footnote-ref" role="doc-noteref" aria-label="Source %d"><sup>%d</sup></a>',
    n, n, n, n))
end

-- The sources go in a numbered list at the end of the page, each with a link back to the text.
local function Pandoc(doc)
  if #notes == 0 then
    return nil
  end

  -- The closing "Sources" heading moves into the section, which takes its name from it,
  -- so screen readers announce the section as "Sources".
  local blocks = {}
  local heading = doc.blocks[#doc.blocks]
  if heading and heading.t == "Header" and heading.identifier ~= "" then
    doc.blocks:remove()
    table.insert(blocks, pandoc.RawBlock("html", string.format(
      '<section id="footnotes" class="footnotes" role="doc-endnotes" aria-labelledby="%s">',
      heading.identifier)))
    table.insert(blocks, heading)
  else
    table.insert(blocks, pandoc.RawBlock("html", '<section id="footnotes" class="footnotes" role="doc-endnotes">'))
  end
  table.insert(blocks, pandoc.RawBlock("html", "<ol>"))
  for n, content in ipairs(notes) do
    local back = pandoc.RawInline("html", string.format(
      ' <a href="#fnref%d" class="footnote-back" role="doc-backlink" aria-label="Back to source %d in the text">↩︎</a>',
      n, n))
    -- The link back sits at the end of the source's last paragraph.
    local last = content[#content]
    if last and (last.t == "Para" or last.t == "Plain") then
      last.content:insert(back)
    else
      content:insert(pandoc.Plain({ back }))
    end

    table.insert(blocks, pandoc.RawBlock("html", string.format('<li id="fn%d">', n)))
    for _, block in ipairs(content) do
      table.insert(blocks, block)
    end
    table.insert(blocks, pandoc.RawBlock("html", "</li>"))
  end
  table.insert(blocks, pandoc.RawBlock("html", "</ol>\n</section>"))

  doc.blocks:extend(blocks)
  return doc
end

-- Two passes: every footnote has to be numbered before the list at the end is written.
return {
  { Note = Note },
  { Pandoc = Pandoc },
}
