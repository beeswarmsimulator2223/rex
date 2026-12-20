-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Utils.Highlighter
-- Decompile time: 1.56 ms

local Parent = (script:FindFirstAncestor("Utils")).Parent
require(Parent.Types)

local Utility = require(script.Utility)
local Theme = require(script.Theme)
local defaultTokenColors = require(script.Theme.defaultTokenColors)
local u22 = {}
u22.defaultLexer = require(script.Lexer)

function u22.highlight(a1, a2)
    -- Line: 14
    -- upvalues: Theme (val), defaultTokenColors (val), Utility (val), u22 (val)
    -- types: a1: string
    if not a2 then
        Theme.setColors(defaultTokenColors)
    else
        Theme.setColors(a2)
    end

    local v1 = Utility.convertTabsToSpaces(Utility.removeControlChars(a1))
    local defaultLexer = u22.defaultLexer
    local iden = Theme.getColor("iden")
    local v2 = ""

    for i, j in defaultLexer.scan(v1) do
        v2 = v2
            .. Theme.getColoredRichText(Theme.getColor(i) or iden, Utility.sanitizeRichText(j))
    end

    return v2
end

function u22.getTokenColor(a1) -- Line: 35; upvalues: Theme (val)
    return Theme.getColor(a1)
end

return u22