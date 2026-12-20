-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.RendererParser
-- Decompile time: 1.06 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Adapter)

local Parent = require(script.Parent)
require(Markdown.Types)

local u15 = {}

function u15.parse(a1, a2) -- Line: 17; upvalues: Parent (val); types: a1: string
    return (Parent.toRendererAst(Parent.parse(a1, a2), a2))
end

function u15.safeParse(a1, a2) -- Line: 25; upvalues: u15 (val); types: a1: string
    if a2 == nil then
        return pcall(u15.parse, a1)
    end

    return pcall(u15.parse, a1, a2)
end

return u15