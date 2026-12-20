-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.Rules.shadowRules
-- Decompile time: 5.34 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ShadowPreset = require(Foundation.Enums.ShadowPreset)

require(Foundation.Providers.Style.Tokens)
require(script.Parent.Types)

local u19 = {}
local v1 = {
    name = ShadowPreset.Raised100,
    layers = {{blur = "100", spread = "0"}, {blur = "500", spread = "0"}},
}
local v2 = {
    name = ShadowPreset.Raised300,
    layers = {
        {blur = "100", spread = "0"},
        {blur = "500", spread = "0"},
        {blur = "800", spread = "0"},
        {blur = "1400", spread = "0"},
    },
}
local v3 = {
    name = ShadowPreset.Overlay100,
    layers = {{offsetY = "50", blur = "100", spread = "-0.5"}, {offsetY = "250", blur = "500", spread = "-0.75"}},
}
local v4 = {
    name = ShadowPreset.Overlay300,
    layers = {
        {offsetY = "50", blur = "100", spread = "-0.5"},
        {offsetY = "250", blur = "500", spread = "-0.75"},
        {offsetY = "400", blur = "800", spread = "-1"},
        {offsetY = "1200", blur = "1400", spread = "-1.5"},
    },
}
u19[1] = v1
u19[2] = v2
u19[3] = v3
u19[4] = v4

local function sizeTokenField(a1) -- Line: 70; types: a1: string
    return (("Size_%*"):format(a1))
end

local function shadowAttributeName(a1, a2) -- Line: 74; types: a1: string, a2: string
    return (("Shadow%*Size%*"):format(a1, a2))
end

local function layerRule(a1, a2, a3, a4, a5)
    -- Line: 78
    -- types: a1: string, a2: table, a3: number, a4: table, a5: userdata
    local v1 = ("ShadowBlurSize%*"):format(a2.blur)
    local v2 = math.floor((tonumber(a2.spread)))
    local v3 = {
        Transparency = 0.92,
        BlurRadius = "$" .. v1,
        Color = a5,
        Spread = UDim2.fromOffset(v2, v2),
        ZIndex = -a3,
    }
    local v4 = {{name = v1, value = UDim.new(0, a4[("Size_%*"):format(a2.blur)])}}

    if a2.offsetY == nil then
        v3.Offset = UDim2.new()
    else
        local v5 = ("ShadowOffsetSize%*"):format(a2.offsetY)
        v3.Offset = "$" .. v5

        table.insert(
            v4,
            {
                name = v5,
                value = UDim2.fromOffset(0, a4[("Size_%*"):format(a2.offsetY)]),
            }
        )
    end

    return {
        pseudo = "UIShadow",
        tag = a1,
        pseudoName = ("%*-%*"):format(a1, a3),
        properties = v3,
        attributes = v4,
    }
end

return function(a1) -- Line: 124; upvalues: u19 (val), layerRule (val)
    local layers, v1, v2, v3, v4
    local Size = a1.Size
    local Color3 = a1.Color.Common.Shadow.Color3
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in u19, v6, v7 do
        v4 = ("shadow-%*"):format(j.name)
        layers = j.layers
        v1 = layerRule(v4, layers[1], 1, Size, Color3)

        if #layers > 1 then
            v2 = {}
            v3 = #layers

            for k = 2, v3 do
                table.insert(v2, (layerRule(v4, layers[k], k, Size, Color3)))
            end

            v1.children = v2
        end

        table.insert(v5, v1)
    end

    return v5
end