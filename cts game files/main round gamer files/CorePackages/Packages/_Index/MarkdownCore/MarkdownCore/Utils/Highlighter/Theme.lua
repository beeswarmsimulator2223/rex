-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Utils.Highlighter.Theme
-- Decompile time: 1.36 ms

local Parent = (script:FindFirstAncestor("Utils")).Parent
local defaultTokenColors = require(script.defaultTokenColors)

require(Parent.Types)

local u13 = {tokenColors = {}, defaultColors = defaultTokenColors}

function u13.setColors(a1) -- Line: 11; upvalues: u13 (val)
    assert(type(a1) == "table", "Theme.updateColors expects a table")

    for i, j in a1 do
        u13.tokenColors[i] = j
    end
end

function u13.getColoredRichText(a1, a2) -- Line: 19; types: a1: userdata, a2: string
    return "<font color=\"#" .. (a1:ToHex()) .. "\">" .. a2 .. "</font>"
end

function u13.getColor(a1) -- Line: 23; upvalues: u13 (val)
    return u13.tokenColors[a1]
end

u13.setColors(defaultTokenColors)

return u13