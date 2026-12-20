-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.ListItemParser
-- Decompile time: 2.64 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.node.Node)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local v1 = {__index = AbstractBlockParser}
local u31 = setmetatable(
    {},
    v1
)
u31.__index = u31

function u31.new(a1, a2) -- Line: 31; upvalues: Nodes (val), u31 (val); types: a1: number, a2: number
    local v1 = Nodes.ListItem()
    v1.markerIndent = a1
    v1.contentIndent = a2

    return (setmetatable(
        {_hadBlankLine = false, _block = v1, _contentIndent = a2},
        u31
    ))
end

function u31.isContainer(a1) -- Line: 42
    return true
end

function u31.canContain(a1, a2) -- Line: 46
    if a1._hadBlankLine then
        local v1 = a1._block:getParent()

        if v1 ~= nil then
            if v1.kind == "BulletList" or v1.kind == "OrderedList" then
                v1.tight = false
            end
        end
    end

    return true
end

function u31:getBlock() -- Line: 61
    return self._block
end

function u31.tryContinue(a1, a2) -- Line: 65; upvalues: BlockContinue (val)
    if not a2:isBlank() then
        if a1._contentIndent <= (a2:getIndent()) then
            return BlockContinue.atColumn((a2:getColumn()) + a1._contentIndent)
        end

        return BlockContinue.none()
    end

    if a1._block:getFirstChild() == nil then
        return BlockContinue.none()
    end

    local v1 = a2:getActiveBlockParser():getBlock()
    local v2 = true

    if v1.kind ~= "Paragraph" then
        v2 = v1.kind == "ListItem"
    end

    a1._hadBlankLine = v2

    return BlockContinue.atIndex(a2:getNextNonSpaceIndex())
end

return u31