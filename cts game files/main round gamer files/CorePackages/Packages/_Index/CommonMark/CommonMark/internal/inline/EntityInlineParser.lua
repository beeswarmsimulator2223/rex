-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.inline.EntityInlineParser
-- Decompile time: 4.46 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AsciiMatcher = require(CommonMark.text.AsciiMatcher)

require(CommonMark.text.CharMatcher)

local Html5Entities = require(CommonMark.internal.util.Html5Entities)
require(CommonMark.parser.beta.InlineContentParser)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.beta.InlineParserState)

local Nodes = require(CommonMark.node.Nodes)
local ParsedInline = require(CommonMark.parser.beta.ParsedInline)

require(CommonMark.parser.beta.Position)
require(CommonMark.parser.beta.Scanner)

local byte = string.byte
local u53 = {}
u53.__index = u53
local u73 = ((AsciiMatcher.builder():range(48, 57)):range(65, 70)):range(97, 102):build()
local u83 = AsciiMatcher.builder():range(48, 57):build()
local u98 = (AsciiMatcher.builder():range(65, 90)):range(97, 122):build()
local u109 = u98:newBuilder():range(48, 57):build()

function u53.new() -- Line: 52; upvalues: u53 (val)
    return (setmetatable(
        {},
        u53
    ))
end

function u53.tryParse(a1, a2) -- Line: 56; upvalues: u73 (val), u83 (val), u98 (val), u109 (val), ParsedInline (val)
    local v1
    local v2 = a2:scanner()
    local v3 = v2:position()

    v2:next()

    local v4 = v2:peek()

    if v4 ~= 35 then
        if u98:matches(v4) then
            v2:match(u109)

            if v2:nextChar(59) then
                return a1:entity(v2, v3)
            end
        end

        return ParsedInline.none()
    end

    v2:next()

    if not v2:nextChar(120) and not v2:nextChar(88) then
        v1 = v2:match(u83)

        if v1 >= 1 and v1 <= 7 and v2:nextChar(59) then
            return a1:entity(v2, v3)
        end

        return ParsedInline.none()
    end

    v1 = v2:match(u73)

    if v1 >= 1 and v1 <= 6 and v2:nextChar(59) then
        return a1:entity(v2, v3)
    end

    return ParsedInline.none()
end

function u53.entity(a1, a2, a3) -- Line: 87; upvalues: ParsedInline (val), Nodes (val), Html5Entities (val)
    return ParsedInline.of(Nodes.Text(Html5Entities.entityToString((a2:getSource(a3, (a2:position())):getContent()))), a2:position())
end

local u113 = {}
u113.__index = u113

function u113.new() -- Line: 95; upvalues: u113 (val)
    return (setmetatable(
        {},
        u113
    ))
end

function u113.getTriggerCharacters(a1) -- Line: 99
    return {[38] = true}
end

function u113.create(a1) -- Line: 103; upvalues: u53 (val)
    return u53.new()
end

u53.Factory = u113

return u53