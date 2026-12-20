-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.formatTokens
-- Decompile time: 9.57 ms

local Foundation = script:FindFirstAncestor("Foundation")
local colorScopeKeepPrefix = require(script.Parent.colorScopeKeepPrefix)

require(Foundation.Providers.Style.Tokens)
require(script.Parent.Rules.Types)

local function pascalToKebab(a1) -- Line: 10; types: a1: string
    local v1 = string.gsub(
        a1:gsub("_", "-"),
        "(%u)",
        function(a1) -- Line: 15
            return "-" .. a1:lower()
        end
    )

    if v1:sub(1, 1) == "-" then
        v1 = v1:sub(2, #v1)
    end

    return v1
end

return function(a1) -- Line: 28; upvalues: pascalToKebab (val), colorScopeKeepPrefix (val)
    local v1 = {}
    local v2 = {}
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = {}
    local v8 = {}
    local v9 = {}
    local v10 = {}
    local v11 = {
        colors = v1,
        variants = v2,
        strokes = v3,
        gaps = v4,
        radii = v5,
        sizes = v6,
        typography = v7,
        paddings = v8,
        margins = v9,
        gutters = v10,
    }

    if a1 ~= nil and next(a1) ~= nil then
        local v12, v13, v14, v15, v16, v17
        local v18 = a1

        for k, v in pairs(a1.Color) do
            if not v.Background then
                v1[k] = {}
                v13 = nil
                v14 = nil

                for i, j in v, v13, v14 do
                    v15 = if not colorScopeKeepPrefix[k] then i else k .. i
                    v1[k][pascalToKebab(v15)] = j
                end
            else
                v2[pascalToKebab(k)] = v
            end
        end

        for k2, k3 in pairs(v18.Inverse) do
            if k2 == "Content" then
                v13 = nil
                v14 = nil

                for n, m in k3, v13, v14 do
                    v15 = if not colorScopeKeepPrefix[k2] then n else k2 .. n
                    v16 = v1[k2]
                    v17 = pascalToKebab(v15)
                    v16[("inverse-%*"):format(v17)] = m
                end
            end
        end

        for k4, i5 in pairs(v18.Stroke) do
            table.insert(
                v3,
                {name = pascalToKebab(k4), size = i5}
            )
        end

        table.insert(
            v3,
            {name = "none", size = 0}
        )

        table.sort(
            v3,
            function(a1, a2) -- Line: 86
                return a1.size < a2.size
            end
        )

        for k5, i6 in pairs(v18.Gap) do
            table.insert(
                v4,
                {name = string.lower(k5), size = UDim.new(0, i6)}
            )
        end

        table.sort(
            v4,
            function(a1, a2) -- Line: 94
                return a1.size.Offset < a2.size.Offset
            end
        )

        for k6, i7 in pairs(v18.Radius) do
            table.insert(
                v5,
                {name = string.lower(k6), size = UDim.new(0, i7)}
            )
        end

        table.sort(
            v5,
            function(a1, a2) -- Line: 102
                return a1.size.Offset < a2.size.Offset
            end
        )

        for k7, i8 in pairs(v18.Size) do
            table.insert(
                v6,
                {
                    name = pascalToKebab(string.split(k7, "_")[2]),
                    size = UDim.new(0, i8),
                }
            )
        end

        table.insert(
            v6,
            {name = "full", size = UDim.new(1, 0)}
        )

        table.sort(
            v6,
            function(a1, a2) -- Line: 114
                return a1.size.Offset < a2.size.Offset
            end
        )

        for k8, i9 in pairs(v18.Typography) do
            v12 = pascalToKebab(k8)
            v7[v12] = {Font = i9.Font, TextSize = i9.FontSize, LineHeight = i9.LineHeight}
        end

        for k9, i10 in pairs(v18.Padding) do
            table.insert(
                v8,
                {name = string.lower(k9), size = UDim.new(0, i10)}
            )
        end

        table.sort(
            v8,
            function(a1, a2) -- Line: 130
                return a1.size.Offset < a2.size.Offset
            end
        )

        for k10, i11 in pairs(v18.Margin) do
            table.insert(
                v9,
                {name = string.lower(k10), size = UDim.new(0, i11)}
            )
        end

        table.sort(
            v9,
            function(a1, a2) -- Line: 138
                return a1.size.Offset < a2.size.Offset
            end
        )

        for k11, i12 in pairs(v18.Gutter) do
            table.insert(
                v10,
                {name = string.lower(k11), size = UDim.new(0, i12)}
            )
        end

        table.sort(
            v10,
            function(a1, a2) -- Line: 146
                return a1.size.Offset < a2.size.Offset
            end
        )

        return v11
    end

    return v11
end