-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.ThematicBreakParser
-- Decompile time: 5.24 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.parser.block.BlockParserFactory)

local BlockStart = require(CommonMark.parser.block.BlockStart)
require(CommonMark.parser.block.MatchedBlockParser)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local byte = string.byte
local sub = string.sub
local v1 = {__index = AbstractBlockParser}
local u44 = setmetatable(
    {},
    v1
)
u44.__index = u44

function u44.new(a1) -- Line: 38; upvalues: Nodes (val), u44 (val); types: a1: string
    local v1 = Nodes.ThematicBreak()
    v1.literal = a1

    return (setmetatable(
        {_block = v1},
        u44
    ))
end

function u44.getBlock(a1) -- Line: 44
    return a1._block
end

function u44.tryContinue(a1, a2) -- Line: 48; upvalues: BlockContinue (val)
    return BlockContinue.none()
end

local function isThematicBreak(a1, a2) -- Line: 56; upvalues: byte (val); types: a1: string, a2: number
    local v1
    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = #a1 - 1

    for i = a2, v5 do
        v1 = byte(a1, i + 1)

        if v1 == 45 then
            v2 = v2 + 1
        elseif v1 == 95 then
            v3 = v3 + 1
        elseif v1 == 42 then
            v4 = v4 + 1
        elseif v1 ~= 32 and v1 ~= 9 then
            return false
        end
    end

    if not (v2 >= 3) then
        if not (v3 >= 3) or v2 ~= 0 then
            v5 = false

            if v4 >= 3 then
                v5 = false

                if v2 == 0 then
                    v5 = v3 == 0
                end
            end
        else
            v5 = true

            if v4 ~= 0 then
                v5 = false

                if v4 >= 3 then
                    v5 = false

                    if v2 == 0 then
                        v5 = v3 == 0
                    end
                end
            end
        end
    elseif v3 == 0 then
        v5 = true

        if v4 ~= 0 then
            if not (v3 >= 3) or v2 ~= 0 then
                v5 = false

                if v4 >= 3 then
                    v5 = false

                    if v2 == 0 then
                        v5 = v3 == 0
                    end
                end
            else
                v5 = true

                if v4 ~= 0 then
                    v5 = false

                    if v4 >= 3 then
                        v5 = false

                        if v2 == 0 then
                            v5 = v3 == 0
                        end
                    end
                end
            end
        end
    elseif not (v3 >= 3) or v2 ~= 0 then
        v5 = false

        if v4 >= 3 then
            v5 = false

            if v2 == 0 then
                v5 = v3 == 0
            end
        end
    else
        v5 = true

        if v4 ~= 0 then
            v5 = false

            if v4 >= 3 then
                v5 = false

                if v2 == 0 then
                    v5 = v3 == 0
                end
            end
        end
    end

    return v5
end

local u49 = {}
u49.__index = u49

function u49.new() -- Line: 87; upvalues: u49 (val)
    return (setmetatable(
        {},
        u49
    ))
end

function u49.tryStart(a1, a2, a3) -- Line: 91; upvalues: BlockStart (val), isThematicBreak (val), sub (val), u44 (val)
    if (a2:getIndent()) >= 4 then
        return BlockStart.none()
    end

    local v1 = a2:getNextNonSpaceIndex()
    local v2 = a2:getLine():getContent()

    if isThematicBreak(v2, v1) then
        return (BlockStart.of((u44.new((sub(v2, a2:getIndex() + 1, #v2)))))):atIndex(#v2)
    end

    return BlockStart.none()
end

u44.Factory = u49

return u44