-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.updateTokenOverrides
-- Decompile time: 1.36 ms

local v1
local Foundation = script:FindFirstAncestor("Foundation")

require(Foundation.Enums.ColorMode)
require(Foundation.Enums.Device)

local Flags = require(Foundation.Utility.Flags)
require(Foundation.Enums.ThemeName)
require(Foundation.Providers.Style.Tokens)
require(script.Parent.createStyleSheetRules)

local getOverrideAttributes = require(script.Parent.getOverrideAttributes)
local scaleValue = require(Foundation.Utility.scaleValue)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 17
    -- upvalues: getOverrideAttributes (val), Flags (val), scaleValue (val)
    -- types: a1: userdata, a5: number
    local v1
    local v2 = getOverrideAttributes(a2, a3, a4, a6)
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        v1 = if not Flags.FoundationDisableTokenScaling then scaleValue(j, a5) else j
        v5:SetAttribute(i, v1)

        if v6 then
            v6[i] = v1
        end
    end
end