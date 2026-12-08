-- Docs only: show the block that made each sandbox right under the box, as
-- a copyable code block. It runs before the git-sandbox filter, which then
-- turns the original block into the box and leaves the copy alone.
--
-- A block with `source="false"` in its attributes is left without one:
--   ```{.git-sandbox source="false"}

function CodeBlock(el)
  if not el.classes:includes('git-sandbox') then return nil end
  -- Slides have no room for it; the deck's page shows its source instead.
  if quarto.doc.isFormat('revealjs') then return nil end
  if el.attributes['source'] == 'false' then
    el.attributes['source'] = nil
    return el
  end
  local fence = '```'
  while el.text:find(fence, 1, true) do fence = fence .. '`' end
  local source = pandoc.CodeBlock(
    fence .. 'git-sandbox\n' .. el.text .. '\n' .. fence,
    pandoc.Attr('', { 'markdown' }, { filename = 'The block that made this box' }))
  return pandoc.Div({ el, source }, pandoc.Attr('', { 'gs-example' }))
end
