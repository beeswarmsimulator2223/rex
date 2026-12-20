-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMarkComplianceParser.PostProcessTokens
-- Decompile time: 2.61 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local EmphasisParser = require(script.Parent.EmphasisParser)
local Flags = require(Markdown.Parent.MarkdownCore).Flags
local v1 = {
    postProcessTokens = function(a1) -- Line: 12; upvalues: Flags (val), EmphasisParser (val); types: a1: table
        local v1, v2
        local v3 = {}
        local v4 = 1
        local v5 = false
        local v6 = #a1

        for i = 1, v6 do
            v1 = a1[i]
            v2 = v5 and v1.name == "TABLE_DIVIDER"

            if Flags.FFlagMarkdownTables and v1.isBlock then
                v5 = v1.name == "TABLE_ROW"
            end

            if v1.isBlock then
                if v4 < i then
                    for j, k in (EmphasisParser.processEmphasisRun(a1, v4, i - 1)) do
                        table.insert(v3, k)
                    end
                end

                table.insert(v3, v1)

                v4 = i + 1
            elseif v1.name == "LINE_BREAK" then
                if v4 < i then
                    for n, m in (EmphasisParser.processEmphasisRun(a1, v4, i - 1)) do
                        table.insert(v3, m)
                    end
                end

                table.insert(v3, v1)

                v4 = i + 1
            elseif v2 then
                if v4 < i then
                    for i5, i6 in (EmphasisParser.processEmphasisRun(a1, v4, i - 1)) do
                        table.insert(v3, i6)
                    end
                end

                table.insert(v3, v1)

                v4 = i + 1
            end
        end

        if v4 <= #a1 then
            for i7, i8 in (EmphasisParser.processEmphasisRun(a1, v4, #a1)) do
                table.insert(v3, i8)
            end
        end

        return v3
    end,
}

return v1.postProcessTokens