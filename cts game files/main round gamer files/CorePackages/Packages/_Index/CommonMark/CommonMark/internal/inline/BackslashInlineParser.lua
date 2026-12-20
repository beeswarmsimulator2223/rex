-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.inline.BackslashInlineParser
-- Decompile time: 3.42 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Escaping = require(CommonMark.internal.util.Escaping)

require(CommonMark.parser.beta.InlineContentParser)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.beta.InlineParserState)

local Nodes = require(CommonMark.node.Nodes)
local ParsedInline = require(CommonMark.parser.beta.ParsedInline)
local byte = string.byte
local char = string.char
local find = string.find
local u37 = {}
u37.__index = u37
local u41 = "^" .. Escaping.ESCAPABLE .. "$"

function u37.new(a1) -- Line: 36; upvalues: u37 (val); types: a1: boolean?
    return (setmetatable(
        {_hardLineBreakEnabled = a1 ~= false},
        u37
    ))
end

function u37.tryParse(a1, a2)
    -- Line: 42
    -- upvalues: ParsedInline (val), Nodes (val), find (val), char (val), u41 (val)
    local v1 = a2:scanner()
    v1:next()

    local v2 = v1:peek()

    if v2 == 10 and a1._hardLineBreakEnabled then
        v1:next()
        return ParsedInline.of(Nodes.HardLineBreak(), v1:position())
    end

    if find(char(v2), u41) == nil then
        return ParsedInline.of(Nodes.Text("\\"), v1:position())
    end

    v1:next()

    return ParsedInline.of(Nodes.Text((char(v2))), v1:position())
end

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 71; upvalues: u44 (val); types: a1: boolean?
    return (setmetatable(
        {_hardLineBreakEnabled = a1},
        u44
    ))
end

function u44.getTriggerCharacters(a1) -- Line: 75
    return {[92] = true}
end

function u44.create(a1) -- Line: 79; upvalues: u37 (val)
    return u37.new(a1._hardLineBreakEnabled)
end

u37.Factory = u44

return u37