-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.inline.BackticksInlineParser
-- Decompile time: 4.99 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Characters = require(CommonMark.text.Characters)

require(CommonMark.parser.beta.InlineContentParser)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.beta.InlineParserState)

local Nodes = require(CommonMark.node.Nodes)
local ParsedInline = require(CommonMark.parser.beta.ParsedInline)

require(CommonMark.parser.beta.Position)

local byte = string.byte
local gsub = string.gsub
local sub = string.sub
local u41 = {}
u41.__index = u41

function u41.new() -- Line: 36; upvalues: u41 (val)
    return (setmetatable(
        {_scannedToEnd = false, _backtickPositions = {}},
        u41
    ))
end

function u41.tryParse(a1, a2)
    -- Line: 41
    -- upvalues: Nodes (val), ParsedInline (val), gsub (val), byte (val), Characters (val), sub (val)
    local v1, v2, v3, v4
    local v5 = a2:scanner()
    local v6 = v5:position()
    local v7 = v5:matchMultiple(96)
    local v8 = v5:position()

    if not a1._scannedToEnd then
        while true do
            if not (0 < (v5:findChar(96))) then
                break
            end

            v1 = v5:position()
            v2 = v5:matchMultiple(96)
            a1._backtickPositions[v2] = v1

            if v2 == v7 then
                v3 = Nodes.Code()
                v4 = gsub(v5:getSource(v8, v1):getContent(), "\n", " ")

                if #v4 >= 3
                    and byte(v4, 1) == 32
                    and byte(v4, #v4) == 32
                    and Characters.hasNonSpace(v4) then
                    v4 = sub(v4, 2, #v4 - 1)
                end

                v3.literal = v4

                return ParsedInline.of(v3, v5:position())
            end
        end

        a1._scannedToEnd = true

        return ParsedInline.of(Nodes.Text(v5:getSource(v6, v8):getContent()), v8)
    end

    v1 = a1._backtickPositions[v7]

    if v1 ~= nil then
        v2 = v1:compareTo(v6)

        if not (v2 <= 0) then
            while true do
                if not (0 < (v5:findChar(96))) then
                    break
                end

                v1 = v5:position()
                v2 = v5:matchMultiple(96)
                a1._backtickPositions[v2] = v1

                if v2 == v7 then
                    v3 = Nodes.Code()
                    v4 = gsub(v5:getSource(v8, v1):getContent(), "\n", " ")

                    if #v4 >= 3
                        and byte(v4, 1) == 32
                        and byte(v4, #v4) == 32
                        and Characters.hasNonSpace(v4) then
                        v4 = sub(v4, 2, #v4 - 1)
                    end

                    v3.literal = v4

                    return ParsedInline.of(v3, v5:position())
                end
            end

            a1._scannedToEnd = true

            return ParsedInline.of(Nodes.Text(v5:getSource(v6, v8):getContent()), v8)
        end
    end

    return ParsedInline.of(Nodes.Text(v5:getSource(v6, v8):getContent()), v8)
end

local u44 = {}
u44.__index = u44

function u44.new() -- Line: 100; upvalues: u44 (val)
    return (setmetatable(
        {},
        u44
    ))
end

function u44.getTriggerCharacters(a1) -- Line: 104
    return {[96] = true}
end

function u44.create(a1) -- Line: 108; upvalues: u41 (val)
    return u41.new()
end

u41.Factory = u44

return u41