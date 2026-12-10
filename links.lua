-- Pandoc Lua filter: turns links to other notes into links to the built pages.
-- "../part-2/equals.md" becomes "../part-2/equals.html", and "equals.md#x" becomes "equals.html#x".
-- Links with a scheme (https:, mailto:) are left alone.
function Link(link)
  if link.target:match("^%a[%w+.-]*:") then
    return nil
  end
  local path, anchor = link.target:match("^(.*)%.md(#?.*)$")
  if path then
    link.target = path .. ".html" .. anchor
    return link
  end
end
