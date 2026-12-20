-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Mention.MentionInlineParser
-- Decompile time: 2.24 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)
local Mention = require(script.Parent.Mention)
local byte = string.byte
local u26 = CommonMark.Text.AsciiMatcher.builder():range(48, 57):build()
local u52 = (((CommonMark.Text.AsciiMatcher.builder():range(65, 90)):range(97, 122)):range(48, 57)):c(95):build()
local u53 = {}
u53.__index = u53

function u53.new() -- Line: 46; upvalues: u53 (val)
    return (setmetatable(
        {},
        u53
    ))
end

function u53.tryParse(a1, a2) -- Line: 51; upvalues: CommonMark (val), u26 (val), u52 (val), Mention (val)
    local v1 = a2:scanner()
    v1:next()

    if not v1:nextChar(64) then
        return CommonMark.Parser.Beta.ParsedInline.none()
    end

    local v2 = v1:position()

    if v1:match(u26) == 0 then
        return CommonMark.Parser.Beta.ParsedInline.none()
    end

    local v3 = v1:getSource(v2, (v1:position())):getContent()
    local v4 = nil

    if v1:nextChar(58) then
        local v5 = v1:position()

        if v1:match(u52) == 0 then
            return CommonMark.Parser.Beta.ParsedInline.none()
        end

        v4 = v1:getSource(v5, (v1:position())):getContent()
    end

    if not v1:nextChar(62) then
        return CommonMark.Parser.Beta.ParsedInline.none()
    end

    return CommonMark.Parser.Beta.ParsedInline.of(Mention(v3, v4), v1:position())
end

local u56 = {}
u56.__index = u56

function u56.new() -- Line: 82; upvalues: u56 (val)
    return (setmetatable(
        {},
        u56
    ))
end

function u56.getTriggerCharacters(a1) -- Line: 86
    return {[60] = true}
end

function u56.create(a1) -- Line: 90; upvalues: u53 (val)
    return u53.new()
end

u53.Factory = u56

return u53