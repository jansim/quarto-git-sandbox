-- Docs only: show the block that made each sandbox right under it.
-- Runs before the git-sandbox filter. Skipped on slides.
function CodeBlock(el)
  if not el.classes:includes('git-sandbox') or quarto.doc.isFormat('revealjs') then
    return nil
  end
  local source = pandoc.CodeBlock('```git-sandbox\n' .. el.text .. '\n```', { class = 'markdown' })
  return pandoc.Div({ el, source }, { class = 'gs-example' })
end
