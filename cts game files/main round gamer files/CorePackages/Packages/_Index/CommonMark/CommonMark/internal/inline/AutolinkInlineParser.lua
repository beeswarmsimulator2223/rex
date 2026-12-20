-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.inline.AutolinkInlineParser
-- Decompile time: 6.71 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AsciiMatcher = require(CommonMark.text.AsciiMatcher)

require(CommonMark.text.CharMatcher)
require(CommonMark.parser.beta.InlineContentParser)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.beta.InlineParserState)

local Nodes = require(CommonMark.node.Nodes)
local ParsedInline = require(CommonMark.parser.beta.ParsedInline)
local byte = string.byte
local find = string.find
local sub = string.sub
local u40 = {}
u40.__index = u40
local u53 = (AsciiMatcher.builder():c(60)):c(62):build()

local function isDomainLabel(a1) -- Line: 43; upvalues: find (val); types: a1: string
    if #a1 > 63 then
        return false
    end

    local v1 = true

    if find(a1, "^[A-Za-z0-9]$") == nil then
        v1 = find(a1, "^[A-Za-z0-9][A-Za-z0-9%-]*[A-Za-z0-9]$") ~= nil
    end

    return v1
end

local function isEmail(a1) -- Line: 51; upvalues: find (val), sub (val); types: a1: string
    local v1, v2, v3, v4
    _, v1 = find(a1, "^[A-Za-z0-9.!#$%%&'*+/=?^_`{|}~%-]+@")

    if v1 == nil then
        return false
    end

    local v5 = v1 + 1
    local v6 = a1

    while true do
        v2 = find(v6, ".", v5, true)
        v4 = sub(v6, v5, if v2 == nil then #v6 else v2 - 1)

        if not (#v4 > 63) then
            v3 = true

            if find(v4, "^[A-Za-z0-9]$") == nil then
                v3 = find(v4, "^[A-Za-z0-9][A-Za-z0-9%-]*[A-Za-z0-9]$") ~= nil
            end
        else
            v3 = false
        end

        if not v3 then
            return false
        end

        if v2 == nil then
            return true
        end

        v5 = v2 + 1
    end
end

function u40.new() -- Line: 70; upvalues: u40 (val)
    return (setmetatable(
        {},
        u40
    ))
end

function u40.tryParse(a1, a2)
    -- Line: 74
    -- upvalues: u53 (val), ParsedInline (val), find (val), isEmail (val), Nodes (val)
    local v1 = a2:scanner()
    v1:next()

    local v2 = v1:position()
    local v3 = v1:findMatcher(u53)

    if v3 > 0 then
        local v4, v5

        if v1:peek() ~= 62 then
            return ParsedInline.none()
        end

        v3 = v1:getSource(v2, (v1:position()))
        local v6 = v3:getContent()

        v1:next()

        local v7 = nil
        _, v5 = find(v6, "^[A-Za-z][A-Za-z0-9.+%-]*:")

        if v5 ~= nil then
            local v8 = v5 - 1
            v4 = if v8 < 2 then
                false
            else
                if not (v8 > 32) then find(v6, "[%z\001- <>]", v5 + 1) == nil else false
        else
            v4 = false
        end

        if v4 then
            v7 = v6
        elseif isEmail(v6) then
            v7 = "mailto:" .. v6
        end

        if v7 ~= nil then
            v4 = Nodes.Link(v7, nil)
            local v9 = Nodes.Text(v6)

            v9:setSourceSpans((v3:getSourceSpans()))
            v4:appendChild(v9)

            return ParsedInline.of(v4, v1:position())
        end
    end

    return ParsedInline.none()
end

local u59 = {}
u59.__index = u59

function u59.new() -- Line: 108; upvalues: u59 (val)
    return (setmetatable(
        {},
        u59
    ))
end

function u59.getTriggerCharacters(a1) -- Line: 112
    return {[60] = true}
end

function u59.create(a1) -- Line: 116; upvalues: u40 (val)
    return u40.new()
end

u40.Factory = u59

function u40._isUri(a1) -- Line: 30; upvalues: find (val); types: a1: string
    local v1
    _, v1 = find(a1, "^[A-Za-z][A-Za-z0-9.+%-]*:")

    if v1 == nil then
        return false
    end

    local v2 = v1 - 1

    if not (v2 < 2) and not (v2 > 32) then
        return find(a1, "[%z\001- <>]", v1 + 1) == nil
    end

    return false
end

u40._isEmail = isEmail

return u40