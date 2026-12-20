-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.FormattingTags.FormattingTagInlineParser
-- Decompile time: 1.65 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)
local FormattingTag = require(script.Parent.FormattingTag)
local byte = string.byte
local u15 = {[98] = true, [105] = true, [117] = true, [115] = true}
local u20 = {}
u20.__index = u20

function u20.new() -- Line: 41; upvalues: u20 (val)
    return (setmetatable(
        {},
        u20
    ))
end

function u20.tryParse(a1, a2) -- Line: 46; upvalues: u15 (val), CommonMark (val), FormattingTag (val)
    local v1 = a2:scanner()
    local v2 = v1:position()

    v1:next()
    v1:nextChar(47)

    if not u15[v1:peek()] then
        return CommonMark.Parser.Beta.ParsedInline.none()
    end

    v1:next()

    if not v1:nextChar(62) then
        return CommonMark.Parser.Beta.ParsedInline.none()
    end

    return CommonMark.Parser.Beta.ParsedInline.of(FormattingTag.text((v1:getSource(v2, (v1:position())):getContent())), v1:position())
end

local u23 = {}
u23.__index = u23

function u23.new() -- Line: 68; upvalues: u23 (val)
    return (setmetatable(
        {},
        u23
    ))
end

function u23.getTriggerCharacters(a1) -- Line: 72
    return {[60] = true}
end

function u23.create(a1) -- Line: 76; upvalues: u20 (val)
    return u20.new()
end

u20.Factory = u23

return u20