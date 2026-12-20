-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.getHardwareSafeAreaInsets
-- Decompile time: 0.83 ms

local Foundation = script:FindFirstAncestor("Foundation")
local GuiService = require(Foundation.Utility.Wrappers).Services.GuiService

return function() -- Line: 9; upvalues: GuiService (val)
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
    local InsetArea_2 = GuiService:GetInsetArea(Enum.ScreenInsets.None)

    return {
        left = InsetArea.Min.X - InsetArea_2.Min.X,
        top = InsetArea.Min.Y - InsetArea_2.Min.Y,
        right = InsetArea_2.Max.X - InsetArea.Max.X,
        bottom = InsetArea_2.Max.Y - InsetArea.Max.Y,
    }
end