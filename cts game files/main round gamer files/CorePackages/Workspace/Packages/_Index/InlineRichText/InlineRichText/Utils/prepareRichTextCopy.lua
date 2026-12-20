-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Utils.prepareRichTextCopy
-- Decompile time: 2.62 ms

local Parent = (script:FindFirstAncestor("InlineRichText")).Parent
local FFlagInlineRichTextSkipPlaintextEscape = require(Parent.SharedFlags).FFlagInlineRichTextSkipPlaintextEscape
local u12 = utf8.char(8220)
local u15 = utf8.char(8221)
local u18 = utf8.char(8217)

local function decodeQuoteEntities(a1) -- Line: 24; types: a1: string
    return ((((a1:gsub("&amp;quot;", "\"")):gsub("&amp;apos;", "'")):gsub("&quot;", "\"")):gsub("&apos;", "'"):gsub("&#34;", "\"")):gsub("&#39;", "'")
end

local function toTypographicQuotesOutsideTags(a1)
    -- Line: 31
    -- upvalues: u12 (val), u15 (val), u18 (val)
    -- types: a1: string
    local v1
    local v2 = {}
    local v3 = false
    local v4 = true
    local v5 = #a1

    for i = 1, v5 do
        v1 = a1:sub(i, i)

        if v1 == "<" then
            v3 = true
            table.insert(v2, v1)
        elseif v1 == ">" then
            v3 = false
            table.insert(v2, v1)
        elseif v3 then
            table.insert(v2, v1)
        elseif v1 == "\"" then
            table.insert(v2, if not v4 then u15 else u12)

            v4 = not v4
        elseif v1 ~= "'" then
            table.insert(v2, v1)
        else
            table.insert(v2, u18)
        end
    end

    return table.concat(v2)
end

return function(a1)
    -- Line: 60
    -- upvalues: decodeQuoteEntities (val), FFlagInlineRichTextSkipPlaintextEscape (val)
    -- upvalues: toTypographicQuotesOutsideTags (val)
    -- types: a1: string
    local v1 = decodeQuoteEntities(a1)

    if FFlagInlineRichTextSkipPlaintextEscape then
        return v1
    end

    return toTypographicQuotesOutsideTags(v1)
end