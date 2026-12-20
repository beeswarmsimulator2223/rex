-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Parser.tokenize
-- Decompile time: 4.43 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent

require(InlineRichText.Types)

local TokenName = require(InlineRichText.Enums.TokenName)
local parseXmlAttributes = require(InlineRichText.Parser.parseXmlAttributes)
local escapeRichFormatting = require(InlineRichText.Utils.escapeRichFormatting)
local unescapeRichFormatting = require(InlineRichText.Utils.unescapeRichFormatting)
local FFlagInlineRichTextSkipPlaintextEscape = (require(Parent.SharedFlags)).FFlagInlineRichTextSkipPlaintextEscape
local u30 = {
    {name = "OPEN_CLOSE", pattern = "^<([%w-]+)%s?([^>]*)/>"},
    {name = "OPEN", pattern = "^<([%w-]+)%s?([^>]*)>"},
    {name = "CLOSE", pattern = "^</([%w-]+)%s?([^>]*)>"},
}
local u34 = {}

function u34.OPEN(a1, a2, a3)
    -- Line: 41
    -- upvalues: parseXmlAttributes (val), TokenName (val)
    -- types: a1: table, a2: string, a3: string
    table.insert(
        a1,
        {name = TokenName.Open, text = a2, attributes = parseXmlAttributes(a3)}
    )
end

function u34.CLOSE(a1, a2) -- Line: 49; upvalues: TokenName (val); types: a1: table, a2: string
    table.insert(
        a1,
        {name = TokenName.Close, text = a2, attributes = {}}
    )
end

function u34.OPEN_CLOSE(a1, a2, a3)
    -- Line: 56
    -- upvalues: parseXmlAttributes (val), TokenName (val)
    -- types: a1: table, a2: string, a3: string
    table.insert(
        a1,
        {name = TokenName.Open, text = a2, attributes = parseXmlAttributes(a3)}
    )

    table.insert(
        a1,
        {name = TokenName.Close, text = a2, attributes = {}}
    )
end

return function(a1)
    -- Line: 71
    -- upvalues: u30 (val), TokenName (val), FFlagInlineRichTextSkipPlaintextEscape (val), unescapeRichFormatting (val)
    -- upvalues: escapeRichFormatting (val), u34 (val)
    -- types: a1: string
    local name, pattern, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = 0
    local v11 = 0
    local v12 = {}
    local v13 = string.gsub(a1, "\n+", " ")

    for i in string.gmatch(v13, "()<") do
        if not (i < v10) then
            v10 = i
            v1 = false

            for j, k in u30 do
                name = k.name
                pattern = k.pattern
                v2, v3 = string.find(v13, pattern, v10)

                if v2 and v3 then
                    v4 = {string.match(v13, pattern, v10)}
                    v5 = v4[1]
                    v6 = v4[2] or ""

                    if v5 then
                        if v10 ~= v11 then
                            v7 = string.sub(v13, v11, v10 - 1)
                            v8 = {name = TokenName.Text}
                            v9 = if not FFlagInlineRichTextSkipPlaintextEscape then
                                escapeRichFormatting(v7)
                            else
                                unescapeRichFormatting(v7)
                            v8.text = v9
                            v8.attributes = {}

                            table.insert(v12, v8)
                        end

                        if v5 ~= "br" then
                            u34[name](v12, v5, v6)
                        elseif name == "OPEN" or name == "OPEN_CLOSE" then
                            table.insert(
                                v12,
                                {text = "", name = TokenName.Break, attributes = {}}
                            )
                        end

                        v10 = v10 + (v3 - v2 + 1)
                        v11 = v10
                        v1 = true
                        break
                    end
                end
            end

            if not v1 then
                v10 = v10 + 1
            end
        end
    end

    v10 = #v13 + 1

    if v10 ~= v11 then
        local v14 = string.sub(v13, v11, v10 - 1)
        local v15 = {name = TokenName.Text}
        local v16 = if not FFlagInlineRichTextSkipPlaintextEscape then
            escapeRichFormatting(v14)
        else
            unescapeRichFormatting(v14)
        v15.text = v16
        v15.attributes = {}

        table.insert(v12, v15)
    end

    if v12[1] and v12[1].name == TokenName.Text and v12[1].text == "" then
        table.remove(v12, 1)
    end

    return v12
end