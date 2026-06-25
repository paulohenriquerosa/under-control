local cover_src = nil

return {
  {
    -- 1. Check direct markdown images with {.cover} or cover=true
    Image = function(el)
      if el.classes:includes('cover') or el.attributes['cover'] == 'true' then
        cover_src = el.src
      end
    end,
    -- 2. Check Divs (for Jupyter/Manim cells with #| classes: cover)
    Div = function(el)
      if el.classes:includes('cover') or el.attributes['cover'] == 'true' then
        pandoc.walk_block(el, {
          RawBlock = function(raw)
            if raw.format == 'html' then
              local src = raw.text:match('src="([^"]+)"')
              if src then cover_src = src end
            end
          end,
          RawInline = function(raw)
            if raw.format == 'html' then
              local src = raw.text:match('src="([^"]+)"')
              if src then cover_src = src end
            end
          end,
          Image = function(img)
            cover_src = img.src
          end
        })
      end
    end
  },
  {
    -- 3. In a second pass, inject the found source into the document metadata
    Meta = function(meta)
      if cover_src then
        meta.image = cover_src
      end
      return meta
    end
  }
}
