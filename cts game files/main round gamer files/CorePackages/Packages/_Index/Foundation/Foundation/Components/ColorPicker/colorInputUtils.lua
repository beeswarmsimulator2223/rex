-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.colorInputUtils
-- Decompile time: 2.02 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)

require(Parent.React)

local ColorInputMode = require(Foundation.Enums.ColorInputMode)

return {
    createInputConfigs = function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 24
        -- upvalues: Dash (val), ColorInputMode (val)
        -- types: a5: function, a6: function, a7: function, a8: function
        local v1 = Dash.map(
            {"R", "G", "B"},
            function(a1_2) -- Line: 35; upvalues: a1 (val), a5 (val); types: a1_2: string
                return {
                    minimum = 0,
                    maximum = 255,
                    step = 1,
                    key = a1_2,
                    component = a1_2:lower(),
                    value = a1:map(function(a1) -- Line: 39; upvalues: a1_2 (val)
                        return a1[a1_2:lower()]
                    end),
                    handler = a5,
                }
            end
        )
        local v2 = table.clone(v1)

        table.insert(
            v2,
            {
                key = "A",
                minimum = 0,
                maximum = 1,
                step = 0.01,
                precision = 3,
                value = a4,
                handler = a8,
            }
        )

        return {
            [ColorInputMode.RGB] = v1,
            [ColorInputMode.RGBA] = v2,
            [ColorInputMode.HSV] = Dash.map(
                {"H", "S", "V"},
                function(a1) -- Line: 60; upvalues: a2 (val), a6 (val); types: a1: string
                    return {
                        minimum = 0,
                        key = a1,
                        component = a1:lower(),
                        value = a2:map(function(a1_2) -- Line: 64; upvalues: a1 (val)
                            return a1_2[a1:lower()]
                        end),
                        handler = a6,
                        maximum = if a1 ~= "H" then nil else 360,
                    }
                end
            ),
            [ColorInputMode.Hex] = {
                {
                    placeholder = "#000000",
                    key = tostring(ColorInputMode.Hex),
                    value = a3,
                    handler = a7,
                    width = UDim.new(1, 0),
                },
            },
        }
    end,
}