-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.RichText
-- Decompile time: 2.33 ms

local Parent = (script:FindFirstAncestor("RecycledInlineLayout")).Parent
local Escape = require(Parent.MarkdownCore).Utils.Escape

local function openTag(a1) -- Line: 16; types: a1: table
    local attributes = a1.attributes

    if attributes ~= nil and next(attributes) ~= nil then
        local v1, v2
        local v3 = {}

        for i in attributes do
            table.insert(v3, i)
        end

        table.sort(v3)

        local v4 = {a1.name}
        local v5 = nil
        local v6 = nil

        for j, k in v3, v5, v6 do
            v2 = attributes[k]
            v1 = if not string.find(v2, "\"", 1, true) then "\"" else "'"

            table.insert(v4, (("%*=%*%*%*"):format(k, v1, v2, v1)))
        end

        return (("<%*>"):format((table.concat(v4, " "))))
    end

    return (("<%*>"):format(a1.name))
end

return {
    format = function(a1, a2) -- Line: 40; upvalues: Escape (val), openTag (val); types: a1: string, a2: table?
        if a2 ~= nil and #a2 ~= 0 then
            local v1 = Escape.escapeRichFormatting(a1)

            for i, j in a2 do
                v1 = ("%*%*</%*>"):format(openTag(j), v1, j.name)
            end

            return v1
        end

        return a1
    end,
    hasTags = function(a1) -- Line: 36; types: a1: table?
        local v1 = false

        if a1 ~= nil then
            v1 = #a1 > 0
        end

        return v1
    end,
    escape = function(a1) -- Line: 51; upvalues: Escape (val); types: a1: string
        return Escape.escapeRichFormatting(a1)
    end,
    openTag = openTag,
}