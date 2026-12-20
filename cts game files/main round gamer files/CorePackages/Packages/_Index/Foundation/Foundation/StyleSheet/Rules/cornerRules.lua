-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.Rules.cornerRules
-- Decompile time: 6.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
local CornerProperty = require(Foundation.Enums.CornerProperty)

require(script.Parent.Types)

local u17 = UDim.new(0, 0)
local u18 = {
    CornerProperty.TopLeft,
    CornerProperty.TopRight,
    CornerProperty.BottomRight,
    CornerProperty.BottomLeft,
}
local u23 = {
    ["top-left"] = CornerProperty.TopLeft,
    ["top-right"] = CornerProperty.TopRight,
    ["bottom-right"] = CornerProperty.BottomRight,
    ["bottom-left"] = CornerProperty.BottomLeft,
}
local u28 = {}
u28.top = {CornerProperty.TopLeft, CornerProperty.TopRight}
u28.bottom = {CornerProperty.BottomLeft, CornerProperty.BottomRight}
u28.left = {CornerProperty.TopLeft, CornerProperty.BottomLeft}
u28.right = {CornerProperty.TopRight, CornerProperty.BottomRight}

local function cornerProperties(a1, a2) -- Line: 44; types: a2: table
    local v1 = {}

    for i, j in a2 do
        v1[j] = a1
    end

    return v1
end

local function zeroedBaseline(a1) -- Line: 54; upvalues: u17 (val), u18 (val); types: a1: string
    local v1 = {pseudo = "UICorner", priority = 0, tag = a1}
    local v2 = {}

    for i, j in u18 do
        v2[j] = u17
    end

    v1.properties = v2

    return v1
end

return function(a1, a2) -- Line: 63; upvalues: u18 (val), u28 (val), u17 (val), u23 (val); types: a2: function
    local attributes, cornerValue, name_2, name_3, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = {}
    local v11 = nil
    local v12 = nil

    for i, j in a1, v11, v12 do
        v9 = a2(j)
        cornerValue = v9.cornerValue
        attributes = v9.attributes
        v2 = {pseudo = "UICorner", priority = 1, tag = ("radius-%*"):format(j.name)}
        v3 = {}
        v4 = u18

        for k, n in v4 do
            v3[n] = cornerValue
        end

        v2.properties = v3
        v2.attributes = attributes

        table.insert(v10, v2)

        v1 = nil
        v2 = nil

        for m, i5 in u28, v1, v2 do
            name_3 = j.name
            v4 = ("radius-%*-%*"):format(m, name_3)
            v5 = {pseudo = "UICorner", priority = 2, tag = v4}
            v6 = {}

            for i6, i7 in i5 do
                v6[i7] = cornerValue
            end

            v5.properties = v6
            v5.attributes = attributes
            v6 = {}
            v7 = {pseudo = "UICorner", priority = 0, tag = v4}
            v8 = {}

            for i8, i9 in u18 do
                v8[i9] = u17
            end

            v7.properties = v8
            v6[1] = v7
            v5.children = v6

            table.insert(v10, v5)
        end

        v1 = nil
        v2 = nil

        for i10, i11 in u23, v1, v2 do
            name_2 = j.name
            v4 = ("radius-%*-%*"):format(i10, name_2)
            v5 = {pseudo = "UICorner", priority = 3, tag = v4}
            v6 = {}

            for i12, i13 in {i11} do
                v6[i13] = cornerValue
            end

            v5.properties = v6
            v5.attributes = attributes
            v6 = {}
            v7 = {pseudo = "UICorner", priority = 0, tag = v4}
            v8 = {}

            for i14, i15 in u18 do
                v8[i15] = u17
            end

            v7.properties = v8
            v6[1] = v7
            v5.children = v6

            table.insert(v10, v5)
        end
    end

    return v10
end