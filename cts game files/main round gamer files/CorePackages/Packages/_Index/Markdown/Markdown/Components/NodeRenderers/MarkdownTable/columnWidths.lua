-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.NodeRenderers.MarkdownTable.columnWidths
-- Decompile time: 6.72 ms

local getContentKey
local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local Dash = require(Parent.Dash)
local InlineLayout = require(Parent.InlineLayout)
local getRowContext = require(script.Parent.getRowContext)
local mergeContexts = require(Markdown.Utils.mergeContexts)

require(Markdown.Types)

local HardBreakElement = InlineLayout.Components.InlineLayoutElements.HardBreakElement
local isInlineElement = InlineLayout.Utils.isInlineElement

local function measureUnwrappedWidth(a1) -- Line: 23; upvalues: HardBreakElement (val); types: a1: table
    local v1 = 0
    local v2 = 0

    for i, j in a1 do
        if j ~= HardBreakElement then
            v2 = v2 + j:getWidth()
            v1 = math.max(v1, v2)
        else
            v2 = 0
        end
    end

    return (math.ceil(v1))
end

local function getStyleKey(a1) -- Line: 46; upvalues: Dash (val)
    return Dash.pretty(
        {
            textStyles = a1.textStyles,
            codeStyles = a1.codeStyles,
            linkStyles = a1.linkStyles,
            imageStyles = a1.imageStyles,
        },
        {depth = 4}
    )
end

function getContentKey(a1) -- Line: 57; upvalues: Dash (val), getContentKey (val)
    local v1 = a1.text or ""
    local v2 = ("%*:%*:%*"):format(a1.name, #v1, v1)

    if a1.attributes then
        v2 = v2 .. Dash.pretty(a1.attributes)
    end

    for i, j in a1.children do
        v2 = v2 .. ("(%*)"):format((getContentKey(j)))
    end

    return v2
end

return {
    MIN_COLUMN_CONTENT_WIDTH = 80,
    createWidthCache = function() -- Line: 39
        return {styleKey = "", cellWidths = {}}
    end,
    measureColumnContentWidths = function(a1, a2, a3)
        -- Line: 72
        -- upvalues: getStyleKey (val), mergeContexts (val), getRowContext (val), getContentKey (val), Dash (val)
        -- upvalues: measureUnwrappedWidth (val), isInlineElement (val)
        -- types: a3: table
        local recycledInlineLayout, v1, v2, v3, v4, v5, v6, v7
        local v8 = getStyleKey(a2)
        local cellWidths = if a3.styleKey ~= v8 then {} else a3.cellWidths
        local v9 = {}
        local v10 = {}
        local children = a1.children
        local v11 = nil
        local v12 = nil
        local v13, v14 = a3, a2

        for i, j in children, v11, v12 do
            v1 = mergeContexts(
                getRowContext(j, v14),
                {isInline = true}
            )
            v2 = nil
            v3 = nil

            for k, n in j.children, v2, v3 do
                v4 = j.name .. getContentKey(n)
                v5 = v9[v4] or cellWidths[v4]

                if not v5 then
                    v6 = v1.processChildren(n, v1)
                    recycledInlineLayout = v1.recycledInlineLayout
                    v5 = if not recycledInlineLayout then
                        measureUnwrappedWidth(Dash.filter(v6, isInlineElement))
                    else
                        recycledInlineLayout.measureNaturalWidth(Dash.filter(v6, recycledInlineLayout.isElement))
                end

                v9[v4] = v5
                v7 = v10[k] or 0
                v10[k] = (math.max(v7, v5))
            end
        end

        v13.styleKey = v8
        v13.cellWidths = v9

        return v10
    end,
    computeColumnWidths = function(a1, a2, a3) -- Line: 106; upvalues: Dash (val); types: a1: table, a2: number, a3: number
        local u3 = {}
        local v1 = {}
        local v2 = 0
        local v3 = 0

        for i, j in a1 do
            u3[i] = j + a3
            v1[i] = math.min(j, 80) + a3
            v2 = v2 + u3[i]
            v3 = v3 + v1[i]
        end

        if v2 <= a2 then
            return u3
        end

        if a2 <= v3 then
            return v1
        end

        local u24 = (a2 - v3) / (v2 - v3)

        return Dash.map(
            v1,
            function(a1, a2) -- Line: 127; upvalues: u3 (val), u24 (val)
                return (math.floor(a1 + (u3[a2] - a1) * u24))
            end
        )
    end,
    fillUnmeasuredColumns = function(a1, a2) -- Line: 132; types: a1: table, a2: number
        if a2 <= #a1 then
            return a1
        end

        local v1 = table.clone(a1)

        for i = #a1 + 1, a2 do
            v1[i] = 80
        end

        return v1
    end,
}