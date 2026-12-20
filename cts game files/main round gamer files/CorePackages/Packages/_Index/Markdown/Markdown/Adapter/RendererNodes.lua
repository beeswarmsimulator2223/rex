-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.RendererNodes
-- Decompile time: 2.24 ms

local Markdown = script:FindFirstAncestor("Markdown")
local DefaultParserOptions = require(Markdown.Parsers.DefaultParserOptions)
local NodeType = require(Markdown.Enums.NodeType)

require(Markdown.Types)

local nodeConfiguration = DefaultParserOptions.nodeConfiguration
local u23 = table.freeze({[NodeType.InlineSpan] = true, [NodeType.InlineLeaf] = true})
local u30 = table.freeze({[NodeType.Root] = true, [NodeType.Block] = true})
local u31 = {}

function u31.create(a1) -- Line: 28; upvalues: nodeConfiguration (val); types: a1: string
    local v1 = nodeConfiguration[a1]

    if v1 == nil then
        error((("%* isn't a renderer node"):format(a1)))
    end

    return {offset = 0, name = a1, type = v1.type, children = {}}
end

function u31.offsetAt(a1, a2, a3) -- Line: 41; upvalues: u23 (val), NodeType (val); types: a3: number
    if u23[a2.type] then
        return 0
    end

    if a1.type == NodeType.Root and a3 == 1 then
        return 0
    end

    return 1
end

function u31.append(a1, a2, a3) -- Line: 45; upvalues: u31 (val); types: a2: string, a3: table?
    local v1 = u31.create(a2)
    v1.attributes = a3
    local children = a1.children
    local v2 = #children + 1
    children[v2] = v1
    v1.index = v2
    v1.offset = u31.offsetAt(a1, v1, v2)

    return v1
end

function u31.appendText(a1, a2) -- Line: 56; upvalues: u31 (val); types: a2: string
    local v1 = u31.append(a1, "TEXT")
    v1.text = a2

    return v1
end

function u31.isInline(a1) -- Line: 62; upvalues: u23 (val)
    return u23[a1.type] == true
end

function u31.holdsBlocks(a1) -- Line: 67; upvalues: u30 (val)
    return u30[a1.type] == true
end

return u31