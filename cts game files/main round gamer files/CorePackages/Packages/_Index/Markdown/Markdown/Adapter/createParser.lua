-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.createParser
-- Decompile time: 2.68 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent_2 = Markdown.Parent
local Parent = require(script.Parent)
local CommonMark = require(Parent_2.CommonMark)

require(Markdown.Types)

return function(a1) -- Line: 35; upvalues: Parent (val), CommonMark (val); types: a1: table?
    local prepareSource
    local extensions = if a1 == nil then
        {}
    else
        if a1.extensions == nil then {} else a1.extensions
    local u10 = if a1 == nil then
        {}
    else
        if a1.parserOptions == nil then {} else table.clone(a1.parserOptions)
    local v1 = extensions

    if u10.extensions ~= nil then
        v1 = table.clone(u10.extensions)
        table.move(extensions, 1, #extensions, #v1 + 1, v1)
        table.freeze(v1)
    end

    u10.extensions = v1
    table.freeze(u10)

    local u40 = Parent.build(v1)
    local u43 = table.create(#v1)

    for i, j in v1 do
        prepareSource = j.prepareSource

        if prepareSource ~= nil then
            table.insert(u43, prepareSource)
        end
    end

    local u54 = {parseOptions = u10}

    function u54.parseDocument(a1, a2)
        -- Line: 63
        -- upvalues: u43 (val), u10 (val), CommonMark (upval)
        -- types: a1: string
        local v1 = a2 or {}
        local v2 = a1

        for i, j in u43 do
            v2 = j(v2, v1, u10)
        end

        return CommonMark.parse(v2, u10)
    end

    function u54.toRendererAst(a1, a2) -- Line: 71; upvalues: u40 (val)
        return u40.toRendererAst(a1, a2)
    end

    function u54.parse(a1, a2) -- Line: 75; upvalues: u54 (val); types: a1: string
        return (u54.toRendererAst(u54.parseDocument(a1, a2), a2))
    end

    function u54.safeParse(a1, a2) -- Line: 80; upvalues: u54 (val); types: a1: string
        if a2 == nil then
            return pcall(u54.parse, a1)
        end

        return pcall(u54.parse, a1, a2)
    end

    return u54
end